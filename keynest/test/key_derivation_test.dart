import 'dart:convert';
import 'dart:typed_data';

import 'package:argon2_ffi_base/argon2_ffi_base.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kdbx/kdbx.dart';
import 'package:kdbx/src/internal/pointycastle_argon2.dart';
import 'package:kdbx/src/kdbx_header.dart';
import 'package:keynest/utils/kdbx_format.dart';

/// Stands in for the native library, which unit tests do not have: remembers
/// what it is asked for and derives the key cheaply.
class _RecordingArgon2 extends Argon2 {
  final calls = <Argon2Arguments>[];

  @override
  bool get isFfi => false;

  @override
  bool get isImplemented => true;

  @override
  Uint8List argon2(Argon2Arguments args) {
    calls.add(args);
    return const PointyCastleArgon2().argon2(
      Argon2Arguments(
        args.key,
        args.salt,
        64,
        1,
        args.length,
        args.parallelism,
        args.type,
        args.version,
      ),
    );
  }

  @override
  Future<Uint8List> argon2Async(Argon2Arguments args) async => argon2(args);
}

void _setKdf(
  KdbxHeader header, {
  KdfType? type,
  int? memory,
  int? iterations,
  Uint8List? salt,
}) {
  final kdf = header.readKdfParameters;
  if (type != null) {
    KdfField.uuid.write(kdf, KeyEncrypterKdf.kdfUuidForType(type).toBytes());
  }
  if (memory != null) {
    KdfField.memory.write(kdf, memory);
  }
  if (iterations != null) {
    KdfField.iterations.write(kdf, iterations);
  }
  if (salt != null) {
    KdfField.salt.write(kdf, salt);
  }
  header.writeKdfParameters(kdf);
}

(KdfType, int, int, int) _kdf(KdbxFile file) {
  final kdf = file.header.readKdfParameters;
  return (
    KeyEncrypterKdf.kdfTypeFor(kdf),
    KdfField.memory.read(kdf)!,
    KdfField.iterations.read(kdf)!,
    KdfField.parallelism.read(kdf)!,
  );
}

void main() {
  const mib = 1024 * 1024;
  const strong = (KdfType.Argon2, 64 * mib, 3, 4);
  final credentials = Credentials(ProtectedValue.fromString('password123'));

  late _RecordingArgon2 argon2;
  late KeyNestKdbxFormat format;

  setUp(() {
    argon2 = _RecordingArgon2();
    format = KeyNestKdbxFormat(argon2);
  });

  group('Argon2 variants match the reference implementation', () {
    // openssl kdf -keylen 32 -kdfopt pass:password
    //   -kdfopt salt:somesaltsomesalt -kdfopt iter:2 -kdfopt lanes:1
    //   -kdfopt memcost:256 ARGON2ID
    const expected = {
      KdfType.Argon2:
          '064e04a1b8469666372458a9448316faa567c23ed175f7aa7c0b5328efd9b07a',
      KdfType.Argon2id:
          'cab746b4621993fdc91ec50787980b414a90a692f0bc68dfe19f9c25b3cba9ec',
    };
    for (final MapEntry(key: type, value: hash) in expected.entries) {
      test(type.name, () async {
        final header = KdbxFormat().create(credentials, 'Vault').header;
        _setKdf(
          header,
          type: type,
          memory: 256 * 1024,
          iterations: 2,
          salt: utf8.encode('somesaltsomesalt'),
        );
        final key = await KeyEncrypterKdf(const PointyCastleArgon2()).encrypt(
          utf8.encode('password'),
          header.readKdfParameters,
        );
        expect(
          key.map((b) => b.toRadixString(16).padLeft(2, '0')).join(),
          hash,
        );
      });
    }
  });

  test('new vaults get a strong key derivation', () async {
    final bytes = await format.create(credentials, 'Vault').save();
    expect(argon2.calls.single.memory, 64 * 1024);
    expect(argon2.calls.single.iterations, 3);
    expect(argon2.calls.single.parallelism, 4);
    expect(_kdf(await format.read(bytes, credentials)), strong);
  });

  test('a vault with the old defaults is strengthened when saved', () async {
    // Cheap enough for the Dart implementation: this is a real old vault.
    final old = await KdbxFormat().create(credentials, 'Vault').save();
    argon2 = _RecordingArgon2();
    final opened = await KdbxFormat().read(old, credentials);
    expect(_kdf(opened), (KdfType.Argon2, mib, 2, 1));

    expect(KeyNestKdbxFormat.strengthenKeyDerivation(opened.header), isTrue);
    expect(_kdf(opened), strong);
    expect(KeyNestKdbxFormat.strengthenKeyDerivation(opened.header), isFalse);
  });

  test('an upgraded KDBX 3 vault gets a strong key derivation', () async {
    final v3 = KdbxFormat().create(
      credentials,
      'Vault',
      header: KdbxHeader.createV3(),
    );
    final file = await format.read(await v3.save(), credentials);
    await file.save();
    expect(file.header.version, KdbxVersion.V3_1);

    file.upgrade(KdbxVersion.V4.major);
    final bytes = await file.save();
    expect(_kdf(await format.read(bytes, credentials)), strong);
  });

  test('settings chosen elsewhere are kept', () async {
    final file = format.create(credentials, 'Vault');
    for (final (memory, iterations) in [(mib, 10), (19 * mib, 2)]) {
      _setKdf(file.header, memory: memory, iterations: iterations);
      await file.save();
      expect(_kdf(file), (KdfType.Argon2, memory, iterations, 1));
    }
  });

  test('an Argon2id vault opens, saves and stays Argon2id', () async {
    final file = format.create(credentials, 'Vault');
    _setKdf(file.header, type: KdfType.Argon2id);
    final opened = await format.read(await file.save(), credentials);
    final entry = KdbxEntry.create(opened, opened.body.rootGroup);
    opened.body.rootGroup.addEntry(entry);
    entry.setString(KdbxKeyCommon.TITLE, PlainValue('Added'));

    final again = await format.read(await opened.save(), credentials);
    expect(again.body.rootGroup.getAllEntries().single.label, 'Added');
    expect(_kdf(again), (KdfType.Argon2id, 64 * mib, 3, 4));
    expect(argon2.calls.map((c) => c.type), everyElement(2));

    await expectLater(
      format.read(
        await again.save(),
        Credentials(ProtectedValue.fromString('wrong')),
      ),
      throwsA(isA<KdbxInvalidKeyException>()),
    );
  });
}
