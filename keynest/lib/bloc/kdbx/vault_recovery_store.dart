import 'dart:io';
import 'dart:typed_data';

import 'package:keynest/utils/path_utils.dart';
import 'package:logging/logging.dart';
import 'package:meta/meta.dart';
import 'package:path/path.dart' as p;

final _logger = Logger('vault_recovery_store');

/// Changes that could not be written to their vault before it was locked.
class VaultRecovery {
  VaultRecovery({required this.content, required this.base});

  /// The vault as it was in memory, encrypted with its own credentials.
  final Uint8List content;

  /// What the storage of the vault last held, for a three-way merge. Null when
  /// that is not known.
  final Uint8List? base;
}

/// Keeps vaults that could not be saved before locking.
///
/// Locking has to go ahead even if the disk is full or a network drive is
/// gone. Without this copy the changes made since the last successful save
/// would be lost. Only encrypted KDBX bytes are stored, in the private data
/// directory of the app.
class VaultRecoveryStore {
  VaultRecoveryStore({Future<Directory> Function()? directory})
    : _directory = directory ?? _defaultDirectory;

  final Future<Directory> Function() _directory;

  @visibleForTesting
  static Future<Directory> Function()? debugDirectoryOverride;

  static Future<Directory> _defaultDirectory() async {
    final override = debugDirectoryOverride;
    if (override != null) {
      return override();
    }
    final appData = await PathUtils().getAppDataDirectory();
    return Directory(p.join(appData.path, 'vault_recovery'));
  }

  Future<File> _file(String vaultUuid, String suffix) async {
    final safeUuid = vaultUuid.replaceAll(RegExp(r'[^A-Za-z0-9_-]'), '_');
    return File(p.join((await _directory()).path, '$safeUuid.$suffix'));
  }

  Future<File> _contentFile(String vaultUuid) =>
      _file(vaultUuid, 'recovery.kdbx');
  Future<File> _baseFile(String vaultUuid) => _file(vaultUuid, 'base.kdbx');

  static Future<void> _writeAtomically(File file, Uint8List bytes) async {
    await file.parent.create(recursive: true);
    final temp = File('${file.path}.tmp');
    await temp.writeAsBytes(bytes, flush: true);
    await temp.rename(file.path);
  }

  Future<void> write(
    String vaultUuid, {
    required Uint8List content,
    required Uint8List? base,
  }) async {
    final baseFile = await _baseFile(vaultUuid);
    // The base goes first. A copy without its base still merges, only less
    // precisely; a base that belongs to an older copy would merge wrongly.
    await _deleteIfPresent(await _contentFile(vaultUuid));
    if (base != null && base.isNotEmpty) {
      await _writeAtomically(baseFile, base);
    } else {
      await _deleteIfPresent(baseFile);
    }
    await _writeAtomically(await _contentFile(vaultUuid), content);
  }

  Future<VaultRecovery?> read(String vaultUuid) async {
    final contentFile = await _contentFile(vaultUuid);
    if (!contentFile.existsSync()) {
      return null;
    }
    final baseFile = await _baseFile(vaultUuid);
    return VaultRecovery(
      content: await contentFile.readAsBytes(),
      base: baseFile.existsSync() ? await baseFile.readAsBytes() : null,
    );
  }

  Future<void> delete(String vaultUuid) async {
    await _deleteIfPresent(await _contentFile(vaultUuid));
    await _deleteIfPresent(await _baseFile(vaultUuid));
  }

  static Future<void> _deleteIfPresent(File file) async {
    if (!file.existsSync()) {
      return;
    }
    try {
      await file.delete();
    } catch (e, stackTrace) {
      _logger.warning('Could not delete ${file.path}', e, stackTrace);
      rethrow;
    }
  }
}
