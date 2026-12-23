// ignore_for_file: implementation_imports, invalid_use_of_visible_for_testing_member, invalid_use_of_internal_member

// Regression tests for the production-hardening audit: data-loss paths in the
// core data layer and in cloud synchronization.

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:kdbx/kdbx.dart';
import 'package:kdbx/src/kdbx_entry.dart' show KdbxEntryInternal;
import 'package:keynest/bloc/kdbx/file_content.dart';
import 'package:keynest/cloud_storage/dropbox/dropbox_client.dart';
import 'package:keynest/cloud_storage/google_drive/sync/gdrive_auth.dart';
import 'package:keynest/cloud_storage/google_drive/sync/gdrive_client.dart';
import 'package:keynest/cloud_storage/google_drive/sync/gdrive_sync_engine.dart';
import 'package:keynest/cloud_storage/google_drive/sync/gdrive_sync_state.dart';
import 'package:keynest/services/keynest_vault_merge_engine.dart';
import 'package:keynest/utils/item_type_helper.dart';
import 'package:mockito/mockito.dart';

import 'util/test_util.mocks.dart';

KdbxFile _vault(String name) => KdbxFormat().create(
  Credentials(ProtectedValue.fromString('password123')),
  name,
);

KdbxEntry _entry(KdbxFile file, String title, String password) {
  final entry = KdbxEntry.create(file, file.body.rootGroup);
  file.body.rootGroup.addEntry(entry);
  entry.setString(KdbxKeyCommon.TITLE, PlainValue(title));
  entry.setString(
    KdbxKeyCommon.PASSWORD,
    ProtectedValue.fromString(password),
  );
  return entry;
}

/// Gives [entry] one history revision holding [oldPassword].
void _addHistory(KdbxEntry entry, String oldPassword) {
  final revision = entry.cloneInto(entry.parent!, toHistoryEntry: true);
  revision.setString(
    KdbxKeyCommon.PASSWORD,
    ProtectedValue.fromString(oldPassword),
  );
  entry.history.add(revision);
}

Set<String?> _titles(KdbxFile file) => file.body.rootGroup
    .getAllEntries()
    .map((e) => e.getString(KdbxKeyCommon.TITLE)?.getText())
    .toSet();

void main() {
  group('Cross-vault copy and move', () {
    test('a failed source save never removes the copy from the target', () async {
      final source = _vault('Source');
      final target = _vault('Target');
      final entry = _entry(source, 'Bank', 'secret');

      final bloc = MockKdbxBloc();
      when(bloc.saveFile(any)).thenAnswer((invocation) async {
        if (identical(invocation.positionalArguments.first, source)) {
          throw const FileSystemException('read-only file');
        }
        return FileContent(Uint8List(0));
      });

      await expectLater(
        KeyNestItemTypeHelper.moveEntryToGroup(
          sourceEntry: entry,
          targetGroup: target.body.rootGroup,
          kdbxBloc: bloc,
        ),
        throwsA(isA<FileSystemException>()),
      );

      // The entry must survive in at least one vault. Previously the rollback
      // deleted the copy while the original stayed deleted in memory.
      expect(_titles(target), contains('Bank'));
    });

    test('copy keeps password history and stores attachments once', () async {
      final source = _vault('Source');
      final target = _vault('Target');
      final entry = _entry(source, 'Mail', 'current');
      _addHistory(entry, 'previous');
      entry.createBinary(
        isProtected: false,
        name: 'recovery.txt',
        bytes: Uint8List.fromList(utf8.encode('codes')),
      );

      final copied = await KeyNestItemTypeHelper.copyEntryToGroup(
        sourceEntry: entry,
        targetGroup: target.body.rootGroup,
        saveImmediately: false,
      );

      expect(copied.history, hasLength(1));
      expect(
        copied.history.single.getString(KdbxKeyCommon.PASSWORD)?.getText(),
        'previous',
      );
      expect(copied.binaryEntries, hasLength(1));
      // Exactly one binary in the file: no unreferenced duplicate.
      expect(target.ctx.binariesIterable, hasLength(1));
    });
  });

  group('Vault merge', () {
    late MockKdbxBloc bloc;

    setUp(() {
      bloc = MockKdbxBloc();
      when(
        bloc.saveFile(any),
      ).thenAnswer((_) async => FileContent(Uint8List(0)));
    });

    test('merged entries keep history and creation time', () async {
      final source = _vault('Source');
      final destination = _vault('Destination');
      final entry = _entry(source, 'Forum', 'current');
      final created = DateTime.utc(2020, 5, 17, 10);
      entry.times.creationTime.set(created);
      _addHistory(entry, 'previous');

      final result = await KeyNestVaultMergeEngine.mergeVaults(
        sourceVaults: [source],
        destinationVault: destination,
        kdbxBloc: bloc,
        duplicateStrategy: VaultMergeDuplicateStrategy.smartMerge,
      );
      expect(result.success, isTrue);

      final merged = destination.body.rootGroup.getAllEntries().singleWhere(
        (e) => e.getString(KdbxKeyCommon.TITLE)?.getText() == 'Forum',
      );
      expect(merged.history, hasLength(1));
      expect(
        merged.history.single.getString(KdbxKeyCommon.PASSWORD)?.getText(),
        'previous',
      );
      expect(merged.times.creationTime.get(), created);
    });

    test('repeating a merge does not multiply attachments', () async {
      final source = _vault('Source');
      final destination = _vault('Destination');
      final entry = _entry(source, 'Docs', 'pw');
      entry.createBinary(
        isProtected: false,
        name: 'scan.pdf',
        bytes: Uint8List.fromList([1, 2, 3, 4]),
      );

      for (var i = 0; i < 3; i++) {
        // Make the source look newer so the existing entry is updated again.
        entry.times.lastModificationTime.set(DateTime.utc(2030, 1, 1 + i));
        final result = await KeyNestVaultMergeEngine.mergeVaults(
          sourceVaults: [source],
          destinationVault: destination,
          kdbxBloc: bloc,
          duplicateStrategy: VaultMergeDuplicateStrategy.smartMerge,
        );
        expect(result.success, isTrue);
      }

      final merged = destination.body.rootGroup.getAllEntries().singleWhere(
        (e) => e.getString(KdbxKeyCommon.TITLE)?.getText() == 'Docs',
      );
      expect(merged.binaryEntries, hasLength(1));
    });
  });

  group('Dropbox API argument header', () {
    test('is pure ASCII and round-trips non-ASCII vault names', () {
      const path = '/KeyNest/Contraseñas Пароли 密码 🔐.kdbx';
      final header = encodeDropboxApiArg({'path': path, 'mute': false});

      expect(header.codeUnits.every((c) => c >= 0x20 && c <= 0x7E), isTrue);
      final decoded = json.decode(header) as Map<String, dynamic>;
      expect(decoded['path'], path);
      expect(decoded['mute'], false);
    });

    test('leaves plain ASCII arguments untouched', () {
      final arg = {'path': '/KeyNest/Passwords.kdbx'};
      expect(encodeDropboxApiArg(arg), json.encode(arg));
    });
  });

  group('Google Drive sync without a checkpoint', () {
    late Directory tempDir;
    late GoogleDriveSyncStateStore stateStore;
    final credentials = Credentials(ProtectedValue.fromString('password123'));
    const vaultId = 'vault_first_sync';
    const fileId = 'remote_file_id';

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('keynest_hardening_');
      stateStore = GoogleDriveSyncStateStore(overrideSyncDir: tempDir);
      await stateStore.setKeyNestFolderId('folder_keynest_123');
      await stateStore.setDriveFileId(vaultId, fileId);
      await stateStore.setVaultMigrated(vaultId, true);
    });

    tearDown(() {
      if (tempDir.existsSync()) {
        tempDir.deleteSync(recursive: true);
      }
    });

    http.Response folderResponse() => http.Response(
      json.encode({
        'id': 'folder_keynest_123',
        'name': 'KeyNest',
        'mimeType': 'application/vnd.google-apps.folder',
        'trashed': false,
      }),
      200,
    );

    test('local edits are merged, not replaced by the remote copy', () async {
      final format = KdbxFormat();
      final base = format.create(credentials, 'Passwords');
      _entry(base, 'Common', 'pw');
      final baseBytes = await base.save();

      final local = await format.read(baseBytes, credentials);
      _entry(local, 'OfflineEdit', 'local-only');
      final localBytes = await local.save();

      final remote = await format.read(baseBytes, credentials);
      _entry(remote, 'OtherDevice', 'remote-only');
      final remoteBytes = await remote.save();
      final remoteMd5 = GoogleDriveClient.computeMd5(remoteBytes);

      Uint8List? savedLocal;
      Uint8List? uploaded;
      final client = GoogleDriveClient(
        tokenSource: _TokenSource(),
        httpClient: MockClient((request) async {
          final path = request.url.path;
          if (path == '/drive/v3/files/folder_keynest_123') {
            return folderResponse();
          }
          if (path == '/drive/v3/files/$fileId') {
            if (request.url.queryParameters['alt'] == 'media') {
              return http.Response.bytes(remoteBytes, 200);
            }
            return http.Response(
              json.encode({
                'id': fileId,
                'name': 'Passwords.kdbx',
                'md5Checksum': remoteMd5,
                'version': '7',
                'parents': ['folder_keynest_123'],
              }),
              200,
            );
          }
          if (path.contains('/upload/drive/v3/files/$fileId')) {
            uploaded = request.bodyBytes;
            return http.Response(
              json.encode({
                'id': fileId,
                'name': 'Passwords.kdbx',
                'md5Checksum': GoogleDriveClient.computeMd5(uploaded!),
                'version': '8',
              }),
              200,
            );
          }
          return http.Response('Not found', 404);
        }),
      );

      final result = await GoogleDriveSyncEngine(
        client: client,
        stateStore: stateStore,
      ).syncVault(
        vaultId: vaultId,
        vaultFilename: 'Passwords.kdbx',
        getLocalBytes: () async => localBytes,
        saveLocalBytes: (bytes) async => savedLocal = bytes,
        unlockedLocalFile: local,
        credentials: credentials,
      );

      expect(result.status, GoogleDriveSyncStatus.merged);
      expect(savedLocal, isNotNull);
      final merged = await format.read(savedLocal!, credentials);
      expect(
        _titles(merged),
        containsAll(<String>['Common', 'OfflineEdit', 'OtherDevice']),
      );
      expect(uploaded, isNotNull);
    });

    test(
      'a remote file that cannot be decrypted never touches the local vault',
      () async {
        final format = KdbxFormat();
        final local = format.create(credentials, 'Passwords');
        _entry(local, 'Mine', 'pw');
        final localBytes = await local.save();

        final foreign = format.create(
          Credentials(ProtectedValue.fromString('a different password')),
          'Passwords',
        );
        _entry(foreign, 'Theirs', 'pw');
        final foreignBytes = await foreign.save();

        var saveLocalCalls = 0;
        var uploads = 0;
        final client = GoogleDriveClient(
          tokenSource: _TokenSource(),
          httpClient: MockClient((request) async {
            final path = request.url.path;
            if (path == '/drive/v3/files/folder_keynest_123') {
              return folderResponse();
            }
            if (path == '/drive/v3/files/$fileId') {
              if (request.url.queryParameters['alt'] == 'media') {
                return http.Response.bytes(foreignBytes, 200);
              }
              return http.Response(
                json.encode({
                  'id': fileId,
                  'name': 'Passwords.kdbx',
                  'md5Checksum': GoogleDriveClient.computeMd5(foreignBytes),
                  'version': '3',
                  'parents': ['folder_keynest_123'],
                }),
                200,
              );
            }
            if (path.contains('/upload/')) {
              uploads++;
            }
            return http.Response('Not found', 404);
          }),
        );

        final result = await GoogleDriveSyncEngine(
          client: client,
          stateStore: stateStore,
        ).syncVault(
          vaultId: vaultId,
          vaultFilename: 'Passwords.kdbx',
          getLocalBytes: () async => localBytes,
          saveLocalBytes: (bytes) async => saveLocalCalls++,
          unlockedLocalFile: local,
          credentials: credentials,
        );

        expect(result.status, GoogleDriveSyncStatus.error);
        expect(saveLocalCalls, 0);
        expect(uploads, 0);
      },
    );
  });

  test('Drive Retry-After is clamped', () {
    expect(GoogleDriveClient.maxRetryAfterSeconds, lessThanOrEqualTo(60));
  });
}

class _TokenSource implements GoogleDriveTokenSource {
  @override
  String? get currentAccountEmail => null;

  @override
  String? get currentDisplayName => null;

  @override
  Future<String?> getAccessToken({bool forceRefresh = false}) async => 'token';

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
