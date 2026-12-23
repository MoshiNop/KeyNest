// Regression test: a local vault changed on disk by another program must be
// merged on save, not overwritten.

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

KdbxEntry _entry(KdbxFile file, String title) {
  final entry = KdbxEntry.create(file, file.body.rootGroup);
  file.body.rootGroup.addEntry(entry);
  entry.setString(KdbxKeyCommon.TITLE, PlainValue(title));
  return entry;
}

Set<String?> _titles(KdbxFile file) => file.body.rootGroup
    .getAllEntries()
    .map((e) => e.getString(KdbxKeyCommon.TITLE)?.getText())
    .toSet();

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late io.Directory dir;
  late KdbxBloc kdbxBloc;
  final credentials = Credentials(ProtectedValue.fromString('password123'));

  setUp(() async {
    dir = await io.Directory.systemTemp.createTemp('keynest_ext_change_');
    final env = await TestUtil.createEnv();
    final analytics = _FakeAnalytics();
    kdbxBloc = KdbxBloc(
      env: env,
      appDataBloc: AppDataBloc(env),
      analytics: analytics,
      cloudStorageBloc: CloudStorageBloc(env, PathUtils(), analytics),
    );
    // The native Argon2 library is not available to unit tests.
    kdbxBloc.kdbxFormat = KdbxFormat();
  });

  tearDown(() {
    kdbxBloc.dispose();
    try {
      dir.deleteSync(recursive: true);
    } catch (_) {}
  });

  test('saving merges changes another program wrote to the file', () async {
    final path = '${dir.path}${io.Platform.pathSeparator}vault.kdbx';
    final kdbxFile = KdbxFormat().create(credentials, 'Vault');
    _entry(kdbxFile, 'Original');
    final initialBytes = await kdbxFile.save();
    io.File(path).writeAsBytesSync(initialBytes, flush: true);

    final source = FileSourceLocal(
      FileSourceLocal.localFile(path),
      uuid: 'ext-change-vault',
      databaseName: 'Vault',
    );
    await kdbxBloc.registerCreatedKdbxFile(
      fileSource: source,
      kdbxFile: kdbxFile,
      bytes: initialBytes,
    );

    // Another application (KeePassXC, a sync client) rewrites the file.
    final external = await KdbxFormat().read(initialBytes, credentials);
    _entry(external, 'AddedElsewhere');
    io.File(path).writeAsBytesSync(await external.save(), flush: true);

    // The user edits in KeyNest and saves.
    _entry(kdbxFile, 'AddedInKeyNest');
    await kdbxBloc.saveFile(kdbxFile);

    final onDisk = await KdbxFormat().read(
      io.File(path).readAsBytesSync(),
      credentials,
    );
    expect(
      _titles(onDisk),
      containsAll(<String>['Original', 'AddedElsewhere', 'AddedInKeyNest']),
    );
    // The open vault shows the foreign change as well.
    expect(_titles(kdbxFile), contains('AddedElsewhere'));
  });

  test('an untouched file is saved without a merge round trip', () async {
    final path = '${dir.path}${io.Platform.pathSeparator}vault.kdbx';
    final kdbxFile = KdbxFormat().create(credentials, 'Vault');
    _entry(kdbxFile, 'Original');
    final initialBytes = await kdbxFile.save();
    io.File(path).writeAsBytesSync(initialBytes, flush: true);

    final source = FileSourceLocal(
      FileSourceLocal.localFile(path),
      uuid: 'ext-change-vault-2',
      databaseName: 'Vault',
    );
    await kdbxBloc.registerCreatedKdbxFile(
      fileSource: source,
      kdbxFile: kdbxFile,
      bytes: initialBytes,
    );

    for (final title in ['First', 'Second']) {
      _entry(kdbxFile, title);
      await kdbxBloc.saveFile(kdbxFile);
    }

    final onDisk = await KdbxFormat().read(
      io.File(path).readAsBytesSync(),
      credentials,
    );
    expect(_titles(onDisk), {'Original', 'First', 'Second'});
  });
}
