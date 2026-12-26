// A KDBX import either lands completely, in memory and on disk, or changes
// nothing.

import 'dart:io' as io;
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/bloc/app_data.dart';
import 'package:keynest/bloc/kdbx/file_source_local.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/cloud_storage/cloud_storage_bloc.dart';
import 'package:keynest/services/keynest_import_export_service.dart';
import 'package:keynest/utils/path_utils.dart';

import 'lock_and_recovery_test.dart' show FakeAnalytics;
import 'util/test_util.dart';

class _Source extends FileSourceLocal {
  _Source(super.file) : super(uuid: 'import-vault', databaseName: 'Vault');

  /// Number of writes that still succeed.
  int? writesLeft;

  @override
  Future<Map<String, dynamic>?> write(
    Uint8List bytes,
    Map<String, dynamic>? previousMetadata,
  ) async {
    final left = writesLeft;
    if (left != null) {
      if (left == 0) {
        throw const io.FileSystemException('No space left on device');
      }
      writesLeft = left - 1;
    }
    return super.write(bytes, previousMetadata);
  }
}

KdbxEntry _entry(
  KdbxFile file,
  String title, {
  String password = 'pw',
  KdbxGroup? group,
}) {
  final parent = group ?? file.body.rootGroup;
  final entry = KdbxEntry.create(file, parent);
  parent.addEntry(entry);
  entry
    ..setString(KdbxKeyCommon.TITLE, PlainValue(title))
    ..setString(KdbxKeyCommon.USER_NAME, PlainValue('user'))
    ..setString(KdbxKeyCommon.PASSWORD, ProtectedValue.fromString(password));
  return entry;
}

Map<String?, String?> _content(KdbxFile file) => {
  for (final e in file.body.rootGroup.getAllEntries())
    e.getString(KdbxKeyCommon.TITLE)?.getText(): e
        .getString(KdbxKeyCommon.PASSWORD)
        ?.getText(),
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late io.Directory dir;
  late KdbxBloc bloc;
  late _Source source;
  late KdbxFile vault;
  final credentials = Credentials(ProtectedValue.fromString('target'));

  setUp(() async {
    dir = await io.Directory.systemTemp.createTemp('keynest_import_');
    final env = await TestUtil.createEnv();
    final analytics = FakeAnalytics();
    bloc = KdbxBloc(
      env: env,
      appDataBloc: AppDataBloc(env),
      analytics: analytics,
      cloudStorageBloc: CloudStorageBloc(env, PathUtils(), analytics),
    )..kdbxFormat = KdbxFormat();
    vault = KdbxFormat().create(credentials, 'Vault');
    _entry(vault, 'Shared', password: 'old').times.lastModificationTime.set(
      DateTime.utc(2020),
    );
    _entry(vault, 'Mine');
    final bytes = await vault.save();
    source = _Source(FileSourceLocal.localFile('${dir.path}/vault.kdbx'));
    await source.file.writeAsBytes(bytes, flush: true);
    await bloc.registerCreatedKdbxFile(
      fileSource: source,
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

  Future<KdbxFile> onDisk() async =>
      KdbxFormat().read(await source.file.readAsBytes(), credentials);

  final attachment = Uint8List.fromList(List.generate(64, (i) => i));

  Future<Uint8List> external() async {
    final file = KdbxFormat().create(
      Credentials.composite(ProtectedValue.fromString('source'), null),
      'Other',
    );
    final folder = file.createGroup(parent: file.body.rootGroup, name: 'Work');
    _entry(file, 'Shared', password: 'new');
    _entry(file, 'Imported', group: folder).createBinary(
      isProtected: false,
      name: 'scan.bin',
      bytes: attachment,
    );
    return file.save();
  }

  test('a successful import is in memory and on disk', () async {
    final result = await KeyNestImportExportService.importKdbxBytes(
      kdbxBloc: bloc,
      targetFile: vault,
      bytes: await external(),
      password: 'source',
    );
    expect(result.success, isTrue, reason: result.message);
    expect(result.count, 2);
    for (final file in [vault, await onDisk()]) {
      expect(_content(file), {
        'Shared': 'new',
        'Mine': 'pw',
        'Imported': 'pw',
      });
      final imported = file.body.rootGroup.getAllEntries().firstWhere(
        (e) => e.getString(KdbxKeyCommon.TITLE)?.getText() == 'Imported',
      );
      expect(imported.parent?.name.get(), 'Work');
      expect(imported.binaryEntries.single.value.value, attachment);
      expect(file.ctx.binariesIterable, hasLength(1));
      final shared = file.body.rootGroup.getAllEntries().firstWhere(
        (e) => e.getString(KdbxKeyCommon.TITLE)?.getText() == 'Shared',
      );
      expect(
        shared.history.map(
          (h) => h.getString(KdbxKeyCommon.PASSWORD)?.getText(),
        ),
        ['old'],
      );
    }
    expect(vault.isDirty, isFalse);
  });

  test('imports into the chosen folder of the open vault', () async {
    final group = vault.createGroup(
      parent: vault.body.rootGroup,
      name: 'Inbox',
    );
    final result = await KeyNestImportExportService.importKdbxBytes(
      kdbxBloc: bloc,
      targetFile: vault,
      targetGroup: group,
      bytes: await external(),
      password: 'source',
    );
    expect(result.success, isTrue, reason: result.message);
    expect(group.getAllEntries().map((e) => e.parent?.name.get()), ['Work']);
  });

  for (final writes in [0, 1]) {
    test('nothing changes when write ${writes + 1} fails', () async {
      final before = _content(vault);
      source.writesLeft = writes;
      final result = await KeyNestImportExportService.importKdbxBytes(
        kdbxBloc: bloc,
        targetFile: vault,
        bytes: await external(),
        password: 'source',
      );
      expect(result.success, isFalse);
      expect(_content(vault), before);
      expect(vault.body.rootGroup.groups, isEmpty);
      expect(_content(await onDisk()), before);
    });
  }

  test('Bitwarden folders and collections become folders', () async {
    final result = await KeyNestImportExportService.importJsonText(
      kdbxBloc: bloc,
      targetFile: vault,
      jsonText: '''
{
  "encrypted": false,
  "folders": [
    {"id": "f1", "name": "Work/Servers"},
    {"id": "f2", "name": "Private"}
  ],
  "collections": [{"id": "c1", "name": "Team"}],
  "items": [
    {"type": 1, "name": "A", "folderId": "f1",
     "login": {"username": "a", "password": "1"}},
    {"type": 1, "name": "B", "folderId": "f2",
     "login": {"username": "b", "password": "2"}},
    {"type": 1, "name": "C", "folderId": null, "collectionIds": ["c1"],
     "login": {"username": "c", "password": "3"}},
    {"type": 1, "name": "D", "folderId": "unknown",
     "login": {"username": "d", "password": "4"}}
  ]
}''',
    );
    expect(result.success, isTrue, reason: result.message);
    String path(String title) {
      final names = <String>[];
      var group = vault.body.rootGroup
          .getAllEntries()
          .firstWhere(
            (e) => e.getString(KdbxKeyCommon.TITLE)?.getText() == title,
          )
          .parent;
      while (group != null && group != vault.body.rootGroup) {
        names.insert(0, group.name.get()!);
        group = group.parent;
      }
      return names.join('/');
    }

    expect(path('A'), 'Work/Servers');
    expect(path('B'), 'Private');
    expect(path('C'), 'Team');
    expect(path('D'), '');
  });
}
