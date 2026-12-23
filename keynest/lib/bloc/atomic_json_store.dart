import 'dart:convert';
import 'dart:io';

import 'package:logging/logging.dart';
import 'package:path/path.dart' as p;
import 'package:simple_json_persistence/simple_json_persistence.dart';

final _logger = Logger('atomic_json_store');

/// A [StoreBackend] that never leaves a half written json file behind.
///
/// The stock backend truncates the file and then writes it. A process that
/// dies in between leaves an empty file (all settings silently reset) or a
/// partial one (every later load throws). This backend writes a sibling
/// temporary file, keeps the previous good version as `.bak`, and renames the
/// temporary file over the live one. On load, an empty or unparsable live
/// file falls back to the backup.
///
/// File names and locations are identical to the stock backend, so existing
/// installations keep reading their data.
class AtomicJsonStoreBackend extends StoreBackend {
  AtomicJsonStoreBackend(this.baseDirectoryBuilder);

  final BaseDirectoryBuilder baseDirectoryBuilder;

  @override
  Future<Store> storeForFile(String name) async {
    final file = File(p.join(await baseDirectoryBuilder(), '$name.json'));
    await file.parent.create(recursive: true);
    return AtomicJsonStore(file);
  }
}

class AtomicJsonStore extends Store {
  AtomicJsonStore(this._file);

  final File _file;

  File get _backup => File('${_file.path}.bak');
  File get _temp => File('${_file.path}.tmp');

  static bool _isUsableJson(String data) {
    if (data.trim().isEmpty) {
      return false;
    }
    try {
      return json.decode(data) is Map<String, dynamic>;
    } on FormatException {
      return false;
    }
  }

  @override
  Future<void> delete() async {
    for (final file in [_file, _backup, _temp]) {
      if (file.existsSync()) {
        await file.delete();
      }
    }
  }

  @override
  Future<bool> exists() async => _file.existsSync() || _backup.existsSync();

  @override
  Future<String> load() async {
    String? live;
    if (_file.existsSync()) {
      live = await _file.readAsString();
      if (_isUsableJson(live)) {
        return live;
      }
    }
    if (_backup.existsSync()) {
      final backup = await _backup.readAsString();
      if (_isUsableJson(backup)) {
        _logger.severe(
          '${_file.path} is missing or corrupt; restoring the last good copy.',
        );
        return backup;
      }
    }
    if (live == null) {
      throw StateError('Store file does not exist: ${_file.path}');
    }
    // Nothing better available: let the caller apply its own handling.
    return live;
  }

  @override
  Future<void> save(String data) async {
    await _temp.writeAsString(data, flush: true);
    if (_file.existsSync()) {
      try {
        // Only a readable file is worth keeping as the fallback.
        if (_isUsableJson(await _file.readAsString())) {
          await _file.copy(_backup.path);
        }
      } catch (e, stackTrace) {
        _logger.warning('Could not refresh ${_backup.path}', e, stackTrace);
      }
    }
    try {
      await _temp.rename(_file.path);
    } on FileSystemException catch (e) {
      // The live file can be briefly locked (antivirus, indexer). Fall back
      // to a direct write; the backup written above still protects the data.
      _logger.warning('Atomic replace of ${_file.path} failed: $e');
      await _file.writeAsString(data, flush: true);
      try {
        if (_temp.existsSync()) {
          await _temp.delete();
        }
      } catch (_) {}
    }
  }
}
