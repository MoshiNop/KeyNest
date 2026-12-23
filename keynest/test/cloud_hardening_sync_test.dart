// ignore_for_file: implementation_imports, invalid_use_of_visible_for_testing_member, invalid_use_of_internal_member

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:biometric_storage/biometric_storage.dart';
import 'package:clock/clock.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:kdbx/kdbx.dart';
import 'package:kdbx/src/kdbx_entry.dart';
import 'package:kdbx/src/kdbx_object.dart';
import 'package:keynest/cloud_storage/cloud_http_timeouts.dart';
import 'package:keynest/cloud_storage/cloud_storage_helper.dart';
import 'package:keynest/cloud_storage/cloud_storage_provider.dart';
import 'package:keynest/cloud_storage/dropbox/dropbox_auth.dart';
import 'package:keynest/cloud_storage/dropbox/dropbox_client.dart';
import 'package:keynest/cloud_storage/dropbox/dropbox_merge_engine.dart';
import 'package:keynest/cloud_storage/dropbox/dropbox_sync_engine.dart';
import 'package:keynest/cloud_storage/dropbox/dropbox_sync_state.dart';
import 'package:keynest/cloud_storage/google_drive/google_drive_provider.dart';
import 'package:keynest/cloud_storage/google_drive/sync/gdrive_auth.dart';
import 'package:keynest/cloud_storage/google_drive/sync/gdrive_client.dart';
import 'package:keynest/cloud_storage/google_drive/sync/gdrive_sync_engine.dart';
import 'package:keynest/cloud_storage/google_drive/sync/gdrive_sync_state.dart';
import 'package:keynest/env/_base.dart';

import 'util/test_util.dart';

class _FakeGoogleTokenSource implements GoogleDriveTokenSource {
  @override
  Future<String?> getAccessToken({bool forceRefresh = false}) async => 'tok';

  @override
  Future<bool> isSignedIn() async => true;

  @override
  Future<bool> signIn() async => true;

  @override
  Future<void> disconnect() async {}

  @override
  Future<void> clearCachedAccessToken() async {}

  @override
  void resetForNewConfiguration() {}

  @override
  String? get currentAccountEmail => 'test@example.com';

  @override
  String? get currentDisplayName => 'Test User';
}

/// In-memory stand-in for the platform secure storage file.
class _FakeStorageFile implements BiometricStorageFile {
  String? content;

  @override
  Future<String?> read({PromptInfo? promptInfo}) async => content;

  @override
  Future<void> write(String content, {PromptInfo? promptInfo}) async {
    this.content = content;
  }

  @override
  Future<void> delete({PromptInfo? promptInfo}) async {
    content = null;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

GoogleDriveClient _driveClient(http.Client mockHttp) => GoogleDriveClient(
  tokenSource: _FakeGoogleTokenSource(),
  httpClient: mockHttp,
);

DropboxClient _dropboxClient(http.Client mockHttp) {
  final client = DropboxClient(
    appKey: 'test_app_key',
    authService: DropboxAuthService(httpClient: mockHttp),
    getRefreshToken: () async => null,
    saveRefreshToken: (_) async {},
    clearCredentials: () async {},
    httpClient: mockHttp,
  );
  client.setInMemoryToken(
    DropboxTokenResponse(
      accessToken: 'tok',
      expiresAt: DateTime.now().add(const Duration(hours: 1)),
    ),
  );
  return client;
}

final _credentials = Credentials(ProtectedValue.fromString('master_pass_123'));

KdbxFile _createVault(String name) => KdbxFormat().create(_credentials, name);

KdbxEntry _addEntry(
  KdbxFile file,
  KdbxUuid uuid, {
  required String user,
  required String pass,
  required DateTime modTime,
}) {
  final entry = KdbxEntry.create(file, file.body.rootGroup);
  entry.forceSetUuid(uuid);
  entry.setString(KdbxKeyCommon.TITLE, PlainValue('Site'));
  entry.setString(KdbxKeyCommon.USER_NAME, PlainValue(user));
  entry.setString(KdbxKeyCommon.PASSWORD, ProtectedValue.fromString(pass));
  entry.times.lastModificationTime.set(modTime);
  file.body.rootGroup.addEntry(entry);
  return entry;
}

Map<String, dynamic> _dropboxMeta(String path, {int size = 0}) => {
  '.tag': 'file',
  'id': 'id:${path.hashCode}',
  'name': path.split('/').last,
  'path_lower': path.toLowerCase(),
  'path_display': path,
  'rev': 'rev_1',
  'size': size,
  'server_modified': '2026-10-07T12:00:00Z',
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Cloud request timeouts', () {
    test('transfer timeout scales with payload and is capped', () {
      expect(cloudMetadataTimeout, const Duration(seconds: 30));
      expect(cloudTransferTimeout(0), const Duration(seconds: 60));
      expect(
        cloudTransferTimeout(5 * 1024 * 1024),
        const Duration(seconds: 60 + 102),
      );
      expect(
        cloudTransferTimeout(1024 * 1024 * 1024),
        const Duration(minutes: 10),
      );
      // Unknown size (download without metadata at hand) uses the cap.
      expect(cloudTransferTimeout(), const Duration(minutes: 10));
    });

    test('Google Drive metadata call fails after 30 s on a stalled socket', () {
      fakeAsync((async) {
        final stalled = Completer<http.Response>();
        final client = _driveClient(MockClient((_) => stalled.future));

        Object? error;
        client.getFileMetadata('file_1').then<void>(
          (_) {},
          onError: (Object e) {
            error = e;
          },
        );

        async.elapse(const Duration(seconds: 29));
        expect(error, isNull);
        async.elapse(const Duration(seconds: 2));
        expect(error, isA<TimeoutException>());
      });
    });

    test('Dropbox upload timeout scales with the payload size', () {
      fakeAsync((async) {
        final stalled = Completer<http.Response>();
        final client = _dropboxClient(MockClient((_) => stalled.future));

        Object? error;
        client
            .uploadVault(
              vaultFilename: '/KeyNest/big.kdbx',
              bytes: Uint8List(5 * 1024 * 1024),
            )
            .then<void>(
              (_) {},
              onError: (Object e) {
                error = e;
              },
            );

        // The previous fixed 45 s limit would have cut this upload off.
        async.elapse(const Duration(seconds: 120));
        expect(error, isNull);
        async.elapse(const Duration(seconds: 60));
        expect(error, isA<TimeoutException>());
      });
    });

    test('Dropbox metadata call keeps its 45 s limit', () {
      fakeAsync((async) {
        final stalled = Completer<http.Response>();
        final client = _dropboxClient(MockClient((_) => stalled.future));

        Object? error;
        client.getMetadata('/KeyNest/a.kdbx').then<void>(
          (_) {},
          onError: (Object e) {
            error = e;
          },
        );

        async.elapse(const Duration(seconds: 44));
        expect(error, isNull);
        async.elapse(const Duration(seconds: 2));
        expect(error, isA<TimeoutException>());
      });
    });
  });

  group('Timeouts surface as an offline sync result', () {
    late Directory tempDir;

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('cloud_hardening_to_');
    });

    tearDown(() {
      if (tempDir.existsSync()) {
        tempDir.deleteSync(recursive: true);
      }
    });

    test('Google Drive engine', () async {
      final engine = GoogleDriveSyncEngine(
        client: _driveClient(
          MockClient((_) async => throw TimeoutException('stalled')),
        ),
        stateStore: GoogleDriveSyncStateStore(overrideSyncDir: tempDir),
      );

      final result = await engine.syncVault(
        vaultId: 'vault_timeout',
        vaultFilename: 'test.kdbx',
        getLocalBytes: () async => Uint8List(0),
        saveLocalBytes: (_) async {},
      );

      expect(result.status, GoogleDriveSyncStatus.offline);
    });

    test('Dropbox engine', () async {
      final engine = DropboxSyncEngine(
        client: _dropboxClient(
          MockClient((_) async => throw TimeoutException('stalled')),
        ),
        stateStore: DropboxSyncStateStore(overrideSyncDir: tempDir),
      );

      final result = await engine.syncVault(
        vaultId: 'vault_timeout',
        vaultFilename: 'test.kdbx',
        getLocalBytes: () async => Uint8List(0),
        saveLocalBytes: (_) async {},
      );

      expect(result.status, SyncStatus.offline);
    });
  });

  group('Download integrity checks', () {
    test('Google Drive download is verified against known md5/size', () async {
      final payload = Uint8List.fromList(List<int>.generate(64, (i) => i));
      final client = _driveClient(
        MockClient((_) async => http.Response.bytes(payload, 200)),
      );

      final ok = await client.downloadFile(
        'file_1',
        expectedMd5: GoogleDriveClient.computeMd5(payload),
        expectedSizeBytes: payload.length,
      );
      expect(ok, equals(payload));

      await expectLater(
        client.downloadFile(
          'file_1',
          expectedMd5: 'e10adc3949ba59abbe56e057f20f883e',
        ),
        throwsA(isA<GoogleDriveIntegrityException>()),
      );
      await expectLater(
        client.downloadFile('file_1', expectedSizeBytes: payload.length + 1),
        throwsA(isA<GoogleDriveIntegrityException>()),
      );
      // Without expectations nothing is verified (previous behaviour).
      expect(await client.downloadFile('file_1'), equals(payload));
    });

    test('Dropbox download is verified against the reported size', () async {
      final payload = Uint8List.fromList(List<int>.generate(32, (i) => i));
      var reportedSize = payload.length;
      final client = _dropboxClient(
        MockClient(
          (_) async => http.Response.bytes(
            payload,
            200,
            headers: {
              'dropbox-api-result': json.encode(
                _dropboxMeta('/KeyNest/a.kdbx', size: reportedSize),
              ),
            },
          ),
        ),
      );

      final ok = await client.downloadVault('/KeyNest/a.kdbx');
      expect(ok.bytes, equals(payload));

      reportedSize = payload.length + 10;
      await expectLater(
        client.downloadVault('/KeyNest/a.kdbx'),
        throwsA(isA<DropboxIntegrityException>()),
      );
      await expectLater(
        client.downloadRaw('/KeyNest/a.kdbx'),
        throwsA(isA<DropboxIntegrityException>()),
      );
    });
  });

  group('Dropbox legacy root migration', () {
    late Directory tempDir;

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('cloud_hardening_mv_');
    });

    tearDown(() {
      if (tempDir.existsSync()) {
        tempDir.deleteSync(recursive: true);
      }
    });

    Future<({List<String> moves, String? storedPath, DropboxSyncResult result})>
    runSync({required bool? allowLegacyRootMigration}) async {
      final vault = _createVault('Shared');
      final bytes = await vault.save();
      final stateStore = DropboxSyncStateStore(overrideSyncDir: tempDir);
      const vaultId = 'vault_root_user_chosen';
      // The remote path the user picked when opening the vault from Dropbox.
      await stateStore.setRemotePath(vaultId, '/shared.kdbx');
      await stateStore.setLastSyncedRev(vaultId, 'rev_1');

      final moves = <String>[];
      final mockHttp = MockClient((request) async {
        if (request.url.path == '/2/files/get_metadata') {
          final body = json.decode(request.body) as Map<String, dynamic>;
          final path = (body['path'] as String).toLowerCase();
          if (path == '/shared.kdbx') {
            return http.Response(
              json.encode(_dropboxMeta('/shared.kdbx', size: bytes.length)),
              200,
            );
          }
          return http.Response('{"error_summary": "path/not_found/"}', 409);
        }
        if (request.url.path == '/2/files/move_v2') {
          final body = json.decode(request.body) as Map<String, dynamic>;
          moves.add('${body['from_path']} -> ${body['to_path']}');
          return http.Response(
            json.encode({
              'metadata': _dropboxMeta(
                body['to_path'] as String,
                size: bytes.length,
              ),
            }),
            200,
          );
        }
        return http.Response('Unexpected ${request.url.path}', 500);
      });

      final engine = DropboxSyncEngine(
        client: _dropboxClient(mockHttp),
        stateStore: stateStore,
      );
      final result = allowLegacyRootMigration == null
          ? await engine.syncVault(
              vaultId: vaultId,
              vaultFilename: 'shared.kdbx',
              getLocalBytes: () async => bytes,
              saveLocalBytes: (_) async {},
            )
          : await engine.syncVault(
              vaultId: vaultId,
              vaultFilename: 'shared.kdbx',
              getLocalBytes: () async => bytes,
              saveLocalBytes: (_) async {},
              allowLegacyRootMigration: allowLegacyRootMigration,
            );
      return (
        moves: moves,
        storedPath: await stateStore.getRemotePath(vaultId),
        result: result,
      );
    }

    test('a user-chosen root file is never moved into /KeyNest', () async {
      final run = await runSync(allowLegacyRootMigration: false);

      expect(run.moves, isEmpty);
      expect(run.storedPath, '/shared.kdbx');
      expect(run.result.status, SyncStatus.upToDate);
    });

    test('the legacy migration still runs by default', () async {
      final run = await runSync(allowLegacyRootMigration: null);

      expect(run.moves, ['/shared.kdbx -> /KeyNest/shared.kdbx']);
      expect(run.storedPath, '/KeyNest/shared.kdbx');
    });
  });

  group('GoogleDriveProvider', () {
    CloudStorageEntity entity() => CloudStorageEntity(
      (b) => b
        ..id = 'file_123'
        ..name = 'Vault.kdbx'
        ..type = CloudStorageEntityType.file
        ..path = '/KeyNest/Vault.kdbx',
    );

    GoogleDriveProvider providerWith(http.Client mockHttp) {
      final provider = GoogleDriveProvider(
        env: TestEnv(EnvSecrets.nullSecrets),
        helper: CloudStorageHelperMock(),
      );
      provider.driveClient = _driveClient(mockHttp);
      return provider;
    }

    test(
      'loadEntity records the md5 of the bytes it returns, not of a '
      'different revision',
      () async {
        final oldBytes = Uint8List.fromList([1, 2, 3, 4]);
        final newBytes = Uint8List.fromList([9, 8, 7, 6, 5]);
        var metadataCalls = 0;
        final mockHttp = MockClient((request) async {
          if (request.url.queryParameters['alt'] == 'media') {
            // The remote already holds the new revision when downloading.
            return http.Response.bytes(newBytes, 200);
          }
          metadataCalls++;
          // Metadata still describes the old revision on the first read.
          final stale = metadataCalls == 1;
          return http.Response(
            json.encode({
              'id': 'file_123',
              'name': 'Vault.kdbx',
              'md5Checksum': GoogleDriveClient.computeMd5(
                stale ? oldBytes : newBytes,
              ),
              'version': stale ? '8' : '9',
            }),
            200,
          );
        });

        final content = await providerWith(mockHttp).loadEntity(entity());
        final meta = content.metadata!.values.single as Map<String, dynamic>;

        expect(content.content, equals(newBytes));
        expect(meta['md5Checksum'], GoogleDriveClient.computeMd5(newBytes));
        expect(meta['version'], 9);
        expect(metadataCalls, 2, reason: 'retries once on mismatch');
      },
    );

    test(
      'loadEntity drops the version when it cannot be matched to the bytes',
      () async {
        final bytes = Uint8List.fromList([1, 2, 3, 4]);
        final mockHttp = MockClient((request) async {
          if (request.url.queryParameters['alt'] == 'media') {
            return http.Response.bytes(bytes, 200);
          }
          return http.Response(
            json.encode({
              'id': 'file_123',
              'name': 'Vault.kdbx',
              'md5Checksum': 'ffffffffffffffffffffffffffffffff',
              'version': '8',
            }),
            200,
          );
        });

        final content = await providerWith(mockHttp).loadEntity(entity());
        final meta = content.metadata!.values.single as Map<String, dynamic>;

        expect(meta['md5Checksum'], GoogleDriveClient.computeMd5(bytes));
        expect(meta['version'], isNull);
      },
    );

    test('search() and list() rethrow instead of reporting no vaults', () async {
      final tempDir = await Directory.systemTemp.createTemp(
        'cloud_hardening_gp_',
      );
      addTearDown(() => tempDir.deleteSync(recursive: true));
      final provider = providerWith(
        MockClient((_) async => throw http.ClientException('offline')),
      );
      provider.stateStore = GoogleDriveSyncStateStore(overrideSyncDir: tempDir);

      await expectLater(
        provider.search(),
        throwsA(isA<http.ClientException>()),
      );
      await expectLater(provider.list(), throwsA(isA<http.ClientException>()));
    });
  });

  group('Vault merge engine', () {
    test('history limit follows the vault setting', () {
      expect(DropboxVaultMergeEngine.resolveHistoryLimit(null), 10);
      expect(DropboxVaultMergeEngine.resolveHistoryLimit(0), 10);
      expect(DropboxVaultMergeEngine.resolveHistoryLimit(25), 25);
      expect(DropboxVaultMergeEngine.resolveHistoryLimit(3), 3);
      // Negative means unlimited in KDBX.
      expect(DropboxVaultMergeEngine.resolveHistoryLimit(-1), isNull);
    });

    test('merge does not truncate history below the vault limit', () {
      final local = _createVault('Vault');
      final remote = _createVault('Vault');
      remote.body.rootGroup.forceSetUuid(local.body.rootGroup.uuid);
      // KDBX default written by the library is 20.
      expect(local.body.meta.historyMaxItems.get(), 20);

      final uuid = KdbxUuid.random();
      final t0 = DateTime.utc(2026, 1, 1);
      final localEntry = _addEntry(
        local,
        uuid,
        user: 'user',
        pass: 'pass',
        modTime: t0.add(const Duration(days: 40)),
      );
      _addEntry(
        remote,
        uuid,
        user: 'user',
        pass: 'pass',
        modTime: t0.add(const Duration(days: 40)),
      );
      for (var i = 0; i < 15; i++) {
        final h = localEntry.cloneInto(
          local.body.rootGroup,
          toHistoryEntry: true,
        );
        h.times.lastModificationTime.set(t0.add(Duration(days: i)));
        localEntry.history.add(h);
      }

      DropboxVaultMergeEngine.merge(localFile: local, remoteFile: remote);
      expect(localEntry.history.length, 15);

      // A smaller configured limit is honoured.
      local.body.meta.historyMaxItems.set(4);
      DropboxVaultMergeEngine.merge(localFile: local, remoteFile: remote);
      expect(localEntry.history.length, 4);
    });

    test(
      'a field-level merge that took fields from both sides gets a new '
      'modification time',
      () {
        final base = _createVault('Vault');
        final local = _createVault('Vault');
        final remote = _createVault('Vault');
        local.body.rootGroup.forceSetUuid(base.body.rootGroup.uuid);
        remote.body.rootGroup.forceSetUuid(base.body.rootGroup.uuid);

        final uuid = KdbxUuid.random();
        final tBase = DateTime.utc(2026, 1, 1);
        final tLocal = DateTime.utc(2026, 1, 2);
        final tRemote = DateTime.utc(2026, 1, 3);
        final mergeTime = DateTime.utc(2026, 2, 1, 12);

        _addEntry(base, uuid, user: 'user', pass: 'pass', modTime: tBase);
        // Local changed the user name, remote changed the password.
        _addEntry(local, uuid, user: 'local_user', pass: 'pass', modTime: tLocal);
        final remoteEntry = _addEntry(
          remote,
          uuid,
          user: 'user',
          pass: 'remote_pass',
          modTime: tRemote,
        );

        withClock(Clock.fixed(mergeTime), () {
          DropboxVaultMergeEngine.merge(
            localFile: local,
            remoteFile: remote,
            baseFile: base,
          );
        });

        final merged = local.body.rootGroup.getAllEntries().firstWhere(
          (e) => e.uuid == uuid,
        );
        expect(
          merged.getString(KdbxKeyCommon.USER_NAME)?.getText(),
          'local_user',
        );
        expect(
          merged.getString(KdbxKeyCommon.PASSWORD)?.getText(),
          'remote_pass',
        );
        expect(merged.times.lastModificationTime.get(), mergeTime);

        // A peer still holding the remote state and no base copy must now
        // adopt the merged entry instead of keeping its stale values.
        withClock(Clock.fixed(mergeTime), () {
          DropboxVaultMergeEngine.merge(localFile: remote, remoteFile: local);
        });
        expect(
          remoteEntry.getString(KdbxKeyCommon.USER_NAME)?.getText(),
          'local_user',
        );
        expect(
          remoteEntry.getString(KdbxKeyCommon.PASSWORD)?.getText(),
          'remote_pass',
        );
      },
    );

    test('a merge that only adopts one side keeps that side\'s time', () {
      final base = _createVault('Vault');
      final local = _createVault('Vault');
      final remote = _createVault('Vault');
      local.body.rootGroup.forceSetUuid(base.body.rootGroup.uuid);
      remote.body.rootGroup.forceSetUuid(base.body.rootGroup.uuid);

      final uuid = KdbxUuid.random();
      final tBase = DateTime.utc(2026, 1, 1);
      final tRemote = DateTime.utc(2026, 1, 3);
      _addEntry(base, uuid, user: 'user', pass: 'pass', modTime: tBase);
      _addEntry(local, uuid, user: 'user', pass: 'pass', modTime: tBase);
      _addEntry(remote, uuid, user: 'user', pass: 'new', modTime: tRemote);

      DropboxVaultMergeEngine.merge(
        localFile: local,
        remoteFile: remote,
        baseFile: base,
      );

      final merged = local.body.rootGroup.getAllEntries().firstWhere(
        (e) => e.uuid == uuid,
      );
      expect(merged.getString(KdbxKeyCommon.PASSWORD)?.getText(), 'new');
      expect(merged.times.lastModificationTime.get(), tRemote);
    });
  });

  group('Credential store', () {
    CloudStorageHelper helperWith(_FakeStorageFile storage) =>
        CloudStorageHelper(
          TestEnv(EnvSecrets.nullSecrets),
          TestPathUtil(),
          MockAnalytics(),
          storageFile: storage,
        );

    test('saving one provider keeps the others', () async {
      final storage = _FakeStorageFile();
      final helper = helperWith(storage);

      await helper.saveCredentials('DropboxProvider', 'dropbox_token');
      await helper.saveCredentials('WebDavProvider', 'webdav_creds');

      expect(await helper.loadCredentials('DropboxProvider'), 'dropbox_token');
      expect(await helper.loadCredentials('WebDavProvider'), 'webdav_creds');
    });

    test(
      'an unreadable store is not overwritten by a save and is kept aside',
      () async {
        const unreadable = '{"DropboxProvider": "dropbox_token", "GoogleDr';
        final storage = _FakeStorageFile()..content = unreadable;
        final helper = helperWith(storage);

        // Reading for display stays tolerant.
        expect(await helper.loadCredentials('DropboxProvider'), isNull);

        await expectLater(
          helper.saveCredentials('WebDavProvider', 'webdav_creds'),
          throwsA(isA<CloudCredentialStoreUnreadableException>()),
        );

        // Nothing was saved, and the unreadable payload was preserved.
        final kept = json.decode(storage.content!) as Map<String, dynamic>;
        expect(kept.containsKey('WebDavProvider'), isFalse);
        expect(kept[CloudStorageHelper.unreadableBackupKey], unreadable);

        // The user can retry; the store works again and keeps the backup.
        await helper.saveCredentials('WebDavProvider', 'webdav_creds');
        expect(await helper.loadCredentials('WebDavProvider'), 'webdav_creds');
        final after = json.decode(storage.content!) as Map<String, dynamic>;
        expect(after[CloudStorageHelper.unreadableBackupKey], unreadable);
      },
    );
  });

  group('Dropbox OAuth loopback listener', () {
    Future<int> freePort() async {
      final socket = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
      final port = socket.port;
      await socket.close();
      return port;
    }

    test('cancel signal stops the listener and frees the port', () async {
      final port = await freePort();
      final authService = DropboxAuthService();
      final session = DropboxPkceSession.create(
        appKey: 'test_app_key',
        redirectUri: 'http://127.0.0.1:$port/oauth_callback',
      );
      final cancel = Completer<void>();

      final capture = authService.captureLoopbackRedirect(
        port: port,
        session: session,
        cancelSignal: cancel.future,
      );

      // Let the listener bind, then cancel as the modal does on dispose.
      await Future<void>.delayed(const Duration(milliseconds: 100));
      cancel.complete();

      expect(await capture.timeout(const Duration(seconds: 5)), isNull);

      // The port can be bound again right away by a new session.
      final rebound = await HttpServer.bind(InternetAddress.loopbackIPv4, port);
      await rebound.close(force: true);
    });

    test('a signal that fired before the listener started still stops it', () async {
      final port = await freePort();
      final authService = DropboxAuthService();
      final session = DropboxPkceSession.create(
        appKey: 'test_app_key',
        redirectUri: 'http://127.0.0.1:$port/oauth_callback',
      );

      final result = await authService
          .captureLoopbackRedirect(
            port: port,
            session: session,
            cancelSignal: Future<void>.value(),
          )
          .timeout(const Duration(seconds: 5));

      expect(result, isNull);
    });
  });
}
