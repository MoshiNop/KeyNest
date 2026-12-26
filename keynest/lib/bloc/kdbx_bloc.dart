import 'dart:async';
import 'dart:convert';
import 'dart:core';

import 'package:autofill_service/autofill_service.dart';
import 'package:autofill_shared/credential_matcher.dart';
import 'package:biometric_storage/biometric_storage.dart';
import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_async_utils/flutter_async_utils.dart';
import 'package:kdbx/kdbx.dart';
import 'package:kdbx/src/utils/sequence.dart'; // ignore: implementation_imports
import 'package:keynest/autofill/autofill_identities.dart';
import 'package:keynest/autofill/autofill_mirror.dart';
import 'package:keynest/bloc/analytics.dart';
import 'package:keynest/bloc/app_data.dart';
import 'package:keynest/bloc/kdbx/file_content.dart';
import 'package:keynest/bloc/kdbx/file_source.dart';
import 'package:keynest/bloc/kdbx/file_source_local.dart';
import 'package:keynest/bloc/kdbx/file_source_web_none.dart'
    if (dart.library.js) 'package:keynest/bloc/kdbx/file_source_web.dart'
    if (dart.library.html) 'package:keynest/bloc/kdbx/file_source_web.dart'
    if (dart.library.js_interop) 'package:keynest/bloc/kdbx/file_source_web.dart';
import 'package:keynest/bloc/kdbx/storage_exception.dart';
import 'package:keynest/bloc/kdbx/vault_recovery_store.dart';
import 'package:keynest/bloc/kdbx_argon2_ffi.dart'
    if (dart.library.js) 'package:keynest/bloc/kdbx_argon2_web.dart'
    if (dart.library.html) 'package:keynest/bloc/kdbx_argon2_web.dart'
    if (dart.library.js_interop) 'package:keynest/bloc/kdbx_argon2_web.dart';
import 'package:keynest/cloud_storage/cloud_storage_bloc.dart';
import 'package:keynest/cloud_storage/cloud_storage_provider.dart';
import 'package:keynest/cloud_storage/dropbox/dropbox_merge_engine.dart';
import 'package:keynest/cloud_storage/keynest_cloud_sync_manager.dart';
import 'package:keynest/env/_base.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/main.dart';
import 'package:keynest/services/key_file_store.dart';
import 'package:keynest/services/keynest_dynamic_icon_service.dart';
import 'package:keynest/services/keynest_pending_login_memory.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/services/security_service.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/utils/base32utils.dart';
import 'package:keynest/utils/biometric_lifecycle_tracker.dart';
import 'package:keynest/utils/constants.dart';
import 'package:keynest/utils/entry_totp_helper.dart';
import 'package:keynest/utils/kdbx_format.dart';
import 'package:keynest/utils/kdbx_snapshot.dart';
import 'package:keynest/utils/key_file_handler.dart';
import 'package:keynest/utils/loc.dart';
import 'package:keynest/utils/otpauth.dart';
import 'package:keynest/utils/path_utils.dart';
import 'package:keynest/utils/platform.dart';
import 'package:logging/logging.dart';
import 'package:rxdart/rxdart.dart';
import 'package:string_literal_finder_annotations/string_literal_finder_annotations.dart';

final _logger = Logger('kdbx_bloc');

class FileExistsException extends KdbxException {
  FileExistsException({
    required this.path,
  });

  final String path;

  @NonNls
  @override
  String toString() {
    return 'FileExistsException{path: $path}';
  }
}

class FileAlreadyOpenException extends KdbxException {
  FileAlreadyOpenException({
    required this.newFileSource,
    required this.newFile,
    required this.openFileSource,
    required this.openFile,
  }) : assert(newFile.body.rootGroup.uuid == openFile.body.rootGroup.uuid);

  FileSource newFileSource;
  KdbxFile newFile;
  FileSource openFileSource;
  KdbxFile openFile;

  @NonNls
  @override
  String toString() {
    final map = {
      'newFileSource': newFileSource.toString(),
      'openFileSource': openFileSource.toString(),
      'uuid': newFile.body.rootGroup.uuid,
      'databaseName': newFile.body.meta.databaseName.get(),
    };
    return 'FileAlreadyOpenException{$map}';
  }
}

class QuickUnlockStorage {
  QuickUnlockStorage({
    required this.cloudStorageBloc,
    required this.env,
    required this.analytics,
  });

  final CloudStorageBloc cloudStorageBloc;
  final Env env;
  final Analytics analytics;
  bool? _supported;

  static var debugForceNoBiometricSupport = false;

  /// should only be used if used in non interactive callbacks.
  bool? get supportsBiometricKeystoreAlready => _supported;

  Future<bool> supportsBiometricKeyStore({bool force = false}) async {
    if (KeyNestPlatform.isWeb || debugForceNoBiometricSupport) {
      return false;
    }
    if (!force && _supported != null) {
      return _supported!;
    }
    final canAuthenticate = await BiometricStorage().canAuthenticate();
    _logger.finer('supportBiometricKeyStore: $canAuthenticate');
    return _supported = (canAuthenticate == CanAuthenticateResponse.success);
  }

  static final StorageFileInitOptions _quickUnlockStorageOptions =
      StorageFileInitOptions(
        authenticationRequired: true,
        androidBiometricOnly: true,
        darwinTouchIDAuthenticationAllowableReuseDuration: const Duration(
          seconds: 30,
        ),
      );

  Future<BiometricStorageFile>? _storageFileCached;

  @NonNls
  Future<BiometricStorageFile> _storageFile() =>
      _storageFileCached ??= BiometricStorage().getStorage(
        '${env.storageNamespace ?? ''}QuickUnlock',
        options: _quickUnlockStorageOptions,
      );

  static Map<FileSource, Credentials>? _inMemorySessionCredentials;
  static DateTime? _lastActiveSessionTimestamp;

  static void cacheSessionCredentials(Map<FileSource, Credentials> creds) {
    if (creds.isNotEmpty) {
      _inMemorySessionCredentials = {
        ...?_inMemorySessionCredentials,
        ...creds,
      };
      _lastActiveSessionTimestamp = DateTime.now();
      if (KeyNestPlatform.isAndroid) {
        final tokenMap = <String, String>{};
        for (final entry in _inMemorySessionCredentials!.entries) {
          try {
            final hash = entry.value.getHash();
            tokenMap[entry.key.uuid] = base64.encode(hash);
          } catch (e) {
            _logger.warning(
              'Failed to get hash for credentials of ${entry.key.uuid}: $e',
            );
          }
        }
        if (tokenMap.isNotEmpty) {
          unawaited(AutofillService().cacheSessionTokens(tokenMap));
        }
      }
    }
  }

  static void touchSession() {
    if (_inMemorySessionCredentials != null) {
      _lastActiveSessionTimestamp = DateTime.now();
      if (KeyNestPlatform.isAndroid) {
        unawaited(AutofillService().touchActive());
      }
    }
  }

  static bool get hasSessionCredentials =>
      _inMemorySessionCredentials != null &&
      _inMemorySessionCredentials!.isNotEmpty;

  static bool isSessionValid() {
    if (_inMemorySessionCredentials == null ||
        _inMemorySessionCredentials!.isEmpty) {
      return false;
    }
    final timeout = SecuritySettingsStore.instance.autoLockSeconds;
    if (timeout == 0) {
      return false;
    }
    if (timeout < 0) {
      return true;
    }
    final last = _lastActiveSessionTimestamp;
    if (last == null) {
      return false;
    }
    final elapsed = DateTime.now().difference(last).inSeconds;
    return elapsed < timeout;
  }

  static void clearSession() {
    _inMemorySessionCredentials = null;
    _lastActiveSessionTimestamp = null;
    _knownVaultHashes.clear();
    if (KeyNestPlatform.isAndroid) {
      unawaited(AutofillService().clearSessionTokens());
      unawaited(AutofillService().clearCredentials());
    }
  }

  static Future<bool> restoreSessionFromNative(
    AppDataBloc appDataBloc,
    CloudStorageBloc cloudStorageBloc,
  ) async {
    if (!KeyNestPlatform.isAndroid) {
      return false;
    }
    if (isSessionValid()) {
      return true;
    }
    try {
      final tokens = await AutofillService().getSessionTokens();
      if (tokens == null || tokens.isEmpty) {
        return false;
      }
      final appData =
          appDataBloc.store.cachedValue ?? await appDataBloc.store.load();
      final restored = <FileSource, Credentials>{};
      for (final entry in tokens.entries) {
        final file = appData.recentFileByUuid(entry.key);
        if (file != null) {
          restored[file.toFileSource(cloudStorageBloc)] = HashCredentials(
            base64.decode(entry.value),
          );
        }
      }
      if (restored.isNotEmpty) {
        _inMemorySessionCredentials = restored;
        _lastActiveSessionTimestamp = DateTime.now();
        return true;
      }
    } catch (e, stack) {
      _logger.warning(
        'Failed to restore session from native Android',
        e,
        stack,
      );
    }
    return false;
  }

  static final Map<String, String> _knownVaultHashes = {};

  Future<void> deleteQuickUnlock() async {
    _knownVaultHashes.clear();
    clearSession();
    if (KeyNestPlatform.isAndroid) {
      unawaited(AutofillService().clearCredentials());
    }
    if (KeyNestPlatform.isWeb) {
      return;
    }
    final storageFile = await _storageFile();
    await storageFile.delete();
    _storageFileCached = null;
  }

  Future<void> saveVaultCredential(
    FileSource fileSource,
    Credentials credentials,
  ) async {
    cacheSessionCredentials({fileSource: credentials});
    _knownVaultHashes[fileSource.uuid] = base64.encode(credentials.getHash());
    if (!(await supportsBiometricKeyStore())) {
      _logger.warning(
        'Biometric keystore not supported for saveVaultCredential',
      );
      return;
    }
    final storage = await _storageFile();
    try {
      await storage.write(
        json.encode(_knownVaultHashes),
        promptInfo: PromptInfo(
          androidPromptInfo: AndroidPromptInfo(
            title: appLoc.biometricEnableTitle,
            subtitle: appLoc.biometricEnableSubtitle,
            confirmationRequired: false,
          ),
          iosPromptInfo: IosPromptInfo(
            saveTitle: appLoc.biometricEnableReason,
          ),
        ),
      );
    } catch (e, st) {
      _logger.severe(
        'Failed to write vault credential to biometric storage',
        e,
        st,
      );
      rethrow;
    }
  }

  Future<void> removeVaultCredential(String uuid) async {
    _knownVaultHashes.remove(uuid);
    if (_inMemorySessionCredentials != null) {
      _inMemorySessionCredentials!.removeWhere((k, _) => k.uuid == uuid);
      if (_inMemorySessionCredentials!.isEmpty) {
        clearSession();
      }
    }
    if (!(await supportsBiometricKeyStore())) {
      return;
    }
    try {
      final storage = await _storageFile();
      if (_knownVaultHashes.isEmpty) {
        _logger.fine(
          'No remaining vault credentials, deleting quick unlock storage.',
        );
        await storage.delete();
        _storageFileCached = null;
      } else {
        await storage.write(json.encode(_knownVaultHashes));
      }
    } catch (e, st) {
      _logger.warning('Failed to remove vault credential $uuid: $e', e, st);
    }
  }

  Future<void> updateQuickUnlockFile(
    Map<FileSource, Credentials> fileCredentials,
  ) async {
    if (fileCredentials.isEmpty) {
      clearSession();
    } else {
      cacheSessionCredentials(fileCredentials);
    }
    if (!(await supportsBiometricKeyStore())) {
      _logger.severe(
        'updateQuickUnlockFile must not be called when biometric store is not supported.',
      );
      return;
    }
    for (final entry in fileCredentials.entries) {
      _knownVaultHashes[entry.key.uuid] = base64.encode(entry.value.getHash());
    }
    _logger.fine('Getting storage file.');
    final storage = await _storageFile();
    _logger.fine(
      'got storage, writing credentials.'
      ' ${_knownVaultHashes.length}',
    );
    try {
      if (_knownVaultHashes.isEmpty) {
        _logger.fine('Deleting quick unlock.');
        await storage.delete();
        _storageFileCached = null;
      } else {
        await storage.write(
          json.encode(_knownVaultHashes),
          promptInfo: PromptInfo(
            androidPromptInfo: AndroidPromptInfo(
              title: appLoc.biometricUpdateTitle,
              subtitle: appLoc.biometricUpdateSubtitle,
              confirmationRequired: false,
            ),
            iosPromptInfo: IosPromptInfo(
              saveTitle: appLoc.biometricUpdateReason,
            ),
          ),
        );
      }
    } catch (e, stackTrace) {
      _logger.severe(
        'Error while writing quick unlock credentials.',
        e,
        stackTrace,
      );
      rethrow;
    } finally {
      _logger.finer('all done.');
    }
  }

  Future<Map<FileSource, Credentials>> loadQuickUnlockFile(
    AppDataBloc appDataBloc, {
    bool silentOnly = false,
  }) async {
    if (isSessionValid()) {
      touchSession();
      return Map.from(_inMemorySessionCredentials!);
    }
    if (silentOnly) {
      return {};
    }
    final appData =
        appDataBloc.store.cachedValue ?? await appDataBloc.store.load();
    if (appData.previousFiles.isEmpty) {
      _logger.fine('No previous files in app data. Skipping quick unlock.');
      return {};
    }
    if (!(await supportsBiometricKeyStore())) {
      _logger.fine('Biometric store not supported. no quickunlock.');
      return {};
    }
    // Only attempt native biometric read if there is at least one enrolled vault in previousFiles
    final hasEnrolled = appData.previousFiles.any(
      (f) => f.biometricStoreName != null,
    );
    if (!hasEnrolled) {
      _logger.fine('No previous files have biometric quick unlock enrolled.');
      return {};
    }

    final storage = await _storageFile();
    BiometricLifecycleTracker.instance.mark(
      'post_auth_entry',
      'biometric_prompt_invoked',
    );
    final jsonContent = await storage.read(
      promptInfo: PromptInfo(
        androidPromptInfo: AndroidPromptInfo(
          title: appLoc.biometricUnlockTitle,
          subtitle: appLoc.biometricUnlockSubtitle,
          confirmationRequired: false,
        ),
        iosPromptInfo: IosPromptInfo(
          accessTitle: appLoc.biometricUnlockReason,
        ),
      ),
    );
    BiometricLifecycleTracker.instance.mark(
      'post_auth_entry',
      'auth_success_storage_read',
    );
    if (jsonContent == null) {
      _logger.finer('No quick unlock available.');
      return {};
    }
    final map = json.decode(jsonContent) as Map<String, dynamic>;
    final entries = <MapEntry<FileSource, Credentials>>[];
    for (final entry in map.entries) {
      if (entry.value is String) {
        _knownVaultHashes[entry.key] = entry.value as String;
      }
      final file =
          appData.recentFileByUuid(entry.key) ??
          appData.previousFiles.firstWhereOrNull(
            (f) => f.sourcePath == entry.key,
          );
      if (file != null) {
        entries.add(
          MapEntry(
            file.toFileSource(cloudStorageBloc),
            HashCredentials(base64.decode(entry.value as String)),
          ),
        );
      }
    }
    final result = Map<FileSource, Credentials>.fromEntries(entries);
    if (result.isNotEmpty) {
      cacheSessionCredentials(result);
    }
    return result;
  }
}

/// response to [KdbxBloc.readKdbxFile] will either be an exception OR a file.
class ReadFileResponse {
  ReadFileResponse(this.file, this.exception, this.exceptionType);
  final KdbxFile? file;
  final Object? exception;
  final String? exceptionType;
}

class KdbxOpenedFile {
  KdbxOpenedFile({
    required this.fileSource,
    required this.openedFile,
    required this.kdbxFile,
    required this.kdbxFileContent,
  });

  final FileSource fileSource;
  final OpenedFile openedFile;
  final KdbxFile kdbxFile;

  /// The file content as the source last saw it: what [kdbxFile] was read
  /// from, and after that whatever the most recent save wrote.
  final FileContent kdbxFileContent;
}

class OpenedKdbxFiles {
  OpenedKdbxFiles(Map<FileSource, KdbxOpenedFile> files)
    : _files = Map.unmodifiable(files);
  final Map<FileSource, KdbxOpenedFile> _files;

  int get length => _files.length;
  bool get isEmpty => _files.isEmpty;
  bool get isNotEmpty => _files.isNotEmpty;

  KdbxOpenedFile? operator [](FileSource? fileSource) => _files[fileSource!];
  Iterable<MapEntry<FileSource, KdbxOpenedFile>> get entries => _files.entries;
  Iterable<KdbxOpenedFile> get values => _files.values;

  bool containsKey(FileSource file) => _files.containsKey(file);
}

/// Result information for [KdbxBloc.openFile] method calls.
class OpenFileResult {
  OpenFileResult({
    this.kdbxOpenedFile,
    this.fileContent,
    this.unlockStopwatch,
    this.loadStopwatch,
  });
  final KdbxOpenedFile? kdbxOpenedFile;
  final FileContent? fileContent;
  final Stopwatch? unlockStopwatch;
  final Stopwatch? loadStopwatch;
}

abstract class KdbxBlocDelegate {
  void conflictMerged(FileSource fileSource, KdbxFile file, MergeContext merge);

  /// [fileSource] was locked although its changes could not be written. They
  /// are kept in the app and merged when the vault is opened again.
  void unsavedChangesKept(FileSource fileSource) {}

  /// Changes kept by an earlier [unsavedChangesKept] are in the vault again.
  void unsavedChangesRecovered(FileSource fileSource) {}
}

typedef OpenedFileUpdater = void Function(OpenedFileBuilder b);

class KdbxBloc {
  KdbxBloc({
    required this.env,
    required this.appDataBloc,
    required this.analytics,
    required this.cloudStorageBloc,
  }) : quickUnlockStorage = QuickUnlockStorage(
         cloudStorageBloc: cloudStorageBloc,
         env: env,
         analytics: analytics,
       ) {
    if (KeyNestPlatform.isWeb) {
      KdbxFormat.dartWebWorkaround = true;
    }
    _openedFiles
        .map(
          (value) => Map.fromEntries(
            value.entries.map(
              (entry) => MapEntry(entry.value.kdbxFile, entry.value),
            ),
          ),
        )
        .listen((data) => _openedFilesByKdbxFile = data);
    appDataBloc.store
        .load()
        .then((data) {
          KeyNestDynamicIconService.instance.networkFetchEnabled =
              data.fetchWebsiteIcons ??
              env.featureFetchWebsiteIconEnabledByDefault;
        })
        .catchError((_) {});
  }

  final Env env;
  final AppDataBloc appDataBloc;
  final Analytics analytics;
  final CloudStorageBloc cloudStorageBloc;
  final QuickUnlockStorage quickUnlockStorage;

  /// Keeps the databases opted into autofill readable by the credential
  /// provider extension. Inert on platforms without an app group container.
  late final autofillMirror = AutofillMirror(
    appGroupIdentifier: env.autofillAppGroupIdentifier,
  );
  late final autofillIdentities = AutofillIdentities();

  /// Replaceable so tests can run without the native Argon2 library.
  late KdbxFormat kdbxFormat = KeyNestKdbxFormat(FlutterArgon2());
  KdbxBlocDelegate? delegate;

  final _openedFiles = BehaviorSubject<OpenedKdbxFiles>.seeded(
    OpenedKdbxFiles({}),
  );
  late Map<KdbxFile, KdbxOpenedFile> _openedFilesByKdbxFile;
  final _openedFilesQuickUnlock = <FileSource>{};

  Iterable<MapEntry<FileSource, KdbxFile>> get openedFilesWithSources =>
      _openedFiles.value.entries.map(
        (entry) => MapEntry(entry.key, entry.value.kdbxFile),
      );

  OpenedKdbxFiles get openedFiles => _openedFiles.value;
  List<KdbxFile> get openedFilesKdbx =>
      _openedFiles.value.values.map((value) => value.kdbxFile).toList();
  List<KdbxFile> get autofillEnabledFilesKdbx => _openedFiles.value.values
      .where((value) => value.openedFile.autofillEnabledOrDefault)
      .map((value) => value.kdbxFile)
      .toList();
  ValueStream<OpenedKdbxFiles> get openedFilesChanged => _openedFiles.stream;

  int _activeSaveCount = 0;
  bool get isSaving => _activeSaveCount > 0;
  final List<Completer<void>> _activeSaveWaiters = [];

  /// Waits until all active in-progress save operations have completed.
  Future<void> waitForPendingSaves() async {
    if (_activeSaveCount <= 0) {
      return;
    }
    final completer = Completer<void>();
    _activeSaveWaiters.add(completer);
    await completer.future;
  }

  void _beginSave() => _activeSaveCount++;

  void _endSave() {
    _activeSaveCount--;
    if (_activeSaveCount <= 0) {
      for (final waiter in _activeSaveWaiters) {
        if (!waiter.isCompleted) {
          waiter.complete();
        }
      }
      _activeSaveWaiters.clear();
    }
  }

  /// Vaults whose last save failed: their changes only exist in memory.
  final Set<KdbxFile> _unsavedAfterFailure = Set.identity();

  final VaultRecoveryStore _recoveryStore = VaultRecoveryStore();

  Future<void>? _closingAllFiles;

  /// Whether [closeAllFiles] is still writing or releasing vaults.
  bool get isClosingAllFiles => _closingAllFiles != null;

  /// Waits until a running [closeAllFiles] is done. The lock screen is shown
  /// before that, so everything that opens a vault has to wait here: it would
  /// otherwise read a file that is still being written, or find the vault
  /// that is about to be closed.
  Future<void> waitUntilFilesClosed() async {
    while (_closingAllFiles != null) {
      await _closingAllFiles!.catchError((Object _) {});
    }
  }

  Future<int>? _quickUnlockCheckRunning;

  void dispose() {
    _autofillSyncDebounceTimer?.cancel();
    _autofillMirrorDebounceTimer?.cancel();
    _pendingAutofillMirrorSyncs.clear();
    _openedFiles.close();
  }

  Future<KdbxOpenedFile> updateOpenedFile(
    KdbxOpenedFile file,
    OpenedFileUpdater updater,
  ) async {
    final updatedFile = (file.openedFile.toBuilder()..update(updater)).build();
    final wasAutofillEnabled = file.openedFile.autofillEnabledOrDefault;
    final isAutofillEnabled = updatedFile.autofillEnabledOrDefault;
    if (wasAutofillEnabled && !isAutofillEnabled) {
      // opted out — take the copy and the cached key away again. What is
      // advertised is republished below, once the flag has actually landed.
      _pendingAutofillMirrorSyncs.remove(file.openedFile.uuid);
      if (_pendingAutofillMirrorSyncs.isEmpty) {
        _autofillMirrorDebounceTimer?.cancel();
        _autofillMirrorDebounceTimer = null;
      }
      await autofillMirror.removeFile(file.openedFile.uuid);
    } else if (!wasAutofillEnabled && isAutofillEnabled) {
      // Opted in while the file is already open. The mirror is otherwise only
      // written on open and after save, so without this the extension would
      // find nothing until the user next did one of those — having just been
      // told autofill is on.
      //
      // kdbxFileContent is what the file was read from, which is what the
      // mirror needs: re-serializing would rotate the kdf salt and stand the
      // cached key up against a vault it can no longer open.
      await _mirrorFile(
        updatedFile,
        file.kdbxFile,
        file.kdbxFileContent.content,
      );
    }
    await appDataBloc.update((b, data) {
      b.previousFiles.map((f) {
        if (!f.isSameFileAs(file.openedFile)) {
          return f;
        }
        return updatedFile;
      });
    });
    // The awaits above give the vault time to be saved, locked or closed.
    // Build on its current state, and never put a vault back that was closed
    // in the meantime (it would reappear as open with a disposed KdbxFile).
    final current = _openedFiles.value._files[file.fileSource];
    final newFile = KdbxOpenedFile(
      fileSource: file.fileSource,
      openedFile: updatedFile,
      kdbxFile: current?.kdbxFile ?? file.kdbxFile,
      kdbxFileContent: current?.kdbxFileContent ?? file.kdbxFileContent,
    );
    if (current == null) {
      _logger.fine('Vault was closed while its settings were updated.');
      return newFile;
    }
    _openedFiles.add(
      OpenedKdbxFiles({
        ..._openedFiles.value._files,
        file.fileSource: newFile,
      }),
    );
    if (wasAutofillEnabled != isAutofillEnabled) {
      // Only now, after the stream carries the new flag. What gets advertised
      // is derived from _openedFiles, so publishing from the branches above
      // announced precisely the state the user had just left — switching
      // autofill on published nothing, and switching it off published
      // everything.
      await _publishAutofillIdentities();
      if (KeyNestPlatform.isAndroid) {
        await _syncAndroidAutofillStore(immediate: true);
      }
    }
    _logger.info('new values: ${_openedFiles.value}');
    return newFile;
  }

  Stream<OpenFileResult> openFile(
    FileSource file,
    Credentials credentials, {
    bool addToQuickUnlock = false,
  }) async* {
    if (isClosingAllFiles) {
      await waitUntilFilesClosed();
    }
    Uint8List? previous;
    late KdbxOpenedFile openedFile;
    await for (final fileContent in file.content()) {
      _logger.finer('$file got from ${fileContent.source}');
      final loadStopwatch = Stopwatch()..start();
      if (previous != null) {
        if (ByteUtils.eq(previous, fileContent.content)) {
          _logger.finer('$file: No changes detected. Nothing to do.');
          continue;
        }
        if (_openedFiles.value.containsKey(file)) {
          // Vault is already open and screens hold its KdbxFile/entries.
          // Merge the newer content in place instead of replacing the
          // instance (replacing it orphaned every open screen).
          final base = previous;
          previous = fileContent.content;
          final unlockStopwatch = Stopwatch()..start();
          openedFile = await applySyncedBytesWithBase(
            openedFile,
            fileContent.content,
            syncedContent: fileContent,
            baseBytes: base,
          );
          loadStopwatch.stop();
          yield OpenFileResult(
            kdbxOpenedFile: openedFile,
            fileContent: fileContent,
            unlockStopwatch: unlockStopwatch..stop(),
            loadStopwatch: loadStopwatch,
          );
          continue;
        }
        // The vault was closed/locked while newer content was loading:
        // never silently re-open it.
        _logger.fine('$file was closed while loading; ignoring newer content.');
        continue;
      }
      previous = fileContent.content;
      loadStopwatch.stop();
      final unlockStopwatch = Stopwatch()..start();
      openedFile = await _openFileContent(
        file,
        credentials,
        fileContent,
        addToQuickUnlock,
      );
      addToQuickUnlock = false;
      openedFile = await _mergeKeptChanges(openedFile);

      yield OpenFileResult(
        kdbxOpenedFile: openedFile,
        fileContent: fileContent,
        unlockStopwatch: unlockStopwatch..stop(),
        loadStopwatch: loadStopwatch,
      );
    }
    _logger.finer('$file: Done.');
  }

  Future<KdbxOpenedFile> _openFileContent(
    FileSource file,
    Credentials credentials,
    FileContent fileContent,
    bool addToQuickUnlock,
  ) async {
    Future<void>? saveQuickUnlockFuture;
    if (addToQuickUnlock) {
      _openedFilesQuickUnlock.add(file);
      _logger.fine(
        'Prompting quick unlock enrollment concurrently with vault decryption.',
      );
      saveQuickUnlockFuture = quickUnlockStorage
          .saveVaultCredential(
            file,
            credentials,
          )
          .catchError((Object e, StackTrace st) {
            _openedFilesQuickUnlock.remove(file);
            _logger.warning(
              'Failed to persist quick unlock credentials',
              e,
              st,
            );
          });
    }

    final readArgs = KdbxReadArgs(fileContent.content, credentials);
    final kdbxReadFile = await compute(
      KdbxBloc.staticReadKdbxFile,
      readArgs,
    );
    final kdbxReadFileException = kdbxReadFile.exception;
    if (kdbxReadFileException != null) {
      if (addToQuickUnlock) {
        _openedFilesQuickUnlock.remove(file);
        unawaited(quickUnlockStorage.removeVaultCredential(file.uuid));
      }
      final mapping = <Type, Object Function()>{
        KdbxInvalidKeyException: () => KdbxInvalidKeyException(),
        KdbxCorruptedFileException: () => KdbxCorruptedFileException(''),
        KdbxInvalidFileStructure: () =>
            KdbxInvalidFileStructure(kdbxReadFile.exception?.toString() ?? ''),
      }.map((key, value) => MapEntry(key.toString(), value));
      final exception = mapping[kdbxReadFile.exceptionType!];
      if (exception != null) {
        throw exception();
      }
      throw kdbxReadFileException;
    }
    final kdbxFile = kdbxReadFile.file!;

    // make sure kdbxFile is not already opened with another FileSource.
    final openedUuid = kdbxFile.body.rootGroup.uuid;
    for (final openedFile in _openedFiles.value.values) {
      if (openedFile.kdbxFile.body.rootGroup.uuid == openedUuid &&
          openedFile.fileSource != file) {
        throw FileAlreadyOpenException(
          newFileSource: file,
          newFile: kdbxFile,
          openFileSource: openedFile.fileSource,
          openFile: openedFile.kdbxFile,
        );
      }
    }

    final resolvedVaultName = () {
      final nameFromPath = file.displayName;
      if (nameFromPath.isNotEmpty &&
          nameFromPath != 'Vault' &&
          nameFromPath.toLowerCase() != 'vault') {
        return nameFromPath;
      }
      final metaName = kdbxFile.body.meta.databaseName.get()?.trim();
      if (metaName != null && metaName.isNotEmpty) {
        final cleanMeta = FileSource.cleanDisplayName(metaName);
        if (cleanMeta.isNotEmpty &&
            cleanMeta != 'Vault' &&
            cleanMeta.toLowerCase() != 'vault') {
          return cleanMeta;
        }
      }
      final rootName = kdbxFile.body.rootGroup.name.get()?.trim();
      if (rootName != null && rootName.isNotEmpty) {
        final cleanRoot = FileSource.cleanDisplayName(rootName);
        if (cleanRoot.isNotEmpty &&
            cleanRoot != 'Vault' &&
            cleanRoot.toLowerCase() != 'vault') {
          return cleanRoot;
        }
      }
      return nameFromPath.isNotEmpty ? nameFromPath : 'Vault';
    }();

    var biometricEnrolled = false;
    if (saveQuickUnlockFuture != null) {
      try {
        await saveQuickUnlockFuture;
        biometricEnrolled = _openedFilesQuickUnlock.contains(file);
      } catch (e, st) {
        _openedFilesQuickUnlock.remove(file);
        _logger.warning('Biometric enrollment cancelled or failed', e, st);
      }
    }

    final openedFile = await appDataBloc.openedFile(
      file,
      name: resolvedVaultName,
      defaultColor: _defaultNextColor(),
      biometricStoreName: (addToQuickUnlock && biometricEnrolled)
          ? file.uuid
          : null,
    );
    final kdbxOpenedFile = KdbxOpenedFile(
      fileSource: file,
      openedFile: openedFile,
      kdbxFile: kdbxFile,
      kdbxFileContent: fileContent,
    );
    _openedFiles.add(
      OpenedKdbxFiles({
        ..._openedFiles.value._files,
        file: kdbxOpenedFile,
      }),
    );
    analytics.events.trackOpenFile(type: file.typeDebug);
    analytics.events.trackOpenFile2(
      generator: kdbxFile.body.meta.generator.get() ?? 'NULL',
      version: '${kdbxFile.header.version}',
    );

    QuickUnlockStorage.cacheSessionCredentials({
      for (final opened in _openedFiles.value.values)
        opened.fileSource: opened.kdbxFile.credentials,
    });

    unawaited(_syncAutofillMirror(kdbxOpenedFile, fileContent.content));
    return kdbxOpenedFile;
  }

  /// Registers a newly created [KdbxFile] directly into memory and app state
  /// without re-reading from disk or re-running expensive KDF derivation / decryption.
  Future<KdbxOpenedFile> registerCreatedKdbxFile({
    required FileSource fileSource,
    required KdbxFile kdbxFile,
    required Uint8List bytes,
    bool addToQuickUnlock = false,
    Future<void>? saveQuickUnlockFuture,
  }) async {
    if (isClosingAllFiles) {
      await waitUntilFilesClosed();
    }
    final fileContent = FileContent(bytes);
    fileSource.setCachedContent(fileContent);

    if (addToQuickUnlock && saveQuickUnlockFuture == null) {
      _openedFilesQuickUnlock.add(fileSource);
      _logger.fine(
        'Prompting quick unlock enrollment for newly created vault.',
      );
      saveQuickUnlockFuture = quickUnlockStorage
          .saveVaultCredential(
            fileSource,
            kdbxFile.credentials,
          )
          .catchError((Object e, StackTrace st) {
            _openedFilesQuickUnlock.remove(fileSource);
            _logger.warning(
              'Failed to persist quick unlock credentials',
              e,
              st,
            );
          });
    }

    // make sure kdbxFile is not already opened with another FileSource.
    final openedUuid = kdbxFile.body.rootGroup.uuid;
    for (final openedFile in _openedFiles.value.values) {
      if (openedFile.kdbxFile.body.rootGroup.uuid == openedUuid &&
          openedFile.fileSource != fileSource) {
        throw FileAlreadyOpenException(
          newFileSource: fileSource,
          newFile: kdbxFile,
          openFileSource: openedFile.fileSource,
          openFile: openedFile.kdbxFile,
        );
      }
    }

    final resolvedVaultName = () {
      final nameFromPath = fileSource.displayName;
      if (nameFromPath.isNotEmpty &&
          nameFromPath != 'Vault' &&
          nameFromPath.toLowerCase() != 'vault') {
        return nameFromPath;
      }
      final metaName = kdbxFile.body.meta.databaseName.get()?.trim();
      if (metaName != null && metaName.isNotEmpty) {
        final cleanMeta = FileSource.cleanDisplayName(metaName);
        if (cleanMeta.isNotEmpty &&
            cleanMeta != 'Vault' &&
            cleanMeta.toLowerCase() != 'vault') {
          return cleanMeta;
        }
      }
      final rootName = kdbxFile.body.rootGroup.name.get()?.trim();
      if (rootName != null && rootName.isNotEmpty) {
        final cleanRoot = FileSource.cleanDisplayName(rootName);
        if (cleanRoot.isNotEmpty &&
            cleanRoot != 'Vault' &&
            cleanRoot.toLowerCase() != 'vault') {
          return cleanRoot;
        }
      }
      return nameFromPath.isNotEmpty ? nameFromPath : 'Vault';
    }();

    var biometricEnrolled = false;
    if (saveQuickUnlockFuture != null) {
      try {
        await saveQuickUnlockFuture;
        biometricEnrolled = _openedFilesQuickUnlock.contains(fileSource);
      } catch (e, st) {
        _openedFilesQuickUnlock.remove(fileSource);
        _logger.warning(
          'Biometric enrollment cancelled or failed during creation',
          e,
          st,
        );
      }
    }

    final openedFile = await appDataBloc.openedFile(
      fileSource,
      name: resolvedVaultName,
      defaultColor: _defaultNextColor(),
      biometricStoreName: (addToQuickUnlock && biometricEnrolled)
          ? fileSource.uuid
          : null,
    );
    final kdbxOpenedFile = KdbxOpenedFile(
      fileSource: fileSource,
      openedFile: openedFile,
      kdbxFile: kdbxFile,
      kdbxFileContent: fileContent,
    );
    _openedFiles.add(
      OpenedKdbxFiles({
        ..._openedFiles.value._files,
        fileSource: kdbxOpenedFile,
      }),
    );
    analytics.events.trackOpenFile(type: fileSource.typeDebug);
    analytics.events.trackOpenFile2(
      generator: kdbxFile.body.meta.generator.get() ?? 'NULL',
      version: '${kdbxFile.header.version}',
    );

    QuickUnlockStorage.cacheSessionCredentials({
      for (final opened in _openedFiles.value.values)
        opened.fileSource: opened.kdbxFile.credentials,
    });

    KeyNestVaultScope.instance.setSelectedVault(this, kdbxFile);
    KeyNestVaultScope.instance.notifyScopeChanged();

    unawaited(_syncAutofillMirror(kdbxOpenedFile, bytes));
    return kdbxOpenedFile;
  }

  /// Refreshes (or removes) this database's copy in the app group container.
  ///
  /// [bytes] must be the content that was actually read from or written to the
  /// file source. Re-serializing here would rotate the kdf salt again and
  /// strand the key we are about to cache.
  ///
  /// Never rethrows: autofill is a convenience, and failing to mirror must not
  /// fail the open or the save that triggered it.
  /// Writes the copy and the cached key, without asking whether it should.
  Future<void> _mirrorFile(
    OpenedFile openedFile,
    KdbxFile kdbxFile,
    Uint8List bytes,
  ) async {
    try {
      await autofillMirror.syncFile(
        fileUuid: openedFile.uuid,
        name: openedFile.name,
        file: kdbxFile,
        bytes: bytes,
      );
    } catch (e, stackTrace) {
      _logger.warning('Unable to update the autofill mirror.', e, stackTrace);
    }
  }

  Future<void> _syncAutofillMirror(
    KdbxOpenedFile file,
    Uint8List bytes,
  ) async {
    if (KeyNestPlatform.isWeb || !file.openedFile.autofillEnabledOrDefault) {
      return;
    }
    await _mirrorFile(file.openedFile, file.kdbxFile, bytes);
    await _publishAutofillIdentities();
    await _syncAndroidAutofillStore(immediate: true);
  }

  /// Advertises every entry of every enabled vault to iOS.
  ///
  /// Republished as a whole set rather than incrementally, because this is the
  /// only place that knows which vaults are currently enabled — and an entry
  /// that was deleted, or a vault that was switched off, has to stop being
  /// offered. Cheap: names and usernames only, no decryption beyond what is
  /// already in memory.
  /// Only what the mirror actually holds is advertised. Being enabled and open
  /// is not enough — mirroring can fail, quietly and by design, and a
  /// suggestion for a vault the extension has no copy of goes nowhere when the
  /// user taps it. The manifest is the extension's own view, so intersecting
  /// with it is what keeps the two stores from disagreeing.
  Future<void> _publishAutofillIdentities() async {
    if (!KeyNestPlatform.isIOS) {
      return;
    }
    final mirrored = (await autofillMirror.readManifest()).entries
        .map((e) => e.fileUuid)
        .toSet();
    final enabled = <String, KdbxFile>{
      for (final file in _openedFiles.value.values)
        if (file.openedFile.autofillEnabledOrDefault &&
            mirrored.contains(file.openedFile.uuid))
          file.openedFile.uuid: file.kdbxFile,
    };
    await autofillIdentities.publish(enabled);
  }

  /// Synchronizes unlocked credentials with Android native AutofillCredentialStore
  /// to enable immediate 1-tap autofill suggestions without visible auth sheets.
  Future<void> syncAndroidAutofillStore({bool immediate = false}) =>
      _syncAndroidAutofillStore(immediate: immediate);

  Timer? _autofillSyncDebounceTimer;
  Timer? _autofillMirrorDebounceTimer;
  final Map<String, ({KdbxOpenedFile file, Uint8List bytes})>
  _pendingAutofillMirrorSyncs = {};

  /// Whether there is a pending debounced autofill mirror sync.
  bool get hasPendingAutofillMirrorSync =>
      _autofillMirrorDebounceTimer != null ||
      _pendingAutofillMirrorSyncs.isNotEmpty;

  /// Flushes any pending debounced autofill mirror sync immediately.
  Future<void> flushPendingAutofillMirror() =>
      _flushPendingAutofillMirrorSyncs();

  Future<void> _flushPendingAutofillMirrorSyncs() async {
    _autofillMirrorDebounceTimer?.cancel();
    _autofillMirrorDebounceTimer = null;
    if (_pendingAutofillMirrorSyncs.isEmpty) {
      return;
    }
    final pending = Map<String, ({KdbxOpenedFile file, Uint8List bytes})>.from(
      _pendingAutofillMirrorSyncs,
    );
    _pendingAutofillMirrorSyncs.clear();

    for (final entry in pending.values) {
      final currentOpen = _openedFilesByKdbxFile[entry.file.kdbxFile];
      if (currentOpen != null &&
          currentOpen.openedFile.autofillEnabledOrDefault) {
        await _syncAutofillMirror(currentOpen, entry.bytes);
      }
    }
  }

  Future<void> _syncAndroidAutofillStore({bool immediate = false}) async {
    if (!KeyNestPlatform.isAndroid) {
      return;
    }
    _autofillSyncDebounceTimer?.cancel();
    if (immediate) {
      await _executeAndroidAutofillSync();
    } else {
      _autofillSyncDebounceTimer = Timer(const Duration(milliseconds: 300), () {
        _executeAndroidAutofillSync();
      });
    }
  }

  Future<void> _executeAndroidAutofillSync() async {
    final openFiles = autofillEnabledFilesKdbx;
    if (openFiles.isEmpty) {
      await AutofillService().clearCredentials();
      return;
    }

    final missingDomainsToFetch = <String>{};
    final syncEntries = <AutofillSyncEntry>[];
    var entryCount = 0;
    for (final file in openFiles) {
      for (final entry in file.body.rootGroup.getAllEntries()) {
        if (++entryCount % 50 == 0) {
          // Yield to Flutter event loop so large vaults don't block UI isolate or frame rendering
          await Future<void>.delayed(Duration.zero);
        }
        if (entry.isInRecycleBin()) {
          continue;
        }
        final username =
            entry.getString(KdbxKeyCommon.USER_NAME)?.getText() ?? '';
        final email =
            entry.getString(KdbxKey('Email'))?.getText()?.trim() ?? '';
        final password =
            entry.getString(KdbxKeyCommon.PASSWORD)?.getText() ?? '';
        final urls = entry.autofillUrls.map((u) => u.toString()).toList();
        final rawUrl = entry.getString(KdbxKeyCommon.URL)?.getText();
        if (rawUrl != null && rawUrl.isNotEmpty && !urls.contains(rawUrl)) {
          urls.add(rawUrl);
        }

        final packageNames = <String>[];
        final registrableDomains = <String>{};
        for (final u in urls) {
          final trimmedUrl = u.trim();
          if (trimmedUrl.startsWith('androidapp://')) {
            final pkg = trimmedUrl
                .replaceFirst('androidapp://', '')
                .trim()
                .toLowerCase();
            if (pkg.isNotEmpty && !CredentialMatcher.isBrowserPackage(pkg)) {
              packageNames.add(pkg);
            }
          } else {
            final domain = CredentialMatcher.instance.registrableDomain(
              trimmedUrl,
            );
            if (domain != null && domain.isNotEmpty) {
              registrableDomains.add(domain.toLowerCase());
            }
          }
        }

        final otpAuth = EntryTotpHelper.getOtpAuth(entry);
        final liveOtp = EntryTotpHelper.getLiveTotpCode(entry);
        final otpSecret = otpAuth != null ? base32Encode(otpAuth.secret) : null;
        final otpAlgorithm = otpAuth != null
            ? OtpAuth.algorithms[otpAuth.algorithm]
            : null;
        final otpPeriod = otpAuth?.period;
        final otpDigits = otpAuth?.digits;
        final hasTotp = otpAuth != null;

        Uint8List? iconBytes = entry.customIcon?.data;
        if (iconBytes == null || iconBytes.isEmpty) {
          final candidateDomains = <String>[...urls];
          final raw = entry.getString(KdbxKeyCommon.URL)?.getText()?.trim();
          if (raw != null &&
              raw.isNotEmpty &&
              !candidateDomains.contains(raw)) {
            candidateDomains.add(raw);
          }
          final title = entry.getString(KdbxKeyCommon.TITLE)?.getText()?.trim();
          if (title != null &&
              title.isNotEmpty &&
              !candidateDomains.contains(title)) {
            candidateDomains.add(title);
          }
          final label = entry.label?.trim();
          if (label != null &&
              label.isNotEmpty &&
              !candidateDomains.contains(label)) {
            candidateDomains.add(label);
          }

          // 1. Fast in-memory / local disk cache check (non-blocking)
          for (final u in candidateDomains) {
            iconBytes = KeyNestDynamicIconService.instance.getCachedIconSync(u);
            if (iconBytes != null && iconBytes.isNotEmpty) {
              break;
            }
          }

          // 3. If uncached, queue domain for background non-blocking fetch only if website icon fetching is enabled
          final appData = appDataBloc.store.cachedValue;
          final isIconFetchEnabled =
              appData?.fetchWebsiteIcons ??
              env.featureFetchWebsiteIconEnabledByDefault;
          if (isIconFetchEnabled &&
              KeyNestDynamicIconService.instance.networkFetchEnabled &&
              (iconBytes == null || iconBytes.isEmpty) &&
              candidateDomains.isNotEmpty) {
            for (final u in candidateDomains) {
              final domain = KeyNestDynamicIconService.extractDomain(u);
              if (domain != null && domain.isNotEmpty) {
                missingDomainsToFetch.add(domain);
                break;
              }
            }
          }
        }

        syncEntries.add(
          AutofillSyncEntry(
            id: entry.uuid.uuid,
            label: entry.label ?? 'KeyNest',
            username: username,
            email: email.isNotEmpty ? email : null,
            password: password,
            urls: urls,
            packageNames: packageNames,
            registrableDomains: registrableDomains.toList(),
            otp: liveOtp,
            otpSecret: otpSecret,
            otpAlgorithm: otpAlgorithm,
            otpPeriod: otpPeriod,
            otpDigits: otpDigits,
            hasTotp: hasTotp,
            icon: iconBytes,
            requireReprompt: false,
            lastUsed:
                entry.times.lastAccessTime.get()?.millisecondsSinceEpoch ?? 0,
          ),
        );
      }
    }

    final autoLockSec = SecuritySettingsStore.instance.autoLockSeconds;
    try {
      await AutofillService().syncCredentials(
        syncEntries,
        autoLockSeconds: autoLockSec,
      );
      _logger.fine(
        'Synchronized ${syncEntries.length} entries to Android AutofillService (autoLockSec=$autoLockSec)',
      );
    } catch (e, stack) {
      _logger.warning(
        'Failed to sync credentials to Android AutofillService',
        e,
        stack,
      );
    }

    // Schedule background icon fetch for missing domains without blocking unlock
    if (missingDomainsToFetch.isNotEmpty &&
        KeyNestDynamicIconService.instance.networkFetchEnabled) {
      unawaited(() async {
        var anyNewIcon = false;
        for (final domain in missingDomainsToFetch) {
          if (!KeyNestDynamicIconService.instance.networkFetchEnabled) {
            break;
          }
          try {
            final fetched = await KeyNestDynamicIconService.instance
                .getOrFetchIcon(
                  domain,
                  timeout: const Duration(seconds: 3),
                );
            if (fetched != null && fetched.isNotEmpty) {
              anyNewIcon = true;
            }
          } catch (_) {}
        }
        if (anyNewIcon) {
          unawaited(_syncAndroidAutofillStore());
        }
      }());
    }
  }

  /// Records what the save put on disk, and refreshes the autofill mirror.
  ///
  /// Every save rotates the kdf salt, so the mirrored copy and its cached key
  /// both have to be replaced or the extension is left holding a stale key.
  ///
  /// [savedContent] then replaces [KdbxOpenedFile.kdbxFileContent], which
  /// otherwise keeps the bytes the file was *opened* with for as long as it
  /// stays open. Two things go wrong when it does. [reload] compares fresh
  /// origin content against it, so after any save it decides the file changed
  /// and merges against itself. And the autofill opt-in path mirrors it
  /// verbatim — handing the extension pre-save bytes whose kdf salt the key
  /// cached alongside them no longer matches, so the copy cannot be opened.
  Future<void> _syncAutofillMirrorAfterSave(
    KdbxFile file,
    Uint8List? writtenBytes,
    FileContent? savedContent, {
    bool immediate = false,
  }) async {
    var openedFile = _openedFilesByKdbxFile[file];
    if (openedFile == null) {
      return;
    }
    if (savedContent != null) {
      openedFile = KdbxOpenedFile(
        fileSource: openedFile.fileSource,
        openedFile: openedFile.openedFile,
        kdbxFile: openedFile.kdbxFile,
        kdbxFileContent: savedContent,
      );
      _openedFiles.add(
        OpenedKdbxFiles({
          ..._openedFiles.value._files,
          openedFile.fileSource: openedFile,
        }),
      );
    }
    if (writtenBytes == null) {
      return;
    }
    if (immediate) {
      _autofillMirrorDebounceTimer?.cancel();
      _autofillMirrorDebounceTimer = null;
      _pendingAutofillMirrorSyncs.remove(openedFile.openedFile.uuid);
      await _syncAutofillMirror(openedFile, writtenBytes);
    } else {
      _pendingAutofillMirrorSyncs[openedFile.openedFile.uuid] = (
        file: openedFile,
        bytes: writtenBytes,
      );
      _autofillMirrorDebounceTimer?.cancel();
      _autofillMirrorDebounceTimer = Timer(
        const Duration(milliseconds: 500),
        () {
          unawaited(_flushPendingAutofillMirrorSyncs());
        },
      );
    }
  }

  Color? _defaultNextColor() {
    for (final color in KeyNestTheme.defaultColorOrder) {
      if (!openedFiles.values.any(
        (file) => file.openedFile.colorCode == color.toARGB32(),
      )) {
        return color;
      }
    }
    return null;
  }

  /// writes all opened files into secure storage.
  Future<void> _updateQuickUnlockStore({FileSource? ifRequiredFor}) async {
    if (ifRequiredFor != null) {
      if (!_openedFilesQuickUnlock.any((s) => s.uuid == ifRequiredFor.uuid)) {
        return;
      }
    }
    final openedFiles = _openedFiles.value;
    final entries = <FileSource, Credentials>{};
    for (final fileSource in _openedFilesQuickUnlock) {
      final openedFile =
          openedFiles[fileSource] ??
          openedFiles.values.firstWhereOrNull(
            (f) => f.fileSource.uuid == fileSource.uuid,
          );
      if (openedFile == null) {
        _logger.warning(
          'File was closed, but was still listed in quick unlock files: ${fileSource.uuid}',
        );
        continue;
      }
      entries[openedFile.fileSource] = openedFile.kdbxFile.credentials;
    }
    await quickUnlockStorage.updateQuickUnlockFile(entries);
  }

  bool _isOpen(FileSource file) => _openedFiles.value.containsKey(file);

  Future<void> continueLoadInBackground(
    StreamIterator<OpenFileResult> openIt, {
    @NonNls required String debugName,
    required FileSource fileSource,
  }) async {
    try {
      while (await openIt.moveNext()) {
        final r = openIt.current;
        _logger.fine('load:$debugName new data from ${r.fileContent!.source}');
      }
    } catch (e, stackTrace) {
      _logger.severe(
        'load:$debugName error while loading subsequent '
        'data from $fileSource.',
        e,
        stackTrace,
      );
      rethrow;
    }
    _logger.fine('load:$debugName finished.');
  }

  bool hasQuickUnlockOpen() => _openedFilesQuickUnlock.isNotEmpty;

  Future<void> deleteQuickUnlock() => quickUnlockStorage.deleteQuickUnlock();

  bool canSilentQuickUnlock() => QuickUnlockStorage.isSessionValid();

  Future<bool> trySilentRestoreAndUnlock([AppLocalizations? loc]) async {
    final appData =
        appDataBloc.store.cachedValue ?? await appDataBloc.store.load();
    if (appData.previousFiles.isEmpty) {
      return false;
    }
    final restored = await QuickUnlockStorage.restoreSessionFromNative(
      appDataBloc,
      cloudStorageBloc,
    );
    if (!restored && !canSilentQuickUnlock()) {
      return false;
    }
    try {
      final opened = await reopenQuickUnlock(
        loc,
        null,
        true,
      );
      if (opened > 0 || openedFilesKdbx.isNotEmpty) {
        unawaited(syncAndroidAutofillStore(immediate: true));
        return true;
      }
      return false;
    } catch (e) {
      _logger.warning('Failed silent restore and unlock: $e');
      return false;
    }
  }

  Future<int> reopenQuickUnlock(
    AppLocalizations? loc, [
    TaskProgress? progress,
    bool silentOnly = false,
  ]) => _quickUnlockCheckRunning ??= (() async {
    if (isClosingAllFiles) {
      await waitUntilFilesClosed();
    }
    try {
      final appData =
          appDataBloc.store.cachedValue ?? await appDataBloc.store.load();
      if (appData.previousFiles.isEmpty) {
        _logger.fine(
          'No previous files in app data. Skipping quick unlock check.',
        );
        return 0;
      }
      _logger.finer('Checking quick unlock.');
      final unlockFiles = await quickUnlockStorage.loadQuickUnlockFile(
        appDataBloc,
        silentOnly: silentOnly,
      );
      final filesToOpen = unlockFiles.entries
          .where((entry) => !_isOpen(entry.key))
          .toList();
      var filesOpened = 0;
      if (filesToOpen.isNotEmpty) {
        if (loc != null) {
          progress?.progressLabel = loc.openFileProgress(
            filesToOpen.first.key.displayName,
            1,
            unlockFiles.length,
          );
        }
        BiometricLifecycleTracker.instance.mark(
          'post_auth_entry',
          'kdbx_decryption_start',
        );
        await Future.wait(
          filesToOpen.map((file) async {
            try {
              final open = StreamIterator(
                openFile(file.key, file.value, addToQuickUnlock: false),
              );
              await open.moveNext();
              filesOpened++;
              _openedFilesQuickUnlock.add(file.key);
              unawaited(
                continueLoadInBackground(
                  open,
                  debugName:
                      '${file.key.displayName} … ($filesOpened / ${unlockFiles.length})',
                  fileSource: file.key,
                ),
              );
            } catch (e, stackTrace) {
              _logger.severe(
                'Panic, error while trying to open file from '
                'quick unlock. ignoring file for now. ${file.key}',
                e,
                stackTrace,
              );
            }
          }),
        );
        BiometricLifecycleTracker.instance.mark(
          'post_auth_entry',
          'kdbx_decryption_complete',
        );
      }
      analytics.events.trackQuickUnlock(value: filesOpened);
      _openedFilesQuickUnlock.clear();
      _openedFilesQuickUnlock.addAll(unlockFiles.keys);
      return filesOpened;
    } catch (e, stackTrace) {
      if (e is AuthException && e.code == AuthExceptionCode.userCanceled) {
        _logger.info('User canceled quick unlock.');
        return 0;
      }
      _logger.severe('Error during quick unlock.', e, stackTrace);
      return 0;
    }
  })().whenComplete(() => _quickUnlockCheckRunning = null);

  Future<void> close(KdbxFile file) async {
    _logger.fine('Close file.');
    if (isSaving) {
      try {
        await waitForPendingSaves();
      } catch (_) {}
    }
    await _keepUnsavedChanges(file);
    analytics.events.trackCloseFile();
    final openedFile = fileForKdbxFile(file);
    final fileSource = openedFile.fileSource;
    _pendingAutofillMirrorSyncs.remove(openedFile.openedFile.uuid);
    if (_pendingAutofillMirrorSyncs.isEmpty) {
      _autofillMirrorDebounceTimer?.cancel();
      _autofillMirrorDebounceTimer = null;
    }
    _openedFiles.add(
      OpenedKdbxFiles(Map.from(_openedFiles.value._files)..remove(fileSource)),
    );
    _unsavedAfterFailure.remove(file);
    file.dispose();
    // Closing a database stops it being offered. The mirror outlives the app,
    // so nothing else would ever take it away, and a database the user closed
    // going on answering autofill requests is not what closing looks like.
    await autofillMirror.removeFile(openedFile.openedFile.uuid);
    await _publishAutofillIdentities();
    await _syncAndroidAutofillStore(immediate: true);
    if (_openedFilesQuickUnlock.remove(fileSource)) {
      _logger.fine('file was in quick unlock.');
    } else {
      _logger.fine('file was not in quick unlock.');
    }
    if (_openedFiles.value.isEmpty) {
      QuickUnlockStorage.clearSession();
    } else {
      QuickUnlockStorage.cacheSessionCredentials({
        for (final opened in _openedFiles.value.values)
          opened.fileSource: opened.kdbxFile.credentials,
      });
    }
  }

  /// Replaces an active vault's backing [FileSource] safely without closing the in-memory KDBX file.
  Future<void> replaceFileSource(
    FileSource oldSource,
    FileSource newSource,
  ) async {
    final currentOpened = _openedFiles.value;
    final opened = currentOpened[oldSource];
    if (opened == null) {
      return;
    }

    final updatedOpenedFile = KdbxOpenedFile(
      fileSource: newSource,
      kdbxFile: opened.kdbxFile,
      openedFile: opened.openedFile,
      kdbxFileContent: newSource.lastContent ?? opened.kdbxFileContent,
    );

    final newFiles = Map<FileSource, KdbxOpenedFile>.from(currentOpened._files);
    newFiles.remove(oldSource);
    newFiles[newSource] = updatedOpenedFile;

    _openedFiles.add(OpenedKdbxFiles(newFiles));
    _openedFilesByKdbxFile[opened.kdbxFile] = updatedOpenedFile;

    if (_openedFilesQuickUnlock.remove(oldSource)) {
      _openedFilesQuickUnlock.add(newSource);
    }

    // Persist new path and identifier to AppDataBloc
    await appDataBloc.update((b, data) {
      final newOpened = OpenedFile.fromFileSource(
        newSource,
        newSource.databaseName,
        (builder) {
          builder.colorCode = opened.openedFile.colorCode;
          builder.biometricStoreName = opened.openedFile.biometricStoreName;
          builder.autofillEnabled = opened.openedFile.autofillEnabled;
        },
      );
      b.previousFiles.removeWhere((f) => f.uuid == oldSource.uuid);
      b.previousFiles.add(newOpened);
    });

    try {
      KeyNestVaultScope.instance.notifyScopeChanged();
    } catch (_) {}
  }

  /// Writes what is still pending, then closes every vault. Runs are queued,
  /// so locking twice at once is safe. See [waitUntilFilesClosed].
  Future<void> closeAllFiles({required bool clearQuickUnlock}) {
    final previous = _closingAllFiles;
    late final Future<void> closing;
    closing = () async {
      try {
        if (previous != null) {
          await previous.catchError((Object _) {});
        }
        await _closeAllFiles(clearQuickUnlock: clearQuickUnlock);
      } finally {
        if (identical(_closingAllFiles, closing)) {
          _closingAllFiles = null;
        }
      }
    }();
    return _closingAllFiles = closing;
  }

  Future<void> _closeAllFiles({required bool clearQuickUnlock}) async {
    _logger.finer('Closing all files, clearing quick unlock.');
    // Disposing a vault in the middle of a save makes the save throw after
    // its bytes were written, skipping the autofill mirror and cloud-sync
    // bookkeeping. Not every caller waits, so wait here.
    if (isSaving) {
      try {
        await waitForPendingSaves();
      } catch (_) {}
    }
    for (final file in _unsavedAfterFailure.toList()) {
      await _keepUnsavedChanges(file);
    }
    final filesToClose = _openedFiles.value.values.toList();
    _unsavedAfterFailure.clear();
    _openedFiles.add(OpenedKdbxFiles({}));
    if (!clearQuickUnlock && _pendingAutofillMirrorSyncs.isNotEmpty) {
      await flushPendingAutofillMirror();
    } else {
      _autofillMirrorDebounceTimer?.cancel();
      _autofillMirrorDebounceTimer = null;
      _pendingAutofillMirrorSyncs.clear();
    }
    for (final file in filesToClose) {
      file.kdbxFile.dispose();
    }
    QuickUnlockStorage.clearSession();
    KeyNestClipboard.clearNow();
    if (clearQuickUnlock) {
      // clear all quick unlock data.
      _openedFilesQuickUnlock.clear();
      await quickUnlockStorage.updateQuickUnlockFile({});
      // The autofill mirror keeps exactly the same company as quick unlock:
      // both are a cached way in that outlives the app, so "close everything
      // and forget how to get back in" has to mean both or it means neither.
      // Locking, which keeps quick unlock, keeps the mirror for the same
      // reason — autofill working while the app is locked is the point of it.
      await autofillMirror.clear();
      await autofillIdentities.publish({});
      analytics.events.trackCloseAllFiles(count: filesToClose.length);
    } else {
      analytics.events.trackLockAllFiles(count: filesToClose.length);
    }
    KeyNestPendingLoginMemory.instance.clear();
    await AutofillService().clearCredentials();
    await AutofillService().clearPendingSaveRequest();
  }

  static Future<ReadFileResponse> staticReadKdbxFile(
    KdbxReadArgs readArgs,
  ) async {
    initIsolate();
    KdbxFormat kdbxFormat;
    try {
      kdbxFormat = KeyNestKdbxFormat(FlutterArgon2());
    } catch (e) {
      _logger.warning(
        'Argon2 FFI unavailable, falling back to standard KdbxFormat',
        e,
      );
      kdbxFormat = KeyNestKdbxFormat();
    }
    return readKdbxFile(kdbxFormat, readArgs);
  }

  static Future<ReadFileResponse> readKdbxFile(
    KdbxFormat kdbxFormat,
    KdbxReadArgs readArgs,
  ) async {
    try {
      _logger.finer('reading kdbx file ...');
      final fileContent = readArgs.content;
      final kdbxFile = await kdbxFormat.read(fileContent, readArgs.credentials);
      _logger.finer('done reading');
      return ReadFileResponse(kdbxFile, null, null);
    } catch (e, stackTrace) {
      _logger.warning('Error while reading kdbx file.', e, stackTrace);
      return ReadFileResponse(null, e.toString(), e.runtimeType.toString());
    }
  }

  /// Creates a new file in the application document directory by the given name.
  /// Throws a [FileExistsException] if a file of the same name already exists.
  Future<FileSource> createFile({
    required String password,
    required String databaseName,
    Uint8List? keyFileBytes,
    bool openAfterCreate = false,
    CloudStorageSaveTarget? target,
    FileSource? customFileSource,
    bool addToQuickUnlock = false,
  }) async {
    BiometricLifecycleTracker.instance.start('vault_creation');
    BiometricLifecycleTracker.instance.mark('vault_creation', 'user_action');
    analytics.events.trackCreateFile();
    assert(!(databaseName.endsWith(AppConstants.kdbxExtension)));

    BiometricLifecycleTracker.instance.mark(
      'vault_creation',
      'prerequisite_prep_start',
    );
    final Credentials credentials;
    if (keyFileBytes != null && keyFileBytes.isNotEmpty) {
      final keyResult = KeyNestKeyFile.parse(keyFileBytes);
      credentials = KeyFileComposite(
        password: password.isNotEmpty
            ? PasswordCredentials(ProtectedValue.fromString(password))
            : null,
        keyFile: KeyFileCredentials.fromBytes(keyResult.keyBytes),
      );
    } else {
      credentials = Credentials(ProtectedValue.fromString(password));
    }

    FileSource? preResolvedFileSource;
    if (customFileSource != null) {
      preResolvedFileSource = customFileSource;
    } else if (target == null) {
      preResolvedFileSource = await _localFileSourceForDbName(databaseName);
    }
    BiometricLifecycleTracker.instance.mark(
      'vault_creation',
      'prerequisite_prep_complete',
    );

    Future<void>? quickUnlockFuture;
    if (addToQuickUnlock && preResolvedFileSource != null) {
      BiometricLifecycleTracker.instance.mark(
        'vault_creation',
        'biometric_api_invoked',
      );
      _openedFilesQuickUnlock.add(preResolvedFileSource);
      quickUnlockFuture = quickUnlockStorage
          .saveVaultCredential(preResolvedFileSource, credentials)
          .catchError((Object e, StackTrace st) {
            _openedFilesQuickUnlock.remove(preResolvedFileSource);
            _logger.warning(
              'Failed to persist quick unlock credentials',
              e,
              st,
            );
          });
    }

    final kdbxFile = kdbxFormat.create(
      credentials,
      databaseName,
      generator: Env.KeyNest,
    );
    final bytes = await _saveFileToBytes<Uint8List>(
      kdbxFile,
      (bytes) async => bytes,
    );

    final FileSource fileSource;
    if (preResolvedFileSource != null) {
      await preResolvedFileSource.contentWrite(
        bytes,
        metadata: <String, dynamic>{},
      );
      fileSource = preResolvedFileSource;
    } else {
      assert(target != null);
      final entity = await target!.provider.createEntity(
        CloudStorageSelectorSaveResult(
          target.parent,
          _fileNameForDbName(databaseName),
        ),
        bytes,
      );
      fileSource = entity;
      if (addToQuickUnlock && quickUnlockFuture == null) {
        BiometricLifecycleTracker.instance.mark(
          'vault_creation',
          'biometric_api_invoked',
        );
        _openedFilesQuickUnlock.add(fileSource);
        quickUnlockFuture = quickUnlockStorage
            .saveVaultCredential(fileSource, credentials)
            .catchError((Object e, StackTrace st) {
              _openedFilesQuickUnlock.remove(fileSource);
              _logger.warning(
                'Failed to persist quick unlock credentials',
                e,
                st,
              );
            });
      }
    }

    if (openAfterCreate) {
      final opened = await registerCreatedKdbxFile(
        fileSource: fileSource,
        kdbxFile: kdbxFile,
        bytes: bytes,
        addToQuickUnlock: addToQuickUnlock,
        saveQuickUnlockFuture: quickUnlockFuture,
      );
      BiometricLifecycleTracker.instance.mark(
        'vault_creation',
        'vault_init_complete',
      );
      final kdbx = opened.kdbxFile;
      try {
        unawaited(
          KeyNestCloudSyncManager.instance.markVaultDirty(fileSource.uuid),
        );
        KeyNestCloudSyncManager.instance.schedulePostSaveSync(
          kdbxFile: kdbx,
          kdbxBloc: this,
        );
      } catch (_) {}
    }
    return fileSource;
  }

  /// Public accessor to serialize a [KdbxFile] to raw bytes.
  Future<T> saveFileToBytes<T>(
    KdbxFile file,
    FileSaveCallback<T> saveBytes,
  ) => _saveFileToBytes<T>(file, saveBytes);

  String _fileNameForDbName(String databaseName) =>
      [databaseName, AppConstants.kdbxExtension].join();

  Future<FileSource> _localFileSourceForDbName(String databaseName) async {
    if (KeyNestPlatform.isWeb) {
      _logger.finer('in web mode - using FileSourceWeb.');
      return FileSourceWeb(
        databaseName: databaseName,
        uuid: AppDataBloc.createUuid(),
      );
    }
    final fileName = _fileNameForDbName(databaseName);
    final appDir = await PathUtils().getAppDocDirectory(ensureCreated: true);
    final localSource = FileSourceLocal(
      appDir.childFile(fileName),
      databaseName: databaseName,
      uuid: AppDataBloc.createUuid(),
    );
    if (localSource.file.existsSync()) {
      throw FileExistsException(path: localSource.file.path);
    }
    return localSource;
  }

  /// Creates a new password entry in [file] (default: the primary kdbx file),
  /// and adds it to [group] (default: main root group).
  KdbxEntry createEntry({
    KdbxFile? file,
    KdbxGroup? group,
  }) {
    file ??= group?.file;
    if (file == null) {
      if (openedFilesKdbx.isEmpty) {
        return throw StateError('No kdbxfiles are open. Specify a file.');
      }
      file = openedFilesKdbx.first;
    }
    final rootGroup = group ?? file.body.rootGroup;
    final entry = KdbxEntry.create(file, rootGroup);
    rootGroup.addEntry(entry);
    return entry;
  }

  @NonNls
  static const _customDataSaveCount = 'com.moshinop.keynest.save';

  /// Wrapper around [file.save()], which adds a bit of meta data
  /// before storing it.
  Future<T> _saveFileToBytes<T>(
    KdbxFile file,
    FileSaveCallback<T> saveBytes,
  ) async {
    _beginSave();
    try {
      final generator = file.body.meta.generator.get();
      if (generator == null || generator.isEmpty) {
        file.body.meta.generator.set(nonNls('KeyNest (save)'));
      }
      final String saveCounter =
          file.body.meta.customData[_customDataSaveCount] ?? nonNls('0');
      final newCounter = (int.tryParse(saveCounter) ?? 0) + 1;
      file.body.meta.customData[_customDataSaveCount] = newCounter.toString();
      analytics.events.trackSaveCount(generator: generator, value: newCounter);
      return await file.saveTo(saveBytes);
    } finally {
      _endSave();
    }
  }

  Future<FileContent> saveFile(
    KdbxFile file, {
    FileSource? toFileSource,
    Credentials? updateCredentials,
  }) async {
    if (toFileSource != null) {
      // An export or "save as": says nothing about the vault's own storage.
      return _saveFile(
        file,
        toFileSource: toFileSource,
        updateCredentials: updateCredentials,
      );
    }
    try {
      final content = await _saveFile(
        file,
        updateCredentials: updateCredentials,
      );
      if (_unsavedAfterFailure.remove(file)) {
        await _forgetKeptChanges(file);
      }
      return content;
    } catch (_) {
      if (_openedFilesByKdbxFile.containsKey(file)) {
        _unsavedAfterFailure.add(file);
      }
      rethrow;
    }
  }

  Future<void> _forgetKeptChanges(KdbxFile file) async {
    final opened = _openedFilesByKdbxFile[file];
    if (opened == null || KeyNestPlatform.isWeb) {
      return;
    }
    try {
      await _recoveryStore.delete(opened.fileSource.uuid);
    } catch (e, stackTrace) {
      _logger.warning('Could not remove a recovery copy.', e, stackTrace);
    }
  }

  /// Called before [file] is closed. If its last save failed it is tried once
  /// more, and if that fails too an encrypted copy is kept in the app.
  Future<void> _keepUnsavedChanges(KdbxFile file) async {
    if (!_unsavedAfterFailure.contains(file)) {
      return;
    }
    final opened = _openedFilesByKdbxFile[file];
    if (opened == null) {
      return;
    }
    try {
      await saveFile(file);
      return;
    } catch (e, stackTrace) {
      _logger.warning(
        'Saving again before closing failed. Keeping a copy.',
        e,
        stackTrace,
      );
    }
    if (KeyNestPlatform.isWeb) {
      return;
    }
    try {
      await file.saveTo(
        (bytes) => _recoveryStore.write(
          opened.fileSource.uuid,
          content: bytes,
          base: _lastSavedBytes[file] ?? opened.kdbxFileContent.content,
        ),
      );
      delegate?.unsavedChangesKept(opened.fileSource);
    } catch (e, stackTrace) {
      _logger.severe('Could not keep unsaved changes.', e, stackTrace);
    }
  }

  /// Merges what [_keepUnsavedChanges] kept into the vault that was just
  /// opened, and writes it. The copy stays until a save has succeeded.
  Future<KdbxOpenedFile> _mergeKeptChanges(KdbxOpenedFile opened) async {
    if (KeyNestPlatform.isWeb) {
      return opened;
    }
    final file = opened.kdbxFile;
    KdbxFile? kept;
    KdbxFile? base;
    try {
      final recovery = await _recoveryStore.read(opened.fileSource.uuid);
      if (recovery == null) {
        return opened;
      }
      kept = (await compute(
        KdbxBloc.staticReadKdbxFile,
        KdbxReadArgs(recovery.content, file.credentials),
      )).file;
      if (kept == null) {
        _logger.warning(
          'The kept changes do not open with the credentials of the vault.',
        );
        return opened;
      }
      final baseBytes = recovery.base;
      if (baseBytes != null) {
        base = (await compute(
          KdbxBloc.staticReadKdbxFile,
          KdbxReadArgs(baseBytes, file.credentials),
        )).file;
      }
      DropboxVaultMergeEngine.merge(
        localFile: file,
        remoteFile: kept,
        baseFile: base,
      );
      _entryUuidLookup = null;
      _unsavedAfterFailure.add(file);
      await saveFile(file);
      delegate?.unsavedChangesRecovered(opened.fileSource);
    } catch (e, stackTrace) {
      // The vault itself is open. The copy is still there for the next time.
      _logger.warning('Could not bring back kept changes.', e, stackTrace);
    } finally {
      kept?.dispose();
      base?.dispose();
    }
    return _openedFiles.value[opened.fileSource] ?? opened;
  }

  /// Runs [change] on a copy of the open vault [file], writes the copy, and
  /// only then takes the result over into [file].
  ///
  /// For changes that touch many entries, such as a merge: if [change] or the
  /// write fails, neither the open vault nor its storage were touched. Groups
  /// and entries that [change] needs must be looked up in the copy.
  Future<T> changeOnCopy<T>(
    KdbxFile file,
    Future<T> Function(KdbxFile copy) change,
  ) async {
    // Brings memory and storage together first: this also merges changes
    // another program made, and fails early when nothing can be written.
    final base = (await saveFile(file)).content;
    final fileSource = fileForKdbxFile(
      file,
      allowSingleFileFallback: false,
    ).fileSource;
    final read = await compute(
      KdbxBloc.staticReadKdbxFile,
      KdbxReadArgs(base, file.credentials),
    );
    final copy = read.file;
    if (copy == null) {
      throw StateError('Could not copy the vault: ${read.exception}');
    }
    try {
      final result = await change(copy);
      late final Uint8List changed;
      final content = await _saveFileToBytes(copy, (bytes) async {
        changed = bytes;
        await _throwIfChangedOnDisk(file, fileSource);
        return await fileSource.contentWrite(bytes, metadata: null);
      });
      await applySyncedBytesWithBase(
        fileForKdbxFile(file, allowSingleFileFallback: false),
        changed,
        syncedContent: content,
        baseBytes: base,
      );
      _scheduleCloudSync(file, fileSource);
      return result;
    } finally {
      copy.dispose();
    }
  }

  void _scheduleCloudSync(KdbxFile file, FileSource fileSource) {
    try {
      unawaited(
        KeyNestCloudSyncManager.instance.markVaultDirty(
          fileSource.uuid,
          kdbxBloc: this,
        ),
      );
      KeyNestCloudSyncManager.instance.schedulePostSaveSync(
        kdbxFile: file,
        kdbxBloc: this,
      );
    } catch (_) {}
  }

  Future<FileContent> _saveFile(
    KdbxFile file, {
    FileSource? toFileSource,
    Credentials? updateCredentials,
  }) async {
    final oldCredentials = file.credentials;
    if (updateCredentials != null) {
      file.credentials = updateCredentials;
    }

    final fileSource =
        toFileSource ??
        fileForKdbxFile(file, allowSingleFileFallback: false).fileSource;

    Future<void> updateQuickUnlock() async {
      if (updateCredentials == null) {
        return;
      }
      try {
        await _updateQuickUnlockStore(ifRequiredFor: fileSource);
      } on AuthException catch (e) {
        if (e.code == AuthExceptionCode.userCanceled) {
          // ignore;
          return;
        }
        rethrow;
      }
    }

    // Counted from here until the bytes are written, so that a merge after a
    // conflict does not look like "nothing is being saved" in between.
    _beginSave();
    var counted = true;
    void written() {
      if (counted) {
        counted = false;
        _endSave();
      }
    }

    try {
      Uint8List? initialAttemptBytes;
      try {
        Uint8List? writtenBytes;
        final ret = await _saveFileToBytes(file, (bytes) async {
          initialAttemptBytes = bytes;
          writtenBytes = bytes;
          await _throwIfChangedOnDisk(file, fileSource);
          return await fileSource.contentWrite(bytes, metadata: null);
        });
        _lastSavedBytes[file] = ret.content;
        written();
        analytics.events.trackSave(
          type: fileSource.typeDebug,
          value: ret.content.length,
        );
        analytics.trackTiming(
          'saveFileSize',
          ret.content.length,
          category: 'fileSize',
          label: 'save',
        );
        await updateQuickUnlock();
        if (updateCredentials != null && KeyNestPlatform.isAndroid) {
          await AutofillService().clearCredentials();
          await _syncAndroidAutofillStore(immediate: true);
        }
        await _syncAutofillMirrorAfterSave(file, writtenBytes, ret);
        try {
          KeyNestVaultScope.instance.notifyScopeChanged();
        } catch (_) {}
        _scheduleCloudSync(file, fileSource);
        return ret;
      } on StorageConflictException catch (e, stackTrace) {
        _logger.fine(
          'Got conflict while writing file. Trying to merge.',
          e,
          stackTrace,
        );
        final content = await fileSource
            .content(updateCache: false, forceReload: true)
            .last;
        final remoteFile = await kdbxFormat.read(
          content.content,
          oldCredentials,
        );
        KdbxFile? baseFile;
        final openedForBase = _openedFilesByKdbxFile[file];
        if (openedForBase != null &&
            openedForBase.kdbxFileContent.content.isNotEmpty) {
          try {
            baseFile = await kdbxFormat.read(
              openedForBase.kdbxFileContent.content,
              oldCredentials,
            );
          } catch (_) {}
        }

        // Run merge on an isolated working copy first so [file] is not left
        // half-mutated if contentWrite fails again.
        final snapshotBytes =
            initialAttemptBytes ?? await takeKdbxSnapshot(file);
        final workingLocal = await kdbxFormat.read(
          snapshotBytes,
          file.credentials,
        );
        final mergeResult = DropboxVaultMergeEngine.merge(
          localFile: workingLocal,
          remoteFile: remoteFile,
          baseFile: baseFile,
        );
        final mergeContext = MergeContext(
          objectIndex: {},
          deletedObjects: {
            // ignore: invalid_use_of_visible_for_testing_member
            for (final d in workingLocal.body.deletedObjects) d.uuid: d,
          },
        );
        for (
          int i = 0;
          i < mergeResult.addedCount + mergeResult.updatedCount;
          i++
        ) {
          mergeContext.trackChange(null, debug: 'merged');
        }
        try {
          _logger.fine('mergeResult: $mergeResult');
          Uint8List? writtenBytes;
          final ret = await _saveFileToBytes(workingLocal, (bytes) async {
            writtenBytes = bytes;
            return await fileSource.contentWrite(
              bytes,
              metadata: content.metadata,
            );
          });
          // Only commit merged changes to the live in-memory [file] after write succeeds
          DropboxVaultMergeEngine.merge(
            localFile: file,
            remoteFile: remoteFile,
            baseFile: baseFile,
          );
          _lastSavedBytes[file] = ret.content;
          written();
          await _syncAutofillMirrorAfterSave(file, writtenBytes, ret);
          delegate?.conflictMerged(fileSource, file, mergeContext);
          analytics.events.trackSaveConflict(
            type: fileSource.typeDebug,
            value:
                mergeResult.addedCount +
                mergeResult.updatedCount +
                mergeResult.deletedCount,
            success: true,
          );
          analytics.events.trackSave(
            type: fileSource.typeDebug,
            value: ret.content.length,
          );
          analytics.trackTiming(
            'saveFileSize',
            ret.content.length,
            category: 'fileSize',
            label: 'save',
          );
          await updateQuickUnlock();
          _scheduleCloudSync(file, fileSource);
          return ret;
        } catch (e) {
          analytics.events.trackSaveConflict(
            type: fileSource.typeDebug,
            value: mergeResult.totalChanges(),
            success: false,
          );
          rethrow;
        }
      }
    } catch (e) {
      if (updateCredentials != null) {
        file.credentials = oldCredentials;
      }
      rethrow;
    } finally {
      written();
    }
  }

  /// Detects that a directly accessed local vault file was changed by
  /// something else (a sync client such as Syncthing or OneDrive, or another
  /// KeePass application) since KeyNest last read or wrote it.
  ///
  /// Throws [StorageConflictException], which [saveFile] answers by reloading
  /// the file, merging and writing the merged result, instead of silently
  /// overwriting the foreign changes.
  Future<void> _throwIfChangedOnDisk(
    KdbxFile file,
    FileSource fileSource,
  ) async {
    if (fileSource is! FileSourceLocal ||
        fileSource.filePickerIdentifier != null) {
      // Picker-backed documents and remote sources have their own handling.
      return;
    }
    final lastSaved = _lastSavedBytes[file];
    final KdbxOpenedFile opened;
    try {
      opened = fileForKdbxFile(file, allowSingleFileFallback: false);
    } on StateError {
      return;
    }
    if (opened.fileSource != fileSource) {
      // "Save as" / export to another location: whatever is there is not a
      // previous version of this vault, so there is nothing to merge.
      return;
    }
    final lastRead = opened.kdbxFileContent.content;
    if (lastSaved == null && lastRead.isEmpty) {
      // Nothing to compare against (e.g. a vault that was just created).
      return;
    }
    final Uint8List onDisk;
    try {
      onDisk =
          (await fileSource.content(updateCache: false, forceReload: true).last)
              .content;
    } catch (e) {
      // Missing or unreadable file: there is nothing to merge with, and the
      // write below reports any real problem.
      _logger.fine('Could not read vault before saving: $e');
      return;
    }
    final matchesKnownState =
        (lastSaved != null && ByteUtils.eq(onDisk, lastSaved)) ||
        ByteUtils.eq(onDisk, lastRead);
    if (!matchesKnownState) {
      throw StorageConflictException(
        appLoc.vaultChangedOutside,
      );
    }
  }

  /// Resolves the opened file for [file].
  ///
  /// [allowSingleFileFallback] must be false wherever the result decides
  /// *where bytes are written*: resolving an unknown vault to "the only open
  /// one" would write one vault's contents over another vault's file.
  KdbxOpenedFile fileForKdbxFile(
    KdbxFile file, {
    bool allowSingleFileFallback = true,
  }) {
    final cached = _openedFilesByKdbxFile[file];
    if (cached != null) {
      return cached;
    }
    for (final of in _openedFiles.value.values) {
      if (identical(of.kdbxFile, file) || of.kdbxFile == file) {
        _openedFilesByKdbxFile[file] = of;
        return of;
      }
    }
    // Fallback 1: match by rootGroup UUID in case caller holds an earlier instance
    for (final of in _openedFiles.value.values) {
      if (of.kdbxFile.body.rootGroup.uuid == file.body.rootGroup.uuid) {
        _openedFilesByKdbxFile[file] = of;
        return of;
      }
    }
    // Fallback 2: if only a single vault is currently open, resolve to it
    if (allowSingleFileFallback && _openedFiles.value.values.length == 1) {
      final only = _openedFiles.value.values.single;
      return only;
    }
    throw StateError('Missing file source for kdbxFile.');
  }

  KdbxOpenedFile? fileForFileSource(FileSource fileSource) =>
      _openedFiles.value[fileSource];

  Future<KdbxOpenedFile> saveAs(
    KdbxOpenedFile oldFile,
    FileSource output,
  ) async {
    final content = await saveFile(oldFile.kdbxFile, toFileSource: output);
    return await _savedAs(oldFile, output, content);
  }

  Future<KdbxOpenedFile> _savedAs(
    KdbxOpenedFile oldFile,
    FileSource output,
    FileContent fileContent,
  ) async {
    final oldSource = oldFile.fileSource;
    final resolvedName = () {
      final nameFromOutput = output.displayName;
      if (nameFromOutput.isNotEmpty &&
          nameFromOutput != 'Vault' &&
          nameFromOutput.toLowerCase() != 'vault') {
        return nameFromOutput;
      }
      return oldFile.openedFile.name;
    }();
    final newOpenedFile = await appDataBloc.openedFile(
      output,
      name: resolvedName,
      oldFile: oldFile.openedFile,
    );
    final newFile = KdbxOpenedFile(
      fileSource: output,
      openedFile: newOpenedFile,
      kdbxFile: oldFile.kdbxFile,
      kdbxFileContent: fileContent,
    );
    _openedFiles.add(
      OpenedKdbxFiles({
        ...Map.fromEntries(
          _openedFiles.value._files.entries.where(
            (entry) => entry.key != oldSource,
          ),
        ),
        newFile.fileSource: newFile,
      }),
    );
    final oldRef = await KeyNestKeyFileStore.instance.getReference(
      oldSource.uuid,
    );
    if (oldRef != null) {
      await KeyNestKeyFileStore.instance.saveReference(
        vaultUuid: output.uuid,
        displayName: oldRef.displayName,
        filePath: oldRef.filePath,
        filePickerIdentifier: oldRef.filePickerIdentifier,
        macOsBookmark: oldRef.macOsBookmark,
        formatName: oldRef.formatName,
      );
    }
    // TODO also do not update quick unlock if this file is not in quick unlock.
    if (_openedFilesQuickUnlock.isNotEmpty) {
      try {
        await _updateQuickUnlockStore();
      } on AuthException catch (e, stackTrace) {
        if (e.code == AuthExceptionCode.userCanceled) {
          _logger.warning(
            'User cancelled saving quick unlock. ignoring for now.',
            e,
            stackTrace,
          );
        } else {
          rethrow;
        }
      }
    }
    return newFile;
  }

  Future<KdbxOpenedFile> saveAsNewFile(
    KdbxOpenedFile oldFile,
    CloudStorageSelectorSaveResult createFileInfo,
    CloudStorageProvider cs,
  ) async {
    return await _saveFileToBytes(oldFile.kdbxFile, (bytes) async {
      final entity = await cs.createEntity(createFileInfo, bytes);
      final lastContent = entity.lastContent!;
      assert(bytes == lastContent.content);
      return await _savedAs(oldFile, entity, lastContent);
    });
  }

  Future<FileSource> saveLocally(FileSource? source) async {
    final file = _openedFiles.value[source];
    if (file == null) {
      throw StateError('file for $source is not open.');
    }
    final databaseName = file.fileSource.displayName;
    final localSource = await _localFileSourceForDbName(databaseName);
    return (await saveAs(file, localSource)).fileSource;
  }

  Map<String, KdbxEntry>? _entryUuidLookup;

  KdbxEntry? findEntryByUuid(String uuid) {
    final entryUuidLookup = _entryUuidLookup ??= Map.fromEntries(
      openedFilesKdbx.expand(
        (file) => file.body.rootGroup.getAllEntries().map(
          (e) => MapEntry(e.uuid.uuid, e),
        ),
      ),
    );

    return entryUuidLookup[uuid];
  }

  void clearEntryByUuidLookup() => _entryUuidLookup = null;

  /// Atomically applies already-synced vault [syncedBytes] to an open vault
  /// without running an unanchored 2-way merge that could resurrect deletions.
  Future<KdbxOpenedFile> applySyncedBytes(
    KdbxOpenedFile openedFile,
    Uint8List syncedBytes, {
    FileContent? syncedContent,
  }) => applySyncedBytesWithBase(
    openedFile,
    syncedBytes,
    syncedContent: syncedContent,
  );

  /// Bytes most recently written by [saveFile] for a given live [KdbxFile].
  final Expando<Uint8List> _lastSavedBytes = Expando<Uint8List>(
    'kdbxLastSavedBytes',
  );

  /// Applies [syncedBytes] to the open vault **in place**.
  ///
  /// The live [KdbxFile] instance is never replaced nor disposed: every open
  /// screen holds references to it and its entries, and disposing it closed
  /// its dirty-object stream, which surfaced as
  /// "Bad state: Cannot add new events after calling close" and
  /// "Missing file source for kdbxFile" on the next edit/delete/restore.
  ///
  /// [baseBytes] are the local bytes the sync engine started from. Changes in
  /// [syncedBytes] relative to [baseBytes] are merged into the live file while
  /// local edits made after [baseBytes] are preserved (so a deletion done
  /// while a sync was in flight is not resurrected).
  Future<KdbxOpenedFile> applySyncedBytesWithBase(
    KdbxOpenedFile openedFile,
    Uint8List syncedBytes, {
    FileContent? syncedContent,
    Uint8List? baseBytes,
  }) async {
    final currentOpened =
        _openedFilesByKdbxFile[openedFile.kdbxFile] ??
        _openedFiles.value[openedFile.fileSource] ??
        openedFile;
    final liveKdbxFile = currentOpened.kdbxFile;
    final lastSaved = _lastSavedBytes[liveKdbxFile];
    final effectiveBase =
        baseBytes ?? lastSaved ?? currentOpened.kdbxFileContent.content;

    var needsResave = false;
    if (!ByteUtils.eq(syncedBytes, effectiveBase)) {
      final credentials = liveKdbxFile.credentials;
      final syncedRead = await compute(
        KdbxBloc.staticReadKdbxFile,
        KdbxReadArgs(syncedBytes, credentials),
      );
      final syncedKdbxFile = syncedRead.file;
      if (syncedKdbxFile == null) {
        throw StateError(
          'Failed to decrypt synced vault bytes: ${syncedRead.exception}',
        );
      }
      KdbxFile? baseFile;
      if (effectiveBase.isNotEmpty) {
        try {
          baseFile = (await compute(
            KdbxBloc.staticReadKdbxFile,
            KdbxReadArgs(effectiveBase, credentials),
          )).file;
        } catch (_) {}
      }
      final preDirty = liveKdbxFile.dirtyObjects.toSet();
      DropboxVaultMergeEngine.merge(
        localFile: liveKdbxFile,
        remoteFile: syncedKdbxFile,
        baseFile: baseFile,
      );
      // Objects only touched by applying already-persisted synced content
      // are not local edits; don't leave them flagged as unsaved.
      final savedAt = TimeSequence.now();
      final mergeDirty = liveKdbxFile.dirtyObjects
          .where((o) => !preDirty.contains(o))
          .toList();
      for (final o in mergeDirty) {
        if (o.clean(savedAt)) {
          liveKdbxFile.dirtyObjects.remove(o);
        }
      }
      syncedKdbxFile.dispose();
      baseFile?.dispose();
      // A local save happened after the sync engine read its local bytes:
      // the persisted copy now lacks that edit, so write the live union back.
      final latestSaved = _lastSavedBytes[liveKdbxFile];
      needsResave =
          latestSaved != null && !ByteUtils.eq(latestSaved, effectiveBase);
    }
    final savedNow = _lastSavedBytes[liveKdbxFile];
    if (!needsResave &&
        (savedNow == null || ByteUtils.eq(savedNow, effectiveBase))) {
      // The persisted copy now equals [syncedBytes].
      _lastSavedBytes[liveKdbxFile] = syncedBytes;
    }

    final effectiveContent =
        syncedContent ??
        FileContent(
          syncedBytes,
          currentOpened.kdbxFileContent.metadata,
          FileContentSource.memoryCache,
        );
    currentOpened.fileSource.setCachedContent(effectiveContent);

    final updatedOpened = KdbxOpenedFile(
      fileSource: currentOpened.fileSource,
      openedFile: currentOpened.openedFile,
      kdbxFile: liveKdbxFile,
      kdbxFileContent: effectiveContent,
    );
    _entryUuidLookup = null;
    if (_openedFiles.value.containsKey(currentOpened.fileSource)) {
      _openedFilesByKdbxFile[liveKdbxFile] = updatedOpened;
      _openedFiles.add(
        OpenedKdbxFiles({
          ..._openedFiles.value._files,
          currentOpened.fileSource: updatedOpened,
        }),
      );
    }
    unawaited(_syncAutofillMirror(updatedOpened, syncedBytes));
    try {
      KeyNestVaultScope.instance.notifyScopeChanged();
    } catch (_) {}
    if (needsResave &&
        _openedFiles.value.containsKey(currentOpened.fileSource)) {
      unawaited(
        saveFile(liveKdbxFile).then<void>(
          (_) {},
          onError: (Object e, StackTrace st) =>
              _logger.warning('Re-save after sync failed', e, st),
        ),
      );
    }
    return updatedOpened;
  }

  Stream<ReloadStatus> reload(KdbxOpenedFile file) async* {
    final currentOpened = _openedFilesByKdbxFile[file.kdbxFile] ?? file;
    final targetKdbx = currentOpened.kdbxFile;
    // Only remember whether there were unsaved changes. Never call
    // KdbxFile.save() here: it marks every object clean without writing
    // anything, which desynchronises the dirty tracking for good.
    final wasDirty = targetKdbx.isDirty;
    {
      yield ReloadStatus.downloading;
      final reloadedContent = await currentOpened.fileSource
          .content(forceReload: true)
          .last;
      if (ByteUtils.eq(
        reloadedContent.content,
        currentOpened.kdbxFileContent.content,
      )) {
        yield ReloadStatus.didNotChange;
        return;
      }

      // try loading the new file.
      yield ReloadStatus.decrypting;
      final readArgs = KdbxReadArgs(
        reloadedContent.content,
        targetKdbx.credentials,
      );
      final kdbxReadFile = await compute(
        KdbxBloc.staticReadKdbxFile,
        readArgs,
      );
      if (kdbxReadFile.file == null) {
        throw StateError(
          'Failed to decrypt reloaded vault: ${kdbxReadFile.exception}',
        );
      }

      KdbxFile? baseFile;
      if (currentOpened.kdbxFileContent.content.isNotEmpty) {
        try {
          final baseRead = await compute(
            KdbxBloc.staticReadKdbxFile,
            KdbxReadArgs(
              currentOpened.kdbxFileContent.content,
              targetKdbx.credentials,
            ),
          );
          baseFile = baseRead.file;
        } catch (_) {}
      }

      _logger.info('starting merge.');
      DropboxVaultMergeEngine.merge(
        localFile: targetKdbx,
        remoteFile: kdbxReadFile.file!,
        baseFile: baseFile,
      );
      _entryUuidLookup = null;

      if (!wasDirty &&
          _openedFiles.value.containsKey(currentOpened.fileSource)) {
        final updatedOpened = KdbxOpenedFile(
          fileSource: currentOpened.fileSource,
          openedFile: currentOpened.openedFile,
          kdbxFile: targetKdbx,
          kdbxFileContent: reloadedContent,
        );
        _openedFiles.add(
          OpenedKdbxFiles({
            ..._openedFiles.value._files,
            currentOpened.fileSource: updatedOpened,
          }),
        );
      }
      try {
        KeyNestVaultScope.instance.notifyScopeChanged();
      } catch (_) {}

      _logger.info('DONE MERGE');

      yield ReloadStatus.merged;
    }
  }

  /// Brings an open vault and its storage together: writes unsaved changes,
  /// reads what is stored and merges it. Returns whether the storage had
  /// anything new. Throws when it cannot be reached.
  Future<bool> syncWithStorage(KdbxOpenedFile file) async {
    var opened = fileForKdbxFile(file.kdbxFile);
    if (opened.kdbxFile.isDirty) {
      await saveFile(opened.kdbxFile);
      opened = fileForKdbxFile(opened.kdbxFile);
    }
    final status = await reload(opened).last;
    if (status == ReloadStatus.merged) {
      await saveFile(opened.kdbxFile);
      return true;
    }
    return false;
  }

  /// Replaces the contents of an open vault with [backup].
  ///
  /// Reading the backup as a regular update would merge it into the newer
  /// contents and change next to nothing. Entries and groups obtained before
  /// belong to the replaced contents: close everything showing them.
  Future<void> restoreBackup(KdbxOpenedFile file, Uint8List backup) async {
    await waitForPendingSaves();
    final opened = fileForKdbxFile(
      file.kdbxFile,
      allowSingleFileFallback: false,
    );
    final read = await compute(
      KdbxBloc.staticReadKdbxFile,
      KdbxReadArgs(backup, opened.kdbxFile.credentials),
    );
    final restored = read.file;
    if (restored == null) {
      throw StateError(
        appLoc.backupWrongPassword,
      );
    }
    if (restored.body.rootGroup.uuid != opened.kdbxFile.body.rootGroup.uuid) {
      throw StateError(appLoc.backupOtherVault);
    }
    final content = await opened.fileSource.contentWrite(
      backup,
      metadata: null,
    );
    final updated = KdbxOpenedFile(
      fileSource: opened.fileSource,
      openedFile: opened.openedFile,
      kdbxFile: restored,
      kdbxFileContent: content,
    );
    _lastSavedBytes[restored] = content.content;
    _entryUuidLookup = null;
    _openedFiles.add(
      OpenedKdbxFiles({
        ..._openedFiles.value._files,
        opened.fileSource: updated,
      }),
    );
    unawaited(_syncAutofillMirror(updated, backup));
    try {
      KeyNestVaultScope.instance.notifyScopeChanged();
    } catch (_) {}
  }

  Future<AttachmentProvider> attachmentProviderForFileSource(
    KdbxFile file,
  ) async {
    return AttachmentProviderLocal();
  }

  static bool hasVaultWithBiometricsEnrolled(AppData? appData) {
    if (appData == null || appData.previousFiles.isEmpty) {
      return false;
    }
    return appData.previousFiles.any((f) => f.biometricStoreName != null);
  }

  static Future<bool> hasAvailableVault(
    AppData? appData,
    CloudStorageBloc cloudStorageBloc,
  ) async {
    if (appData == null || appData.previousFiles.isEmpty) {
      return false;
    }
    for (final f in appData.previousFiles) {
      if (await f.checkExists(cloudStorageBloc)) {
        return true;
      }
    }
    return false;
  }
}

abstract class AttachmentProvider {
  Future<Uint8List> readAttachmentBytes(KdbxFile file, KdbxBinary binary);
  Future<void> attachFile({
    required KdbxEntry entry,
    required String fileName,
    required Uint8List bytes,
  });
}

class AttachmentProviderLocal extends AttachmentProvider {
  @override
  Future<Uint8List> readAttachmentBytes(
    KdbxFile file,
    KdbxBinary binary,
  ) async {
    return binary.value;
  }

  @override
  Future<void> attachFile({
    required KdbxEntry entry,
    required String fileName,
    required Uint8List bytes,
  }) async {
    entry.createBinary(
      isProtected: false,
      name: fileName,
      bytes: bytes,
    );
  }
}

enum ReloadStatus {
  error,
  downloading,
  decrypting,
  didNotChange,
  merged,
}

class KdbxReadArgs {
  KdbxReadArgs(this.content, this.credentials);

  final Uint8List content;
  final Credentials credentials;
}
