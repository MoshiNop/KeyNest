import 'dart:io' as io;

import 'package:file/local.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:keynest/bloc/kdbx/file_content.dart';
import 'package:keynest/bloc/kdbx/file_source_local.dart';
import 'package:keynest/utils/platform.dart';

/// Regression tests for picker-backed (Android SAF / iOS) vault saves: the
/// document is overwritten in place, so the previous content must be kept as
/// an app-private backup and the written document must be verified.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const pathProviderChannel = MethodChannel('plugins.flutter.io/path_provider');
  const pickerChannel = MethodChannel('design.codeux.file_picker_writable');
  const fs = LocalFileSystem();
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  late io.Directory root;
  late io.File document;

  /// How the fake document provider stores what it is asked to write.
  late Uint8List Function(Uint8List written) providerWrite;
  var readCopies = 0;
  var documentVanishes = false;

  final oldBytes = Uint8List.fromList(List.generate(4096, (i) => i % 251));
  final newBytes = Uint8List.fromList(List.generate(6000, (i) => (i * 7) % 253));

  FileSourceLocal createSource({FileContent? cached}) => FileSourceLocal(
    fs.file(document.path),
    uuid: 'vault-uuid-1234',
    filePickerIdentifier: 'picker-identifier',
    initialCachedContent: cached,
  );

  Map<String, String> fileInfo([String? path]) => {
    'identifier': 'picker-identifier',
    'persistable': 'true',
    'uri': 'content://provider/document/1',
    'fileName': 'vault.kdbx',
    'path': ?path,
  };

  setUp(() async {
    root = await io.Directory.systemTemp.createTemp('keynest_picker_save_');
    document = io.File('${root.path}/vault.kdbx');
    await document.writeAsBytes(oldBytes, flush: true);
    providerWrite = (written) => written;
    readCopies = 0;
    documentVanishes = false;

    FileSourceLocal.debugBackupDirectoryOverride = () async =>
        fs.directory('${root.path}/backups');

    messenger.setMockMethodCallHandler(pathProviderChannel, (call) async {
      final dir = io.Directory('${root.path}/tmp')..createSync(recursive: true);
      return dir.path;
    });
    messenger.setMockMethodCallHandler(pickerChannel, (call) async {
      final args = (call.arguments as Map?)?.cast<String, dynamic>() ?? {};
      switch (call.method) {
        case 'writeFileWithIdentifier':
          final written = await io.File(args['path'] as String).readAsBytes();
          final stored = providerWrite(written);
          if (documentVanishes) {
            await document.delete();
          } else {
            await document.writeAsBytes(stored, flush: true);
          }
          return fileInfo();
        case 'readFileWithIdentifier':
          // The plugin hands out (and afterwards deletes) a temporary copy.
          final copy = await document.copy(
            '${root.path}/read_copy_${readCopies++}',
          );
          return fileInfo(copy.path);
      }
      return null;
    });
  });

  tearDown(() async {
    FileSourceLocal.debugBackupDirectoryOverride = null;
    KeyNestPlatform.debugOverrideIsAndroid = null;
    messenger.setMockMethodCallHandler(pathProviderChannel, null);
    messenger.setMockMethodCallHandler(pickerChannel, null);
    try {
      await root.delete(recursive: true);
    } catch (_) {}
  });

  test(
    'a successful save keeps the previous content as the only backup',
    () async {
      final source = createSource(cached: FileContent(oldBytes));
      final backup = await source.backupFile();

      await source.write(newBytes, null);

      expect(await document.readAsBytes(), equals(newBytes));
      expect(backup.existsSync(), isTrue);
      expect(await backup.readAsBytes(), equals(oldBytes));
      expect(backup.basename, equals('vault-uuid-1234.kdbx.bak'));
      expect(
        backup.parent.listSync().map((e) => e.basename).toList(),
        equals(['vault-uuid-1234.kdbx.bak']),
        reason: 'no temp file and no second backup may be left behind',
      );
    },
  );

  test('the backup is replaced by the latest known-good content', () async {
    final source = createSource(cached: FileContent(oldBytes));
    // contentWrite updates the cache the way the app does on every save.
    await source.contentWrite(newBytes, metadata: null);
    final third = Uint8List.fromList([1, 2, 3, 4, 5]);
    await source.contentWrite(third, metadata: null);

    final backup = await source.backupFile();
    expect(await document.readAsBytes(), equals(third));
    expect(await backup.readAsBytes(), equals(newBytes));
    expect(backup.parent.listSync().length, equals(1));
  });

  test(
    'a truncated write is detected, reported, and the previous vault survives '
    'in the backup',
    () async {
      providerWrite = (written) => Uint8List.sublistView(written, 0, 100);
      final source = createSource(cached: FileContent(oldBytes));

      await expectLater(
        source.contentWrite(newBytes, metadata: null),
        throwsA(
          isA<io.FileSystemException>().having(
            (e) => e.message,
            'message',
            contains('not saved completely'),
          ),
        ),
      );

      expect((await document.readAsBytes()).length, equals(100));
      expect(await (await source.backupFile()).readAsBytes(), equals(oldBytes));
      // The cache must still describe the last content known to be good.
      expect(source.lastContent?.content, equals(oldBytes));
    },
  );

  test('same-length corruption is detected as well', () async {
    providerWrite = (written) {
      final corrupted = Uint8List.fromList(written);
      corrupted[corrupted.length - 1] ^= 0xFF;
      return corrupted;
    };
    final source = createSource(cached: FileContent(oldBytes));
    await expectLater(
      source.write(newBytes, null),
      throwsA(isA<io.FileSystemException>()),
    );
  });

  test(
    'a document that cannot be read back fails the save instead of passing '
    'unverified',
    () async {
      final source = createSource(cached: FileContent(oldBytes));
      documentVanishes = true;
      await expectLater(
        source.write(newBytes, null),
        throwsA(isA<io.FileSystemException>()),
      );
    },
  );

  test('failing to create the backup does not block saving', () async {
    // A regular file where the backup directory should be.
    final blocker = io.File('${root.path}/not_a_directory')
      ..writeAsStringSync('x');
    FileSourceLocal.debugBackupDirectoryOverride = () async =>
        fs.directory('${blocker.path}/backups');
    final source = createSource(cached: FileContent(oldBytes));

    await source.write(newBytes, null);
    expect(await document.readAsBytes(), equals(newBytes));

    FileSourceLocal.debugBackupDirectoryOverride = () async =>
        throw const io.FileSystemException('no app directory');
    await source.write(oldBytes, null);
    expect(await document.readAsBytes(), equals(oldBytes));
  });

  test('without previous content there is nothing to back up', () async {
    final source = createSource();
    await source.write(newBytes, null);
    expect(await document.readAsBytes(), equals(newBytes));
    expect((await source.backupFile()).existsSync(), isFalse);
  });

  test(
    'on Android the document is verified through the picker read path',
    () async {
      KeyNestPlatform.debugOverrideIsAndroid = true;
      final source = createSource(cached: FileContent(oldBytes));

      await source.write(newBytes, null);
      expect(readCopies, equals(1));

      providerWrite = (written) => Uint8List(0);
      await expectLater(
        source.write(oldBytes, null),
        throwsA(isA<io.FileSystemException>()),
      );
      expect(readCopies, equals(2));
      // The backup taken before the failed save is the last good content the
      // source knew about.
      expect(await (await source.backupFile()).readAsBytes(), equals(oldBytes));
    },
  );
}
