// Locking must hide the vault at once, wait for running saves before it
// releases them, and never lose changes that could not be written.

import 'dart:async';
import 'dart:io' as io;
import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/bloc/analytics.dart';
import 'package:keynest/bloc/app_data.dart';
import 'package:keynest/bloc/kdbx/file_source.dart';
import 'package:keynest/bloc/kdbx/file_source_local.dart';
import 'package:keynest/bloc/kdbx/vault_recovery_store.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/cloud_storage/cloud_storage_bloc.dart';
import 'package:keynest/services/security_service.dart';
import 'package:keynest/utils/path_utils.dart';
import 'package:mockito/mockito.dart';

import 'util/test_util.dart';

class _FakeAnalyticsEvents extends Mock implements AnalyticsEvents {}

class _FakeAnalytics extends Mock implements Analytics {
  @override
  final AnalyticsEvents events = _FakeAnalyticsEvents();
}

class _Delegate extends KdbxBlocDelegate {
  final kept = <String>[];
  final recovered = <String>[];

  @override
  void conflictMerged(FileSource source, KdbxFile file, MergeContext merge) {}

  @override
  void unsavedChangesKept(FileSource fileSource) => kept.add(fileSource.uuid);

  @override
  void unsavedChangesRecovered(FileSource fileSource) =>
      recovered.add(fileSource.uuid);
}

/// A local file whose writes can be held back or made to fail.
class _ControlledSource extends FileSourceLocal {
  _ControlledSource(super.file, {required super.uuid})
    : super(databaseName: 'Vault');

  Completer<void>? gate;
  bool failing = false;
  int writes = 0;

  @override
  Future<Map<String, dynamic>?> write(
    Uint8List bytes,
    Map<String, dynamic>? previousMetadata,
  ) async {
    await gate?.future;
    if (failing) {
      throw const io.FileSystemException('No space left on device');
    }
    writes++;
    return super.write(bytes, previousMetadata);
  }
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
  late _Delegate delegate;
  late String path;
  final credentials = Credentials(ProtectedValue.fromString('password123'));

  setUp(() async {
    dir = await io.Directory.systemTemp.createTemp('keynest_lock_');
    path = '${dir.path}${io.Platform.pathSeparator}vault.kdbx';
    VaultRecoveryStore.debugDirectoryOverride = () async =>
        io.Directory('${dir.path}${io.Platform.pathSeparator}recovery');
    final env = await TestUtil.createEnv();
    final analytics = _FakeAnalytics();
    delegate = _Delegate();
    kdbxBloc = KdbxBloc(
      env: env,
      appDataBloc: AppDataBloc(env),
      analytics: analytics,
      cloudStorageBloc: CloudStorageBloc(env, PathUtils(), analytics),
    )..delegate = delegate;
    // The native Argon2 library is not available to unit tests.
    kdbxBloc.kdbxFormat = KdbxFormat();
  });

  tearDown(() {
    VaultRecoveryStore.debugDirectoryOverride = null;
    kdbxBloc.dispose();
    try {
      dir.deleteSync(recursive: true);
    } catch (_) {}
  });

  Future<(_ControlledSource, KdbxFile)> openVault() async {
    final file = KdbxFormat().create(credentials, 'Vault');
    _entry(file, 'Original');
    // KDBX times have a resolution of one second, so entries that are "older"
    // have to be older by more than that.
    _entry(file, 'ToDelete').times.locationChanged.set(
      DateTime.now().toUtc().subtract(const Duration(hours: 1)),
    );
    final bytes = await file.save();
    io.File(path).writeAsBytesSync(bytes, flush: true);
    final source = _ControlledSource(
      FileSourceLocal.localFile(path),
      uuid: 'lock-test-vault',
    );
    await kdbxBloc.registerCreatedKdbxFile(
      fileSource: source,
      kdbxFile: file,
      bytes: bytes,
    );
    return (source, file);
  }

  Future<KdbxFile> reopen() async {
    final source = _ControlledSource(
      FileSourceLocal.localFile(path),
      uuid: 'lock-test-vault',
    );
    final result = await kdbxBloc.openFile(source, credentials).first;
    return result.kdbxOpenedFile!.kdbxFile;
  }

  Future<KdbxFile> onDisk() =>
      KdbxFormat().read(io.File(path).readAsBytesSync(), credentials);

  test('closing waits for a running save and opening waits for closing', () async {
    final (source, file) = await openVault();
    _entry(file, 'Edited');
    source.gate = Completer<void>();
    final saving = kdbxBloc.saveFile(file);
    await Future<void>.delayed(Duration.zero);

    final closing = kdbxBloc.closeAllFiles(clearQuickUnlock: false);
    expect(kdbxBloc.isClosingAllFiles, isTrue);
    final reopening = reopen();
    var reopened = false;
    unawaited(reopening.then((_) => reopened = true));
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(reopened, isFalse, reason: 'the file is still being written');

    source.gate!.complete();
    await saving;
    await closing;
    expect(kdbxBloc.isClosingAllFiles, isFalse);
    final fresh = await reopening;
    expect(identical(fresh, file), isFalse);
    expect(_titles(fresh), contains('Edited'));
    expect(kdbxBloc.openedFilesKdbx, [fresh]);
  });

  test('locking twice at once closes once and does not hang', () async {
    await openVault();
    await Future.wait([
      kdbxBloc.closeAllFiles(clearQuickUnlock: false),
      kdbxBloc.closeAllFiles(clearQuickUnlock: false),
    ]);
    expect(kdbxBloc.openedFilesKdbx, isEmpty);
    expect(kdbxBloc.isClosingAllFiles, isFalse);
  });

  test('a failed save is tried again when locking', () async {
    final (source, file) = await openVault();
    _entry(file, 'Edited');
    source.failing = true;
    await expectLater(
      kdbxBloc.saveFile(file),
      throwsA(isA<io.FileSystemException>()),
    );
    source.failing = false;

    await kdbxBloc.closeAllFiles(clearQuickUnlock: false);
    expect(_titles(await onDisk()), contains('Edited'));
    expect(delegate.kept, isEmpty);
  });

  test('changes that cannot be written survive locking', () async {
    final (source, file) = await openVault();
    _entry(file, 'Edited');
    file.deleteEntry(
      file.body.rootGroup.getAllEntries().firstWhere(
        (e) => e.getString(KdbxKeyCommon.TITLE)?.getText() == 'ToDelete',
      ),
    );
    source.failing = true;
    await expectLater(kdbxBloc.saveFile(file), throwsA(anything));
    await kdbxBloc.closeAllFiles(clearQuickUnlock: false);
    expect(delegate.kept, ['lock-test-vault']);
    expect(_titles(await onDisk()), {'Original', 'ToDelete'});

    // Meanwhile another device added something.
    final external = await onDisk();
    _entry(external, 'AddedElsewhere');
    io.File(path).writeAsBytesSync(await external.save(), flush: true);

    final fresh = await reopen();
    expect(delegate.recovered, ['lock-test-vault']);
    for (final vault in [fresh, await onDisk()]) {
      final live = vault.body.rootGroup.entries
          .map((e) => e.getString(KdbxKeyCommon.TITLE)?.getText())
          .toSet();
      expect(live, {'Original', 'Edited', 'AddedElsewhere'});
    }
    expect(await VaultRecoveryStore().read('lock-test-vault'), isNull);
  });

  test('a kept copy that needs another password is left alone', () async {
    await openVault();
    await kdbxBloc.closeAllFiles(clearQuickUnlock: false);
    final other = KdbxFormat().create(
      Credentials(ProtectedValue.fromString('other')),
      'Vault',
    );
    await VaultRecoveryStore().write(
      'lock-test-vault',
      content: await other.save(),
      base: null,
    );
    final fresh = await reopen();
    expect(_titles(fresh), {'Original', 'ToDelete'});
    expect(await VaultRecoveryStore().read('lock-test-vault'), isNotNull);
  });

  group('system lock', () {
    final manager = SecurityLifecycleManager.instance;
    final source = FileSourceUrl(
      Uri.parse('https://example.com/test.kdbx'),
      uuid: 'system-lock',
      databaseName: 'Personal',
    );

    tearDown(() async {
      QuickUnlockStorage.clearSession();
      await SecuritySettingsStore.instance.save(autoLockSeconds: 300);
    });

    test('locks without waiting for the idle time', () async {
      await SecuritySettingsStore.instance.save(autoLockSeconds: 300);
      QuickUnlockStorage.cacheSessionCredentials({source: credentials});
      manager.handleSystemLocked();
      expect(QuickUnlockStorage.hasSessionCredentials, isFalse);
    });

    test('respects "Never"', () async {
      await SecuritySettingsStore.instance.save(autoLockSeconds: -1);
      QuickUnlockStorage.cacheSessionCredentials({source: credentials});
      manager.handleSystemLocked();
      expect(QuickUnlockStorage.hasSessionCredentials, isTrue);
    });
  });
}
