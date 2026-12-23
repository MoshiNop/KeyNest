import 'dart:io' as io;

import 'package:flutter_test/flutter_test.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/bloc/analytics.dart';
import 'package:keynest/bloc/app_data.dart';
import 'package:keynest/bloc/kdbx/file_source_local.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/cloud_storage/cloud_storage_bloc.dart';
import 'package:keynest/utils/path_utils.dart';
import 'package:mockito/mockito.dart';

import 'util/test_util.dart';

class _FakeAnalyticsEvents extends Mock implements AnalyticsEvents {}

class _FakeAnalytics extends Mock implements Analytics {
  @override
  final AnalyticsEvents events = _FakeAnalyticsEvents();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late io.Directory dir;
  late io.File vaultFile;
  late KdbxBloc bloc;
  late KdbxFile vault;
  final credentials = Credentials(ProtectedValue.fromString('password123'));

  void add(KdbxFile file, String title) {
    final entry = KdbxEntry.create(file, file.body.rootGroup);
    file.body.rootGroup.addEntry(entry);
    entry.setString(KdbxKeyCommon.TITLE, PlainValue(title));
  }

  Set<String?> titles(KdbxFile file) => {
    for (final e in file.body.rootGroup.getAllEntries()) e.label,
  };

  Future<Set<String?>> stored() async => titles(
    await KdbxFormat().read(vaultFile.readAsBytesSync(), credentials),
  );

  setUp(() async {
    dir = await io.Directory.systemTemp.createTemp('keynest_restore_');
    final env = await TestUtil.createEnv();
    final analytics = _FakeAnalytics();
    bloc = KdbxBloc(
      env: env,
      appDataBloc: AppDataBloc(env),
      analytics: analytics,
      cloudStorageBloc: CloudStorageBloc(env, PathUtils(), analytics),
    )..kdbxFormat = KdbxFormat();

    vaultFile = io.File('${dir.path}${io.Platform.pathSeparator}vault.kdbx');
    vault = KdbxFormat().create(credentials, 'Vault');
    add(vault, 'Original');
    final bytes = await vault.save();
    vaultFile.writeAsBytesSync(bytes, flush: true);
    await bloc.registerCreatedKdbxFile(
      fileSource: FileSourceLocal(
        FileSourceLocal.localFile(vaultFile.path),
        uuid: 'restore-vault',
        databaseName: 'Vault',
      ),
      kdbxFile: vault,
      bytes: bytes,
    );
  });

  tearDown(() {
    bloc.dispose();
    try {
      dir.deleteSync(recursive: true);
    } catch (_) {}
  });

  group('Restoring a backup', () {
    test('replaces the contents instead of merging into them', () async {
      final backup = vaultFile.readAsBytesSync();
      vault.body.rootGroup.entries.first.setString(
        KdbxKeyCommon.TITLE,
        PlainValue('Renamed by mistake'),
      );
      add(vault, 'Added later');
      await bloc.saveFile(vault);

      await bloc.restoreBackup(bloc.fileForKdbxFile(vault), backup);

      expect(await stored(), {'Original'});
      final open = bloc.openedFilesKdbx.single;
      expect(titles(open), {'Original'});

      // The restored vault can be edited and saved like any other.
      add(open, 'After the restore');
      await bloc.saveFile(open);
      expect(await stored(), {'Original', 'After the restore'});
    });

    test('refuses a backup of another vault', () async {
      final other = KdbxFormat().create(credentials, 'Other');
      add(other, 'Foreign');
      await expectLater(
        bloc.restoreBackup(bloc.fileForKdbxFile(vault), await other.save()),
        throwsStateError,
      );
      expect(await stored(), {'Original'});
      expect(titles(bloc.openedFilesKdbx.single), {'Original'});
    });

    test('refuses a backup it cannot open', () async {
      final locked = KdbxFormat().create(
        Credentials(ProtectedValue.fromString('older password')),
        'Vault',
      );
      await expectLater(
        bloc.restoreBackup(bloc.fileForKdbxFile(vault), await locked.save()),
        throwsStateError,
      );
      expect(await stored(), {'Original'});
    });
  });

  group('Synchronizing with the storage', () {
    test('reports whether there was anything new', () async {
      expect(await bloc.syncWithStorage(bloc.fileForKdbxFile(vault)), isFalse);

      final external = await KdbxFormat().read(
        vaultFile.readAsBytesSync(),
        credentials,
      );
      add(external, 'Added elsewhere');
      vaultFile.writeAsBytesSync(await external.save(), flush: true);

      expect(await bloc.syncWithStorage(bloc.fileForKdbxFile(vault)), isTrue);
      expect(titles(vault), {'Original', 'Added elsewhere'});
    });

    test('fails when the file is gone', () async {
      vaultFile.deleteSync();
      await expectLater(
        bloc.syncWithStorage(bloc.fileForKdbxFile(vault)),
        throwsA(anything),
      );
    });
  });
}
