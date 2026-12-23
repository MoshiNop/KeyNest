import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart' as crypto;
import 'package:flutter_test/flutter_test.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/utils/duplicate_detector.dart';
import 'package:keynest/utils/key_file_handler.dart';

KdbxFile _createVault() => KdbxFormat().create(
  Credentials.composite(ProtectedValue.fromString('MasterPass123!'), null),
  'Vault',
);

KdbxEntry _login(
  KdbxFile file, {
  String title = 'Shop',
  String user = 'me',
  String password = 'pw',
  String url = 'https://shop.example.com',
  KdbxGroup? group,
}) {
  final parent = group ?? file.body.rootGroup;
  final entry = KdbxEntry.create(file, parent);
  parent.addEntry(entry);
  entry.setString(KdbxKeyCommon.TITLE, PlainValue(title));
  entry.setString(KdbxKeyCommon.USER_NAME, PlainValue(user));
  entry.setString(KdbxKeyCommon.PASSWORD, ProtectedValue.fromString(password));
  entry.setString(KdbxKeyCommon.URL, PlainValue(url));
  return entry;
}

void main() {
  group('Duplicate detector: no false merges', () {
    test('identical logins are still reported as one cluster', () {
      final vault = _createVault();
      final a = _login(vault);
      final b = _login(vault, title: 'Shop - Copy');
      final c = _login(vault, title: 'Shop (Copy 2)');
      final clusters = KeyNestDuplicateDetector.findDuplicatesInVault(vault);
      expect(clusters.length, equals(1));
      expect(clusters.single.primaryEntry, same(a));
      expect(clusters.single.duplicates, equals([b, c]));
    });

    test('logins that differ only in their TOTP secret are not duplicates', () {
      final vault = _createVault();
      final a = _login(vault);
      final b = _login(vault);
      a.setString(
        KdbxKey('OTPAuth'),
        ProtectedValue.fromString('JBSWY3DPEHPK3PXP'),
      );
      expect(KeyNestDuplicateDetector.areCompleteDuplicates(a, b), isFalse);
      expect(KeyNestDuplicateDetector.areCompleteDuplicates(b, a), isFalse);

      b.setString(
        KdbxKey('OTPAuth'),
        ProtectedValue.fromString('GEZDGNBVGY3TQOJQ'),
      );
      expect(KeyNestDuplicateDetector.areCompleteDuplicates(a, b), isFalse);
      expect(KeyNestDuplicateDetector.findDuplicatesInVault(vault), isEmpty);

      b.setString(
        KdbxKey('OTPAuth'),
        ProtectedValue.fromString('JBSWY3DPEHPK3PXP'),
      );
      expect(KeyNestDuplicateDetector.areCompleteDuplicates(a, b), isTrue);
    });

    test('logins that differ only in a PIN or card field are not duplicates', () {
      for (final key in ['PIN', 'CVV', 'CardNumber', 'Network', 'TOTP Seed']) {
        final vault = _createVault();
        final a = _login(vault);
        final b = _login(vault);
        a.setString(KdbxKey(key), ProtectedValue.fromString('1111'));
        b.setString(KdbxKey(key), ProtectedValue.fromString('2222'));
        expect(
          KeyNestDuplicateDetector.areCompleteDuplicates(a, b),
          isFalse,
          reason: key,
        );
      }
    });

    test('a trashed copy is never clustered with the live entry', () async {
      final vault = _createVault();
      final live = _login(vault);
      final trashed = _login(vault);
      vault.deleteEntry(trashed);

      // A folder that is merely named like a trash folder counts as trash too.
      final manualTrash = vault.createGroup(
        parent: vault.body.rootGroup,
        name: 'Trash',
      );
      _login(vault, group: manualTrash);
      // ... and so does an entry flagged as deleted.
      _login(vault).setString(KdbxKey('IsDeleted'), PlainValue('true'));

      expect(KeyNestDuplicateDetector.findDuplicatesInVault(vault), isEmpty);
      expect(
        await KeyNestDuplicateDetector.findDuplicatesInVaultAsync(vault),
        isEmpty,
      );
      expect(
        KeyNestDuplicateDetector.findPotentialDuplicates(
          file: vault,
          entry: live,
        ),
        isEmpty,
      );
    });

    test('cleanTitle only strips a trailing copy suffix', () {
      expect(KeyNestDuplicateDetector.cleanTitle('Gmail - Copy'), 'gmail');
      expect(KeyNestDuplicateDetector.cleanTitle('Gmail (Copy 2)'), 'gmail');
      expect(KeyNestDuplicateDetector.cleanTitle('Gmail - Copy - Copy 3'), 'gmail');
      expect(
        KeyNestDuplicateDetector.cleanTitle('Acme - Copyright Office'),
        'acme - copyright office',
      );
      expect(
        KeyNestDuplicateDetector.cleanTitle('Print - Copy Center'),
        'print - copy center',
      );
    });

    test('entries without a title are never duplicates', () {
      final vault = _createVault();
      _login(vault, title: '');
      _login(vault, title: '');
      expect(KeyNestDuplicateDetector.findDuplicatesInVault(vault), isEmpty);
    });

    test(
      'thousands of same-titled but different entries do not go quadratic',
      () async {
        final vault = _createVault();
        for (int i = 0; i < 2500; i++) {
          _login(vault, title: 'Imported Item', password: 'pw-$i');
        }
        final twinA = _login(vault, title: 'Imported Item', password: 'twin');
        final twinB = _login(vault, title: 'Imported Item', password: 'twin');

        final stopwatch = Stopwatch()..start();
        final sync = KeyNestDuplicateDetector.findDuplicatesInVault(vault);
        final async = await KeyNestDuplicateDetector.findDuplicatesInVaultAsync(
          vault,
        );
        stopwatch.stop();

        for (final clusters in [sync, async]) {
          expect(clusters.length, equals(1));
          expect(clusters.single.primaryEntry, same(twinA));
          expect(clusters.single.duplicates, equals([twinB]));
        }
        // Millions of full pairwise comparisons before bucketing by
        // signature; a few thousand hash computations now.
        expect(stopwatch.elapsed, lessThan(const Duration(seconds: 5)));
      },
    );

    test('KeyNestCredentialIndex agrees with findMatchesForCredential', () {
      final vault = _createVault();
      final match = _login(vault, title: 'Shop - Copy');
      _login(vault, password: 'different');
      vault.deleteEntry(_login(vault));

      final index = KeyNestCredentialIndex.fromFile(vault);
      List<KdbxEntry> viaIndex(String title, String password) => index
          .findMatches(
            title: title,
            username: 'ME',
            url: 'http://www.shop.example.com/login',
            password: password,
          )
          .map((m) => m.existingEntry)
          .toList();
      List<KdbxEntry> viaScan(String title, String password) =>
          KeyNestDuplicateDetector.findMatchesForCredential(
            file: vault,
            title: title,
            username: 'ME',
            url: 'http://www.shop.example.com/login',
            password: password,
          ).map((m) => m.existingEntry).toList();

      for (final title in ['Shop', 'shop (copy)', 'Other']) {
        for (final password in ['pw', 'nope']) {
          expect(viaIndex(title, password), equals(viaScan(title, password)));
        }
      }
      expect(viaIndex('Shop', 'pw'), equals([match]));

      // Entries added later are found; a retitled entry no longer matches
      // under its old title.
      final added = _login(vault, title: 'Later', password: 'x');
      index.add(added);
      expect(viaIndex('Later', 'x'), equals([added]));
      added.setString(KdbxKeyCommon.TITLE, PlainValue('Renamed'));
      expect(viaIndex('Later', 'x'), isEmpty);
    });
  });

  group('Key files are read the way KeePass / KeePassXC read them', () {
    final hex = List.generate(
      32,
      (i) => (i * 5 + 3).toRadixString(16).padLeft(2, '0'),
    ).join();

    test('exactly 64 hex characters are decoded as the key', () {
      final result = KeyNestKeyFile.parse(Uint8List.fromList(utf8.encode(hex)));
      expect(result.format, equals(KeyNestKeyFileFormat.hex64));
      expect(result.keyBytes, equals(List.generate(32, (i) => i * 5 + 3)));
    });

    test('a hex key followed by a line break is hashed, not hex-decoded', () {
      for (final suffix in ['\n', '\r\n', ' ']) {
        final bytes = Uint8List.fromList(utf8.encode('$hex$suffix'));
        final result = KeyNestKeyFile.parse(bytes);
        expect(result.format, equals(KeyNestKeyFileFormat.hashed));
        expect(result.keyBytes, equals(crypto.sha256.convert(bytes).bytes));
      }
    });

    test('ordinary XML / HTML documents are hashed like any other file', () {
      for (final content in [
        '<?xml version="1.0"?>\n<svg xmlns="http://www.w3.org/2000/svg"></svg>',
        '<html><body>my key file content</body></html>',
        '<?xml version="1.0"?><broken',
      ]) {
        final bytes = Uint8List.fromList(utf8.encode(content));
        final result = KeyNestKeyFile.parse(bytes);
        expect(result.format, equals(KeyNestKeyFileFormat.hashed));
        expect(result.keyBytes, equals(crypto.sha256.convert(bytes).bytes));
      }
    });

    test('a damaged KeePass XML key file is still rejected', () {
      expect(
        () => KeyNestKeyFile.parse(
          Uint8List.fromList(
            utf8.encode(
              '<KeyFile><Meta><Version>2.0</Version></Meta><Key><Data>',
            ),
          ),
        ),
        throwsA(isA<KeyFileValidationException>()),
      );
    });

    test('generated key files use fresh random key material and verify', () {
      final keys = <String>{};
      for (int i = 0; i < 20; i++) {
        final parsed = KeyNestKeyFile.parse(KeyNestKeyFile.generateXmlV2());
        expect(parsed.format, equals(KeyNestKeyFileFormat.xmlV2));
        expect(parsed.keyBytes.length, equals(32));
        keys.add(base64.encode(parsed.keyBytes));
      }
      expect(keys.length, equals(20));
    });

    test(
      'KeyNest derives the same key as the kdbx package for standard formats',
      () async {
        final xmlV2 = KeyNestKeyFile.generateXmlV2();
        final raw32 = Uint8List.fromList(List.generate(32, (i) => 255 - i));
        final arbitrary = Uint8List.fromList(utf8.encode('just some file\n'));
        for (final keyFile in [
          xmlV2,
          raw32,
          arbitrary,
          Uint8List.fromList(utf8.encode(hex)),
        ]) {
          // Create with the package's own key file handling, open with ours.
          final viaPackage = Credentials.composite(
            ProtectedValue.fromString('pw'),
            keyFile.length == 32 ? null : keyFile,
          );
          if (keyFile.length == 32) {
            // The package has no raw 32-byte mode (it hashes such files),
            // which is exactly why KeyNest parses key files itself.
            continue;
          }
          final file = KdbxFormat().create(viaPackage, 'KeyFileVault');
          final bytes = await file.save();
          final reopened = await KdbxFormat().read(
            bytes,
            KeyNestKeyFile.createCompositeCredentials(
              password: 'pw',
              keyFileBytes: keyFile,
            ),
          );
          expect(reopened.body.meta.databaseName.get(), 'KeyFileVault');
        }
      },
    );
  });
}
