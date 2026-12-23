import 'dart:convert';
import 'dart:io';

import 'package:biometric_storage/biometric_storage.dart';
import 'package:keynest/bloc/analytics.dart';
import 'package:keynest/cloud_storage/cloud_storage_provider.dart';
import 'package:keynest/cloud_storage/desktop_credential_cipher.dart';
import 'package:keynest/env/_base.dart';
import 'package:keynest/utils/path_util.dart';
import 'package:keynest/utils/path_utils.dart';
import 'package:keynest/utils/platform.dart';
import 'package:logging/logging.dart';
import 'package:path/path.dart' as p;
import 'package:string_literal_finder_annotations/string_literal_finder_annotations.dart';
import 'package:synchronized/synchronized.dart';

final _logger = Logger('cloud_storage_helper');

/// The persisted credential store exists but could not be decrypted/parsed.
///
/// Thrown by write paths only: saving on top of an unreadable store would
/// replace every provider's credentials with the single entry being saved.
class CloudCredentialStoreUnreadableException implements Exception {
  CloudCredentialStoreUnreadableException(this.message, {this.cause});

  final String message;
  final Object? cause;

  @override
  String toString() => message;
}

/// Common functionality shared across all cloud storages,
/// storing cloud credentials securely using platform encrypted storage.
class CloudStorageHelper implements CloudStorageHelperBase {
  CloudStorageHelper(
    this.env,
    this.pathUtil,
    this.analytics, {
    BiometricStorageFile? storageFile,
  }) : _storageFile = storageFile;

  static final Lock _storageLock = Lock();

  final Env env;
  @override
  final PathUtil pathUtil;
  @override
  final Analytics analytics;
  BiometricStorageFile? _storageFile;
  bool _migrationAttempted = false;

  bool get _useDesktopFileStorage =>
      _storageFile == null &&
      (KeyNestPlatform.isWindows || KeyNestPlatform.isLinux);

  Future<Directory> _getDesktopAppDataDir() async {
    final appDir = await PathUtils().getAppDataDirectory();
    return Directory(appDir.path);
  }

  Future<File> _getDesktopStorageFile() async {
    final appDir = await _getDesktopAppDataDir();
    return File(p.join(appDir.path, nonNls('cloud_credentials.enc')));
  }

  static bool _isSameFilePath(File a, File b) {
    final normA = p.normalize(a.absolute.path);
    final normB = p.normalize(b.absolute.path);
    if (Platform.isWindows) {
      return normA.toLowerCase() == normB.toLowerCase();
    }
    return normA == normB;
  }

  Future<BiometricStorageFile> _getStorageFile() async =>
      _storageFile ??= await BiometricStorage().getStorage(
        nonNls('${env.storageNamespace ?? ''}CloudProviderCreds'),
        options: StorageFileInitOptions(authenticationRequired: false),
      );

  /// Key under which an unparseable secure-storage payload is preserved.
  @NonNls
  static const unreadableBackupKey = '_unreadableStoreBackup';

  /// Reads the credential map.
  ///
  /// By default this is tolerant (an unreadable store reads as empty) so
  /// that callers which only display connection state keep working. Write
  /// paths pass [strict] and get a [CloudCredentialStoreUnreadableException]
  /// instead, so they never persist a map that silently lost entries.
  Future<Map<String, dynamic>> _readDataMap({bool strict = false}) async {
    if (!_useDesktopFileStorage) {
      final file = await _getStorageFile();
      final data = await file.read();
      if (data != null && data.trim().isNotEmpty) {
        try {
          return json.decode(data) as Map<String, dynamic>;
        } catch (e) {
          _logger.warning(
            'Failed to parse credentials data from secure storage: $e',
          );
          if (strict) {
            throw CloudCredentialStoreUnreadableException(
              'Stored cloud credentials could not be read.',
              cause: e,
            );
          }
          return <String, dynamic>{};
        }
      }
      return <String, dynamic>{};
    } else {
      final appDir = await _getDesktopAppDataDir();
      final file = await _getDesktopStorageFile();
      if (file.existsSync()) {
        try {
          final content = await file.readAsString();
          if (content.trim().isNotEmpty) {
            return await DesktopCredentialCipher.decryptPayload(
              content,
              appDataDir: appDir,
            );
          }
        } catch (e) {
          _logger.warning('Failed to decrypt desktop cloud credentials: $e');
          if (strict) {
            throw CloudCredentialStoreUnreadableException(
              'Stored cloud credentials could not be decrypted.',
              cause: e,
            );
          }
        }
      }
      return <String, dynamic>{};
    }
  }

  /// Moves an unreadable credential store out of the way without destroying
  /// it, so that a later save starts from a clean store instead of failing
  /// forever. Returns a short description of where the data was kept.
  Future<String> _quarantineUnreadableStore() async {
    if (!_useDesktopFileStorage) {
      final file = await _getStorageFile();
      final raw = await file.read();
      await file.write(json.encode({unreadableBackupKey: raw}));
      return 'inside secure storage';
    }
    final file = await _getDesktopStorageFile();
    final backup = File(
      '${file.path}.unreadable-${DateTime.now().millisecondsSinceEpoch}',
    );
    await file.rename(backup.path);
    return 'as ${p.basename(backup.path)}';
  }

  Future<void> _writeDataMap(Map<String, dynamic> dataMap) async {
    if (!_useDesktopFileStorage) {
      final file = await _getStorageFile();
      await file.write(json.encode(dataMap));
    } else {
      final appDir = await _getDesktopAppDataDir();
      final file = await _getDesktopStorageFile();
      if (!file.parent.existsSync()) {
        await file.parent.create(recursive: true);
      }
      final encrypted = await DesktopCredentialCipher.encryptPayload(
        json.encode(dataMap),
        appDataDir: appDir,
      );
      final tempFile = File('${file.path}.tmp');
      await DesktopCredentialCipher.writeRestrictedFile(tempFile, encrypted);
      if (file.existsSync()) {
        await file.delete();
      }
      await tempFile.rename(file.path);
      await DesktopCredentialCipher.restrictPosixPermissions(file);
    }
  }

  /// Migrates any legacy plaintext configuration file containing credentials
  /// into platform-backed encrypted secure storage.
  /// Verifies secure write succeeds before deleting the plaintext file.
  /// Safe to retry after interruption.
  Future<void> migrateLegacyPlaintextFile({
    File? legacyFileOverride,
    File? configFileOverride,
  }) async {
    await _storageLock.synchronized(() async {
      await _migrateLegacyPlaintextFileLocked(
        legacyFileOverride: legacyFileOverride,
        configFileOverride: configFileOverride,
      );
    });
  }

  Future<void> _migrateLegacyPlaintextFileLocked({
    File? legacyFileOverride,
    File? configFileOverride,
  }) async {
    try {
      File legacyFile;
      File configFile;
      if (legacyFileOverride != null) {
        legacyFile = legacyFileOverride;
      } else {
        final appDir = await PathUtils().getAppDataDirectory();
        legacyFile = File(p.join(appDir.path, nonNls('cloud_credentials.json')));
      }

      if (_useDesktopFileStorage) {
        final activeDesktopFile = await _getDesktopStorageFile();
        if (_isSameFilePath(legacyFile, activeDesktopFile)) {
          // Never treat the active encrypted desktop store as a legacy file to delete!
          return;
        }
      }

      if (!legacyFile.existsSync()) {
        return;
      }

      if (configFileOverride != null) {
        configFile = configFileOverride;
      } else {
        final appDir = await PathUtils().getAppDataDirectory();
        configFile = File(p.join(appDir.path, nonNls('cloud_config.json')));
      }

      final content = await legacyFile.readAsString();
      if (content.trim().isEmpty) {
        await legacyFile.delete();
        return;
      }

      Map<String, dynamic> legacyMap;
      try {
        final decoded = json.decode(content);
        if (decoded is! Map<String, dynamic>) {
          _logger.warning(
            'Legacy cloud credentials file has unexpected structure; skipping delete.',
          );
          return;
        }
        legacyMap = decoded;
      } catch (e) {
        _logger.warning(
          'Failed to parse legacy cloud credentials JSON; preserving file.',
        );
        return;
      }

      final sensitiveKeysToMigrate = <String, String>{};
      final nonSensitiveConfig = <String, dynamic>{};

      const nonSensitiveKeys = {
        'dropboxAppKey',
        'googleWebClientId',
        'googleDesktopClientId',
      };

      for (final entry in legacyMap.entries) {
        final key = entry.key;
        final value = entry.value;
        if (value == null) {
          continue;
        }

        if (nonSensitiveKeys.contains(key)) {
          nonSensitiveConfig[key] = value;
          continue;
        }

        // Provider credential mappings
        if (key == 'dropbox' ||
            key == 'dropboxRefreshToken' ||
            key == 'dropbox_refresh_token') {
          sensitiveKeysToMigrate['dropbox'] = value is String
              ? value
              : json.encode(value);
        } else if (key == 'webdav' ||
            key == 'webdavPassword' ||
            key == 'webdav_password') {
          String strVal;
          if (value is Map) {
            strVal = json.encode(value);
          } else if (value is String) {
            try {
              final parsed = json.decode(value);
              strVal = parsed is Map ? value : json.encode({'password': value});
            } catch (_) {
              strVal = json.encode({'password': value});
            }
          } else {
            strVal = value.toString();
          }
          sensitiveKeysToMigrate['webdav'] = strVal;
        } else if (key == 'GoogleDriveDesktop' ||
            key == 'google_drive' ||
            key == 'googleRefreshToken' ||
            key == 'google_refresh_token') {
          sensitiveKeysToMigrate['GoogleDriveDesktop'] = value is String
              ? value
              : json.encode(value);
        } else if (key == 'onedrive' ||
            key == 'onedriveRefreshToken' ||
            key == 'onedrive_refresh_token') {
          sensitiveKeysToMigrate['onedrive'] = value is String
              ? value
              : json.encode(value);
        } else {
          final lower = key.toLowerCase();
          if (lower.contains('token') ||
              lower.contains('password') ||
              lower.contains('secret') ||
              lower.contains('cred')) {
            sensitiveKeysToMigrate[key] = value is String
                ? value
                : json.encode(value);
          } else {
            nonSensitiveConfig[key] = value;
          }
        }
      }

      if (sensitiveKeysToMigrate.isNotEmpty) {
        // Strict: an unreadable store must not be overwritten by the
        // migration either (the outer catch preserves the legacy file).
        final secureMap = await _readDataMap(strict: true);
        for (final item in sensitiveKeysToMigrate.entries) {
          secureMap.putIfAbsent(item.key, () => item.value);
        }
        await _writeDataMap(secureMap);

        // Verification step: read back to ensure secure write succeeded
        final verifiedMap = await _readDataMap();
        var allVerified = true;
        for (final item in sensitiveKeysToMigrate.entries) {
          final saved = verifiedMap[item.key];
          if (saved == null || (saved is String && saved.trim().isEmpty)) {
            allVerified = false;
            break;
          }
        }

        if (!allVerified) {
          _logger.warning(
            'Failed to verify migrated credentials in secure storage. Preserving legacy file.',
          );
          return;
        }
      }

      // Preserve non-sensitive configuration in ordinary cloud_config.json
      if (nonSensitiveConfig.isNotEmpty) {
        Map<String, dynamic> existingConfig = {};
        if (configFile.existsSync()) {
          try {
            final c = await configFile.readAsString();
            final d = json.decode(c);
            if (d is Map<String, dynamic>) {
              existingConfig = d;
            }
          } catch (_) {}
        }
        existingConfig.addAll(nonSensitiveConfig);
        await configFile.writeAsString(
          json.encode(existingConfig),
          flush: true,
        );
      }

      // Only delete legacy plaintext file after secure write has succeeded and verified
      await legacyFile.delete();
      _logger.info(
        'Legacy cloud credentials successfully migrated to secure storage and plaintext file removed.',
      );
    } catch (e, stack) {
      _logger.warning(
        'Failed to migrate cloud credentials; preserving legacy file: $e',
        e,
        stack,
      );
    }
  }

  @override
  Future<String?> loadCredentials(String cloudStorageId) async {
    return await _storageLock.synchronized(() async {
      if (!_migrationAttempted) {
        _migrationAttempted = true;
        await _migrateLegacyPlaintextFileLocked();
      }
      final dataMap = await _readDataMap();
      var val = dataMap[cloudStorageId] as String?;
      if (val != null && val.trim().isNotEmpty) {
        return val;
      }
      if (cloudStorageId == 'DropboxProvider') {
        val = dataMap['dropbox'] as String? ??
            dataMap['dropboxRefreshToken'] as String?;
      } else if (cloudStorageId == 'GoogleDriveDesktop') {
        val = dataMap['google_drive'] as String? ??
            dataMap['googleRefreshToken'] as String?;
      } else if (cloudStorageId == 'WebDavProvider') {
        val = dataMap['webdav'] as String?;
      }
      if (val == null || val.trim().isEmpty) {
        return null;
      }
      return val;
    });
  }

  @override
  Future<void> saveCredentials(String cloudStorageId, String data) async {
    await _storageLock.synchronized(() async {
      if (!_migrationAttempted) {
        _migrationAttempted = true;
        await _migrateLegacyPlaintextFileLocked();
      }
      Map<String, dynamic> dataMap;
      try {
        dataMap = await _readDataMap(strict: true);
      } on CloudCredentialStoreUnreadableException catch (e) {
        // Writing now would replace the whole store with this one entry and
        // drop every other provider's credentials. Refuse, but keep the
        // unreadable data and clear the way so a retry can succeed.
        String kept;
        try {
          kept = await _quarantineUnreadableStore();
        } catch (quarantineError) {
          _logger.severe(
            'Could not set aside unreadable cloud credential store: '
            '$quarantineError',
          );
          rethrow;
        }
        throw CloudCredentialStoreUnreadableException(
          'Stored cloud credentials could not be read, so nothing was '
          'saved. The unreadable data was kept $kept. Other cloud accounts '
          'may need to be reconnected. Please try again.',
          cause: e.cause,
        );
      }
      if (data.trim().isEmpty) {
        dataMap.remove(cloudStorageId);
        if (cloudStorageId == 'DropboxProvider') {
          dataMap.remove('dropbox');
          dataMap.remove('dropboxRefreshToken');
          dataMap.remove('dropbox_refresh_token');
        } else if (cloudStorageId == 'GoogleDriveDesktop') {
          dataMap.remove('google_drive');
          dataMap.remove('googleRefreshToken');
          dataMap.remove('google_refresh_token');
        } else if (cloudStorageId == 'WebDavProvider') {
          dataMap.remove('webdav');
          dataMap.remove('webdavPassword');
          dataMap.remove('webdav_password');
        }
      } else {
        dataMap[cloudStorageId] = data;
      }
      await _writeDataMap(dataMap);
    });
  }
}
