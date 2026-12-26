// ignore_for_file: always_put_control_body_on_new_line, implementation_imports
import 'dart:convert';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:collection/collection.dart';
import 'package:kdbx/kdbx.dart';
import 'package:kdbx/src/kdbx_entry.dart';
import 'package:kdbx/src/kdbx_object.dart';
import 'package:keynest/bloc/kdbx/file_source.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/cloud_storage/dropbox/dropbox_merge_engine.dart';
import 'package:keynest/models/keynest_csv_mapping.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/utils/duplicate_detector.dart';
import 'package:keynest/utils/file_export_helper.dart';
import 'package:keynest/utils/item_type_helper.dart';
import 'package:keynest/utils/key_file_handler.dart';
import 'package:logging/logging.dart';

final _logger = Logger('KeyNestImportExportService');

enum KeyNestImportDuplicateStrategy {
  skip,
  update,
  keepBoth,
}

/// Scope of items to be exported from a vault.
enum KeyNestExportScope {
  entireVault,
  folder,
  selectedEntries,
}

/// Selection configuration for exporting vault contents.
class KeyNestExportSelection {
  const KeyNestExportSelection.entireVault()
    : scope = KeyNestExportScope.entireVault,
      selectedFolder = null,
      selectedEntries = null;

  const KeyNestExportSelection.folder(KdbxGroup folder)
    : scope = KeyNestExportScope.folder,
      selectedFolder = folder,
      selectedEntries = null;

  const KeyNestExportSelection.entries(List<KdbxEntry> entries)
    : scope = KeyNestExportScope.selectedEntries,
      selectedFolder = null,
      selectedEntries = entries;

  final KeyNestExportScope scope;
  final KdbxGroup? selectedFolder;
  final List<KdbxEntry>? selectedEntries;
}

class KeyNestImportExportResult {
  const KeyNestImportExportResult({
    required this.success,
    this.count = 0,
    this.addedCount = 0,
    this.updatedCount = 0,
    this.skippedCount = 0,
    this.message,
    this.filePath,
    this.isCancelled = false,
  });

  final bool success;
  final int count;
  final int addedCount;
  final int updatedCount;
  final int skippedCount;
  final String? message;
  final String? filePath;
  final bool isCancelled;
}

class KeyNestImportExportService {
  /// Returns all eligible, non-deleted entries from [file], excluding any
  /// Recycle Bin groups, nested trash sub-folders, and marked trashed entries.
  static List<KdbxEntry> getExportableEntries(KdbxFile file) {
    return file.body.rootGroup
        .getAllEntries()
        .where((entry) => !KeyNestItemTypeHelper.isEntryInTrash(entry))
        .toList();
  }

  /// Resolves the list of eligible entries to export according to [selection].
  /// Always excludes Recycle Bin, nested trash, and marked deleted entries.
  static List<KdbxEntry> resolveExportEntries({
    required KdbxFile file,
    KeyNestExportSelection selection =
        const KeyNestExportSelection.entireVault(),
  }) {
    switch (selection.scope) {
      case KeyNestExportScope.entireVault:
        return getExportableEntries(file);
      case KeyNestExportScope.folder:
        final folder = selection.selectedFolder;
        if (folder == null) return [];
        return folder
            .getAllEntries()
            .where((e) => !KeyNestItemTypeHelper.isEntryInTrash(e))
            .toList();
      case KeyNestExportScope.selectedEntries:
        final entries = selection.selectedEntries;
        if (entries == null) return [];
        return entries
            .where((e) => !KeyNestItemTypeHelper.isEntryInTrash(e))
            .toList();
    }
  }

  static List<String> _getPathSegments(KdbxEntry entry, KdbxGroup rootGroup) {
    final segments = <String>[];
    var parent = entry.parent;
    while (parent != null && parent != rootGroup) {
      final name = parent.name.get();
      if (name != null && name.isNotEmpty) {
        segments.insert(0, name);
      }
      parent = parent.parent;
    }
    return segments;
  }

  static KdbxGroup _findOrCreateGroupPath(
    KdbxFile targetFile,
    KdbxGroup rootGroup,
    List<String> pathSegments,
  ) {
    var current = rootGroup;
    for (final segment in pathSegments) {
      var found = current.groups.firstWhereOrNull(
        (g) =>
            g.name.get() == segment &&
            !KeyNestItemTypeHelper.isTrashOrRecycleBin(g),
      );
      found ??= targetFile.createGroup(parent: current, name: segment);
      current = found;
    }
    return current;
  }

  /// Clones [source] (same UUID, all fields, attachments, custom data and
  /// history) into [targetGroup], which may belong to another file.
  ///
  /// `KdbxEntry.cloneInto` must not be used directly for a live entry that
  /// has history: it also registers every history revision as a regular entry
  /// of [targetGroup] (an assertion failure in debug builds, and in release
  /// builds one extra visible entry per revision, all sharing one UUID). The
  /// history is therefore detached for the duration of the clone and copied
  /// as proper history entries afterwards. Nothing is awaited in between, so
  /// [source] is never observable without its history.
  static KdbxEntry _cloneEntryWithHistory(
    KdbxEntry source,
    KdbxGroup targetGroup,
  ) {
    final history = List<KdbxEntry>.of(source.history);
    source.history.clear();
    final KdbxEntry cloned;
    try {
      cloned = source.cloneInto(targetGroup);
    } finally {
      source.history.addAll(history);
    }
    for (final revision in history) {
      cloned.history.add(revision.cloneInto(targetGroup, toHistoryEntry: true));
    }
    return cloned;
  }

  static void _replicateHierarchy({
    required KdbxGroup sourceGroup,
    required KdbxGroup targetGroup,
    required KdbxFile targetFile,
    required Set<KdbxUuid> allowedEntryUuids,
  }) {
    for (final entry in sourceGroup.entries) {
      if (allowedEntryUuids.contains(entry.uuid) &&
          !KeyNestItemTypeHelper.isEntryInTrash(entry)) {
        // Attachments are carried over (and registered with the target
        // file) by the clone itself.
        _cloneEntryWithHistory(entry, targetGroup);
      }
    }

    for (final subGroup in sourceGroup.groups) {
      if (KeyNestItemTypeHelper.isTrashOrRecycleBin(subGroup)) {
        continue;
      }
      final newSubGroup = targetFile.createGroup(
        parent: targetGroup,
        name: subGroup.name.get() ?? 'Folder',
      );
      _replicateHierarchy(
        sourceGroup: subGroup,
        targetGroup: newSubGroup,
        targetFile: targetFile,
        allowedEntryUuids: allowedEntryUuids,
      );
    }
  }

  /// Exports selected credentials into a brand new, independent encrypted KDBX database.
  ///
  /// The new database is initialized with its own fresh UUID and encryption header (V4),
  /// encrypted using [newMasterPassword]. The source vault [file] is never modified.
  static Future<KeyNestImportExportResult> exportKdbx({
    required KdbxBloc kdbxBloc,
    required KdbxFile file,
    String? newMasterPassword,
    Uint8List? newKeyFileBytes,
    KeyNestExportSelection selection =
        const KeyNestExportSelection.entireVault(),
    String? customFilename,
  }) async {
    try {
      final hasPassword =
          newMasterPassword != null && newMasterPassword.trim().isNotEmpty;
      final hasKeyFile = newKeyFileBytes != null && newKeyFileBytes.isNotEmpty;
      if (!hasPassword && !hasKeyFile) {
        return const KeyNestImportExportResult(
          success: false,
          message:
              'A master password or key file for the exported KDBX database is required.',
        );
      }

      final entries = resolveExportEntries(file: file, selection: selection);
      if (entries.isEmpty) {
        return const KeyNestImportExportResult(
          success: false,
          message: 'No eligible entries selected for export.',
        );
      }

      final sourceVaults = entries.map((e) => e.file).toSet();
      final isMultiVault = sourceVaults.length > 1;

      final String dbName;
      if (isMultiVault) {
        dbName = 'KeyNest_Export';
      } else {
        final name = KeyNestVaultScope.cleanVaultName(
          kdbxBloc,
          entries.first.file,
        );
        dbName = (name.isNotEmpty && name != 'Vault') ? name : 'keynest_vault';
      }
      final timestamp = DateTime.now()
          .toIso8601String()
          .replaceAll(':', '-')
          .split('.')
          .first;
      final filename = customFilename ?? '${dbName}_export_$timestamp.kdbx';

      // 1. Create a brand new, independent KDBX database with its own credentials & header
      final Credentials newCreds;
      if (hasKeyFile) {
        newCreds = KeyNestKeyFile.createCompositeCredentials(
          password: hasPassword ? newMasterPassword : null,
          keyFileBytes: newKeyFileBytes,
        );
      } else {
        newCreds = Credentials.composite(
          ProtectedValue.fromString(newMasterPassword!),
          null,
        );
      }
      final format = kdbxBloc.kdbxFormat;
      final exportDbName = (dbName.isNotEmpty && dbName != 'Vault')
          ? dbName
          : 'Exported Vault';
      final exportFile = format.create(
        newCreds,
        exportDbName,
      );

      final allowedEntryUuids = entries.map((e) => e.uuid).toSet();

      // 2. Preserve original folder and subfolder structure
      switch (selection.scope) {
        case KeyNestExportScope.entireVault:
          _replicateHierarchy(
            sourceGroup: file.body.rootGroup,
            targetGroup: exportFile.body.rootGroup,
            targetFile: exportFile,
            allowedEntryUuids: allowedEntryUuids,
          );
          break;
        case KeyNestExportScope.folder:
          final folder = selection.selectedFolder!;
          final targetFolder = exportFile.createGroup(
            parent: exportFile.body.rootGroup,
            name: folder.name.get() ?? 'Folder',
          );
          _replicateHierarchy(
            sourceGroup: folder,
            targetGroup: targetFolder,
            targetFile: exportFile,
            allowedEntryUuids: allowedEntryUuids,
          );
          break;
        case KeyNestExportScope.selectedEntries:
          for (final entry in entries) {
            final KdbxGroup baseGroup;
            if (isMultiVault) {
              final vaultName = KeyNestVaultScope.cleanVaultName(
                kdbxBloc,
                entry.file,
              );
              baseGroup = _findOrCreateGroupPath(
                exportFile,
                exportFile.body.rootGroup,
                [vaultName],
              );
            } else {
              baseGroup = exportFile.body.rootGroup;
            }

            final segments = _getPathSegments(entry, entry.file.body.rootGroup);
            final targetGroup = _findOrCreateGroupPath(
              exportFile,
              baseGroup,
              segments,
            );
            _cloneEntryWithHistory(entry, targetGroup);
          }
          break;
      }

      // 3. Serialize and encrypt the new file using its own master password
      final bytes = await exportFile.save();

      // 4. Save file via FileExportHelper
      final path = await FileExportHelper.exportFile(
        bytes: bytes,
        filename: filename,
        mimeType: 'application/octet-stream',
      );

      if (path == null) {
        return const KeyNestImportExportResult(
          success: false,
          isCancelled: true,
          message: 'Export cancelled.',
        );
      }

      return KeyNestImportExportResult(
        success: true,
        count: entries.length,
        message:
            'Successfully exported ${entries.length} credentials to encrypted KDBX.',
        filePath: path,
      );
    } catch (e, st) {
      _logger.severe('Failed to export KDBX', e, st);
      return KeyNestImportExportResult(
        success: false,
        message: 'Failed to export KDBX: $e',
      );
    }
  }

  /// Exports entries from [file] as an unencrypted CSV document.
  static Future<KeyNestImportExportResult> exportCsv({
    required KdbxFile file,
    KdbxBloc? kdbxBloc,
    KeyNestExportSelection selection =
        const KeyNestExportSelection.entireVault(),
    String? customFilename,
  }) async {
    try {
      final entries = resolveExportEntries(file: file, selection: selection);
      if (entries.isEmpty) {
        return const KeyNestImportExportResult(
          success: false,
          message: 'No eligible entries selected for export.',
        );
      }

      final sourceVaults = entries.map((e) => e.file).toSet();
      final isMultiVault = sourceVaults.length > 1;

      final String dbName;
      if (isMultiVault) {
        dbName = 'keynest_multi_vault';
      } else {
        final name = kdbxBloc != null
            ? KeyNestVaultScope.cleanVaultName(kdbxBloc, entries.first.file)
            : FileSource.cleanDisplayName(
                file.body.meta.databaseName.get() ?? 'keynest_vault',
              );
        dbName = (name.isNotEmpty && name != 'Vault') ? name : 'keynest_vault';
      }
      final filename = customFilename ?? '${dbName}_passwords.csv';

      final buffer = StringBuffer();
      // Write UTF-8 BOM so spreadsheet viewers render Unicode properly
      buffer.write('\uFEFF');
      buffer.writeln(
        'Title,Type,Username,Password,URL,Notes,Category,Folder,TOTP,Cardholder,CardNumber,Expiry,CVV,PIN,Network,RecordType,CustomFields',
      );

      for (final entry in entries) {
        final rawStrings = <String, String>{};
        for (final s in entry.stringEntries) {
          rawStrings[s.key.key] = s.value?.getText() ?? '';
        }

        final resolvedItemType = KeyNestItemTypeHelper.getItemType(entry);
        final title = rawStrings[KdbxKeyCommon.TITLE.key] ?? '';
        final type =
            rawStrings[KeyNestItemTypeHelper.itemTypeKey] ??
            rawStrings[KeyNestItemTypeHelper.legacyItemTypeKey] ??
            resolvedItemType.name;
        final username = rawStrings[KdbxKeyCommon.USER_NAME.key] ?? '';
        final isCard = resolvedItemType == KeyNestItemType.card;
        final password = isCard
            ? ''
            : (rawStrings[KdbxKeyCommon.PASSWORD.key] ?? '');
        final url = rawStrings[KdbxKeyCommon.URL.key] ?? '';
        final notes = rawStrings[KdbxKey('Notes').key] ?? '';
        final category =
            rawStrings['KeyNest_Category'] ?? rawStrings['ItemCategory'] ?? '';
        final rawFolderPath = _getPathSegments(
          entry,
          entry.file.body.rootGroup,
        ).join('/');
        final String folderPath;
        if (isMultiVault) {
          final vaultName = kdbxBloc != null
              ? KeyNestVaultScope.cleanVaultName(kdbxBloc, entry.file)
              : 'Vault';
          folderPath = rawFolderPath.isNotEmpty
              ? '[$vaultName] / $rawFolderPath'
              : '[$vaultName]';
        } else {
          folderPath = rawFolderPath;
        }
        final totp = rawStrings['OTPAuth'] ?? rawStrings['TOTP'] ?? '';
        final cardholder = rawStrings['Cardholder'] ?? '';
        final cardNumber =
            rawStrings['CardNumber'] ??
            (isCard ? (rawStrings[KdbxKeyCommon.PASSWORD.key] ?? '') : '');
        final expiry = rawStrings['Expiry'] ?? '';
        final cvv = rawStrings['CVV'] ?? '';
        final pin = rawStrings['PIN'] ?? '';
        final network = rawStrings['Network'] ?? '';
        final recordType = rawStrings['RecordType'] ?? '';

        final standardKeys = {
          KdbxKeyCommon.TITLE.key,
          KdbxKeyCommon.USER_NAME.key,
          KdbxKeyCommon.PASSWORD.key,
          KdbxKeyCommon.URL.key,
          'Notes',
          'ItemCategory',
          'KeyNest_Category',
          'ItemType',
          'KeyNest_ItemType',
          'KeyNest.ItemType',
          'is_favorite',
          'IsFavorite',
          'IsDeleted',
          'OTPAuth',
          'TOTP',
          'Cardholder',
          'CardNumber',
          'Expiry',
          'CVV',
          'PIN',
          'Network',
          'RecordType',
        };

        final extraFields = <String, String>{};
        for (final e in rawStrings.entries) {
          if (!standardKeys.contains(e.key) && e.value.isNotEmpty) {
            extraFields[e.key] = e.value;
          }
        }

        buffer.writeln(
          [
            _escapeCsv(title),
            _escapeCsv(type),
            _escapeCsv(username),
            _escapeCsv(password, guardFormulas: false),
            _escapeCsv(url),
            _escapeCsv(notes),
            _escapeCsv(category),
            _escapeCsv(folderPath),
            _escapeCsv(totp, guardFormulas: false),
            _escapeCsv(cardholder),
            _escapeCsv(cardNumber, guardFormulas: false),
            _escapeCsv(expiry),
            _escapeCsv(cvv, guardFormulas: false),
            _escapeCsv(pin, guardFormulas: false),
            _escapeCsv(network),
            _escapeCsv(recordType),
            _escapeCsv(extraFields.isNotEmpty ? jsonEncode(extraFields) : ''),
          ].join(','),
        );
      }

      final bytes = Uint8List.fromList(utf8.encode(buffer.toString()));
      final path = await FileExportHelper.exportFile(
        bytes: bytes,
        filename: filename,
        mimeType: 'text/csv',
      );

      if (path == null) {
        return const KeyNestImportExportResult(
          success: false,
          isCancelled: true,
          message: 'Export cancelled.',
        );
      }

      return KeyNestImportExportResult(
        success: true,
        count: entries.length,
        message: 'Exported ${entries.length} credentials to CSV.',
        filePath: path,
      );
    } catch (e, st) {
      _logger.severe('Failed to export CSV', e, st);
      return KeyNestImportExportResult(
        success: false,
        message: 'Failed to export CSV: $e',
      );
    }
  }

  /// Exports entries from [file] as an unencrypted JSON document.
  static Future<KeyNestImportExportResult> exportJson({
    required KdbxFile file,
    KdbxBloc? kdbxBloc,
    KeyNestExportSelection selection =
        const KeyNestExportSelection.entireVault(),
    String? customFilename,
  }) async {
    try {
      final entries = resolveExportEntries(file: file, selection: selection);
      if (entries.isEmpty) {
        return const KeyNestImportExportResult(
          success: false,
          message: 'No eligible entries selected for export.',
        );
      }

      final sourceVaults = entries.map((e) => e.file).toSet();
      final isMultiVault = sourceVaults.length > 1;

      final String dbName;
      if (isMultiVault) {
        dbName = 'keynest_multi_vault';
      } else {
        final name = kdbxBloc != null
            ? KeyNestVaultScope.cleanVaultName(kdbxBloc, entries.first.file)
            : FileSource.cleanDisplayName(
                file.body.meta.databaseName.get() ?? 'keynest_vault',
              );
        dbName = (name.isNotEmpty && name != 'Vault') ? name : 'keynest_vault';
      }
      final filename = customFilename ?? '${dbName}_passwords.json';

      final list = entries.map((entry) {
        final rawStrings = <String, String>{};
        for (final s in entry.stringEntries) {
          rawStrings[s.key.key] = s.value?.getText() ?? '';
        }

        final resolvedItemType = KeyNestItemTypeHelper.getItemType(entry);
        final isCard = resolvedItemType == KeyNestItemType.card;
        final type =
            rawStrings[KeyNestItemTypeHelper.itemTypeKey] ??
            rawStrings[KeyNestItemTypeHelper.legacyItemTypeKey] ??
            resolvedItemType.name;
        final cardNumber =
            rawStrings['CardNumber'] ??
            (isCard ? (rawStrings[KdbxKeyCommon.PASSWORD.key] ?? '') : '');

        final rawFolderPath = _getPathSegments(
          entry,
          entry.file.body.rootGroup,
        ).join('/');
        final vaultName = kdbxBloc != null
            ? KeyNestVaultScope.cleanVaultName(kdbxBloc, entry.file)
            : 'Vault';
        final folderPath = isMultiVault && rawFolderPath.isNotEmpty
            ? '[$vaultName] / $rawFolderPath'
            : (isMultiVault ? '[$vaultName]' : rawFolderPath);

        final map = <String, dynamic>{
          'uuid': entry.uuid.uuid,
          'title': rawStrings[KdbxKeyCommon.TITLE.key] ?? '',
          'type': type,
          if (isMultiVault) 'vault': vaultName,
          'folder': folderPath,
          'username': rawStrings[KdbxKeyCommon.USER_NAME.key] ?? '',
          'password': isCard
              ? ''
              : (rawStrings[KdbxKeyCommon.PASSWORD.key] ?? ''),
          'url': rawStrings[KdbxKeyCommon.URL.key] ?? '',
          'notes': rawStrings[KdbxKey('Notes').key] ?? '',
          'category':
              rawStrings['KeyNest_Category'] ??
              rawStrings['ItemCategory'] ??
              '',
          'totp': rawStrings['OTPAuth'] ?? rawStrings['TOTP'] ?? '',
          'cardholder': rawStrings['Cardholder'] ?? '',
          'cardNumber': cardNumber,
          'expiry': rawStrings['Expiry'] ?? '',
          'cvv': rawStrings['CVV'] ?? '',
          'pin': rawStrings['PIN'] ?? '',
          'network': rawStrings['Network'] ?? '',
          'recordType': rawStrings['RecordType'] ?? '',
          'fields': rawStrings,
        };
        return map;
      }).toList();

      final jsonString = const JsonEncoder.withIndent('  ').convert({
        'version': 1,
        'database': dbName,
        'exportedAt': DateTime.now().toIso8601String(),
        'items': list,
      });

      final bytes = Uint8List.fromList(utf8.encode(jsonString));
      final path = await FileExportHelper.exportFile(
        bytes: bytes,
        filename: filename,
        mimeType: 'application/json',
      );

      if (path == null) {
        return const KeyNestImportExportResult(
          success: false,
          isCancelled: true,
          message: 'Export cancelled.',
        );
      }

      return KeyNestImportExportResult(
        success: true,
        count: entries.length,
        message: 'Exported ${entries.length} credentials to JSON.',
        filePath: path,
      );
    } catch (e, st) {
      _logger.severe('Failed to export JSON', e, st);
      return KeyNestImportExportResult(
        success: false,
        message: 'Failed to export JSON: $e',
      );
    }
  }

  /// Imports and merges an external KDBX file into [targetFile].
  ///
  /// All or nothing: the merge runs on a copy, so a failure leaves the open
  /// vault and its file as they were.
  static Future<KeyNestImportExportResult> importKdbxBytes({
    required KdbxBloc kdbxBloc,
    required KdbxFile targetFile,
    KdbxGroup? targetGroup,
    required Uint8List bytes,
    required String password,
    Uint8List? keyFileBytes,
  }) async {
    final KdbxFile sourceFile;
    try {
      final Credentials credentials;
      if (keyFileBytes != null && keyFileBytes.isNotEmpty) {
        credentials = KeyNestKeyFile.createCompositeCredentials(
          password: password.isNotEmpty ? password : null,
          keyFileBytes: keyFileBytes,
        );
      } else {
        credentials = Credentials(ProtectedValue.fromString(password));
      }
      sourceFile = await kdbxBloc.kdbxFormat.read(bytes, credentials);
    } catch (e, st) {
      _logger.severe('Failed to open KDBX file for import', e, st);
      return KeyNestImportExportResult(
        success: false,
        message: 'Import failed: Incorrect password or invalid KDBX file ($e)',
      );
    }

    try {
      return await kdbxBloc.changeOnCopy(
        targetFile,
        (copy) async => _mergeExternalKdbx(
          sourceFile: sourceFile,
          targetFile: copy,
          targetGroup: targetGroup == null
              ? null
              : copy.findGroupByUuid(targetGroup.uuid),
        ),
      );
    } catch (e, st) {
      _logger.severe('Failed to import KDBX bytes', e, st);
      return KeyNestImportExportResult(
        success: false,
        message: 'Import failed. Your vault was not changed: $e',
      );
    } finally {
      sourceFile.dispose();
    }
  }

  static KeyNestImportExportResult _mergeExternalKdbx({
    required KdbxFile sourceFile,
    required KdbxFile targetFile,
    required KdbxGroup? targetGroup,
  }) {
    // Case 1: Same vault database (replica / sync / backup restore)
    if (sourceFile.body.rootGroup.uuid == targetFile.body.rootGroup.uuid) {
      final mergeResult = DropboxVaultMergeEngine.merge(
        localFile: targetFile,
        remoteFile: sourceFile,
      );
      return KeyNestImportExportResult(
        success: true,
        count: mergeResult.addedCount + mergeResult.updatedCount,
        message:
            'Merged replica vault: ${mergeResult.addedCount} added, ${mergeResult.updatedCount} updated, ${mergeResult.deletedCount} deleted.',
      );
    }

    // Case 2: External KDBX database import (e.g. from KeePassDX, KeePassXC)
    //
    // Attachments are NOT bulk-copied up front: cloning an entry registers
    // exactly the binaries it references with the target file. Copying the
    // whole source pool also dragged in attachments of trashed / skipped
    // entries as unreferenced (but still persisted) blobs.

    // 1. Index active (non-Recycle-Bin / non-trashed) target entries for UUID
    // matching and duplicate reconciliation, and remember every UUID that is
    // already taken in the target without being an active entry: entries
    // sitting in the Recycle Bin and deletion tombstones.
    final targetRecycleBin = targetFile.recycleBin;
    final targetEntriesByUuid = <KdbxUuid, KdbxEntry>{};
    final targetEntriesByFingerprint = <String, KdbxEntry>{};
    final unavailableUuids = <KdbxUuid>{
      // ignore: invalid_use_of_visible_for_testing_member
      for (final deleted in targetFile.body.deletedObjects) deleted.uuid,
    };
    for (final entry in targetFile.body.rootGroup.getAllEntries()) {
      if ((targetRecycleBin != null &&
              _isDescendantOf(entry, targetRecycleBin)) ||
          KeyNestItemTypeHelper.isEntryInTrash(entry)) {
        unavailableUuids.add(entry.uuid);
        continue;
      }
      targetEntriesByUuid[entry.uuid] = entry;
      final fp = _entryFingerprint(entry);
      if (fp.isNotEmpty) {
        targetEntriesByFingerprint[fp] = entry;
      }
    }

    final groupCache = <KdbxUuid, KdbxGroup>{};
    final sourceRecycleBin = sourceFile.recycleBin;

    int addedCount = 0;
    int updatedCount = 0;

    final sourceEntries = sourceFile.body.rootGroup.getAllEntries().toList();
    for (final src in sourceEntries) {
      // Skip trash entries from the source database
      if ((sourceRecycleBin != null &&
              _isDescendantOf(src, sourceRecycleBin)) ||
          KeyNestItemTypeHelper.isEntryInTrash(src)) {
        continue;
      }

      // Check if an entry with this UUID already exists in target
      KdbxEntry? match = targetEntriesByUuid[src.uuid];

      // If not found by UUID, check by fingerprint (Title + Username + URL)
      if (match == null) {
        final fp = _entryFingerprint(src);
        if (fp.isNotEmpty) {
          match = targetEntriesByFingerprint[fp];
        }
      }

      final existing = match;
      if (existing != null) {
        // Reconcile and merge into existing entry
        if (_areEntriesIdentical(existing, src)) {
          continue;
        }

        final srcModTime =
            src.times.lastModificationTime.get() ??
            DateTime.fromMillisecondsSinceEpoch(0);
        final existingModTime =
            existing.times.lastModificationTime.get() ??
            DateTime.fromMillisecondsSinceEpoch(0);

        // Attachments the existing entry does not have yet.
        // `createBinary` registers the new binary with the file itself; an
        // additional `ctx.addBinary` stored every attachment twice.
        void attachMissingBinaries() {
          for (final binEntry in src.binaryEntries.toList()) {
            if (existing.getBinary(binEntry.key) == null) {
              existing.createBinary(
                isProtected: binEntry.value.isProtected,
                name: binEntry.key.key,
                bytes: binEntry.value.value,
              );
            }
          }
        }

        if (srcModTime.isAfter(existingModTime)) {
          // Source is newer: archive existing into history, then update
          _archiveBeforeChange(existing);
          for (final s in src.stringEntries) {
            existing.setString(s.key, s.value);
          }
          existing.icon.set(src.icon.get() ?? KdbxIcon.Key);
          if (src.customIcon != null) {
            final custom = src.customIcon!;
            if (!targetFile.body.meta.customIcons.containsKey(custom.uuid)) {
              targetFile.body.meta.addCustomIcon(
                KdbxCustomIcon(uuid: custom.uuid, data: custom.data),
              );
            }
            existing.customIcon =
                targetFile.body.meta.customIcons[custom.uuid] ?? custom;
          } else {
            existing.customIcon = null;
          }
          existing.times.lastModificationTime.set(srcModTime);
          attachMissingBinaries();
        } else {
          // Existing is newer: push source to history so data is preserved.
          // Attach first, so the history revision reuses the same stored
          // binary instead of registering a second copy.
          attachMissingBinaries();
          existing.history.add(
            src.cloneInto(
              existing.parent ?? targetFile.body.rootGroup,
              toHistoryEntry: true,
            ),
          );
        }

        // Merge custom data
        for (final cd in src.customData.entries) {
          if (!existing.customData.containsKey(cd.key)) {
            existing.customData[cd.key] = cd.value;
          }
        }

        // Merge history revisions
        final existingHistoryTimes = <DateTime>{};
        for (final h in existing.history) {
          final t = h.times.lastModificationTime.get();
          if (t != null) existingHistoryTimes.add(t);
        }
        for (final srcH in src.history) {
          final t = srcH.times.lastModificationTime.get();
          if (t != null && !existingHistoryTimes.contains(t)) {
            existingHistoryTimes.add(t);
            existing.history.add(
              srcH.cloneInto(
                existing.parent ?? targetFile.body.rootGroup,
                toHistoryEntry: true,
              ),
            );
          }
        }

        updatedCount++;
      } else {
        // New entry: map folder hierarchy and clone intact
        final resolvedBaseGroup = targetGroup ?? targetFile.body.rootGroup;
        final targetFolder = _findOrCreateTargetGroup(
          src.parent,
          sourceFile,
          targetFile,
          groupCache,
          baseGroup: resolvedBaseGroup,
        );

        final cloned = _cloneEntryWithHistory(src, targetFolder);
        if (unavailableUuids.contains(src.uuid)) {
          // The source UUID already belongs to an entry in the target's
          // Recycle Bin or to a deletion tombstone. Keeping it would either
          // create two entries with one UUID, or let the next sync merge
          // apply the old tombstone and delete the freshly imported entry
          // again. The import is a deliberate "add", so give it a new
          // identity instead.
          final freshUuid = KdbxUuid.random();
          cloned.forceSetUuid(freshUuid);
          for (final revision in cloned.history) {
            revision.forceSetUuid(freshUuid);
          }
        }
        if (src.customIcon != null) {
          final custom = src.customIcon!;
          if (!targetFile.body.meta.customIcons.containsKey(custom.uuid)) {
            targetFile.body.meta.addCustomIcon(
              KdbxCustomIcon(uuid: custom.uuid, data: custom.data),
            );
          }
          cloned.customIcon =
              targetFile.body.meta.customIcons[custom.uuid] ?? custom;
        }
        targetEntriesByUuid[cloned.uuid] = cloned;
        final fp = _entryFingerprint(cloned);
        if (fp.isNotEmpty) {
          targetEntriesByFingerprint[fp] = cloned;
        }

        addedCount++;
      }
    }

    return KeyNestImportExportResult(
      success: true,
      count: addedCount + updatedCount,
      message:
          'Successfully merged KDBX: $addedCount new entries added, $updatedCount entries updated.',
    );
  }

  /// Keeps the current state of [entry] in its history before it is changed.
  ///
  /// The kdbx package does that itself for the first change after a save.
  /// Adding another copy then would store the same revision twice and push
  /// older ones out of the limited history.
  static void _archiveBeforeChange(KdbxEntry entry) {
    if (!entry.isDirty) {
      return;
    }
    entry.history.add(
      entry.cloneInto(
        entry.parent ?? entry.file.body.rootGroup,
        toHistoryEntry: true,
      ),
    );
  }

  static bool _areEntriesIdentical(KdbxEntry a, KdbxEntry b) {
    final keysA = a.stringEntries.map((e) => e.key).toSet();
    final keysB = b.stringEntries.map((e) => e.key).toSet();
    if (keysA.length != keysB.length || !keysA.containsAll(keysB)) return false;

    for (final key in keysA) {
      final valA = a.getString(key)?.getText();
      final valB = b.getString(key)?.getText();
      if (valA != valB) return false;
    }
    return true;
  }

  static String _entryFingerprint(KdbxEntry e) {
    final t =
        e.getString(KdbxKeyCommon.TITLE)?.getText()?.trim().toLowerCase() ?? '';
    final u =
        e.getString(KdbxKeyCommon.USER_NAME)?.getText()?.trim().toLowerCase() ??
        '';
    final url =
        e.getString(KdbxKeyCommon.URL)?.getText()?.trim().toLowerCase() ?? '';
    final type =
        e
            .getString(KdbxKey('KeyNest_ItemType'))
            ?.getText()
            ?.trim()
            .toLowerCase() ??
        e.getString(KdbxKey('ItemCategory'))?.getText()?.trim().toLowerCase() ??
        '';

    // Prevent silent collisions on low-entropy titles (e.g. "Card", "Note", "Untitled")
    // If username and URL are both empty, only match if high-entropy distinct fields exist
    if (t.isNotEmpty && (u.isNotEmpty || url.isNotEmpty)) {
      return '$type\x00$t\x00$u\x00$url';
    } else if (u.isNotEmpty && url.isNotEmpty) {
      return '$type\x00\x00$u\x00$url';
    }

    // For payment cards, match if title and last 4 digits of card number match
    final cardNum =
        e
            .getString(KdbxKeyCommon.PASSWORD)
            ?.getText()
            ?.replaceAll(RegExp(r'\s+'), '') ??
        '';
    if ((type == 'card' || type == 'credit card') &&
        t.isNotEmpty &&
        cardNum.length >= 4) {
      final last4 = cardNum.substring(cardNum.length - 4);
      return 'card\x00$t\x00$last4';
    }

    // Never match purely by Title if credentials or identifiers are missing
    return '';
  }

  static bool _isDescendantOf(KdbxEntry entry, KdbxGroup ancestor) {
    KdbxGroup? current = entry.parent;
    while (current != null) {
      if (current.uuid == ancestor.uuid) return true;
      current = current.parent;
    }
    return false;
  }

  static List<String> _groupPath(KdbxGroup? group, KdbxGroup root) {
    final path = <String>[];
    KdbxGroup? current = group;
    while (current != null && current.uuid != root.uuid) {
      final name = current.name.get();
      if (name != null && name.isNotEmpty) {
        path.insert(0, name);
      }
      current = current.parent;
    }
    return path;
  }

  static KdbxGroup _findOrCreateTargetGroup(
    KdbxGroup? srcGroup,
    KdbxFile sourceFile,
    KdbxFile targetFile,
    Map<KdbxUuid, KdbxGroup> cache, {
    KdbxGroup? baseGroup,
  }) {
    final root = baseGroup ?? targetFile.body.rootGroup;
    if (srcGroup == null || srcGroup.uuid == sourceFile.body.rootGroup.uuid) {
      return root;
    }
    if (cache.containsKey(srcGroup.uuid)) {
      return cache[srcGroup.uuid]!;
    }
    final path = _groupPath(srcGroup, sourceFile.body.rootGroup);
    KdbxGroup current = root;
    for (final segment in path) {
      KdbxGroup? child;
      for (final g in current.groups) {
        if (g.name.get() == segment) {
          child = g;
          break;
        }
      }
      if (child == null) {
        child = targetFile.createGroup(parent: current, name: segment);
        if (current.uuid == srcGroup.parent?.uuid) {
          child.icon.set(srcGroup.icon.get() ?? KdbxIcon.Folder);
        }
      }
      current = child;
    }
    cache[srcGroup.uuid] = current;
    return current;
  }

  /// Parses CSV text and returns raw row data with properly parsed quotes,
  /// delimiters, and newlines. The delimiter (comma, semicolon, tab or pipe)
  /// is detected from the header row unless [delimiter] is given.
  ///
  /// Throws a [FormatException] if a quoted field is never closed, instead of
  /// silently folding the remainder of the file into a single value.
  static List<List<String>> parseCsv(String text, {String? delimiter}) =>
      _parseCsv(text, delimiter: delimiter);

  /// Decodes the bytes of a text file selected for import.
  ///
  /// Handles UTF-8 (with or without BOM) and UTF-16 with BOM (Excel's
  /// "Unicode text"), and falls back to Windows-1252 for legacy exports that
  /// are not valid UTF-8, rather than failing the whole import.
  static String decodeImportText(Uint8List bytes) {
    if (bytes.length >= 2) {
      final littleEndian = bytes[0] == 0xFF && bytes[1] == 0xFE;
      final bigEndian = bytes[0] == 0xFE && bytes[1] == 0xFF;
      if (littleEndian || bigEndian) {
        final units = Uint16List((bytes.length - 2) ~/ 2);
        for (int i = 0; i < units.length; i++) {
          final a = bytes[2 + i * 2];
          final b = bytes[3 + i * 2];
          units[i] = littleEndian ? (a | (b << 8)) : ((a << 8) | b);
        }
        return String.fromCharCodes(units);
      }
    }
    try {
      final text = utf8.decode(bytes);
      return text.startsWith('\uFEFF') ? text.substring(1) : text;
    } on FormatException {
      final units = Uint16List(bytes.length);
      for (int i = 0; i < bytes.length; i++) {
        final b = bytes[i];
        units[i] = (b >= 0x80 && b <= 0x9F) ? _windows1252High[b - 0x80] : b;
      }
      return String.fromCharCodes(units);
    }
  }

  /// Windows-1252 code points for bytes 0x80-0x9F (undefined bytes map to
  /// the corresponding C1 control, as browsers do).
  static const List<int> _windows1252High = [
    0x20AC, 0x0081, 0x201A, 0x0192, 0x201E, 0x2026, 0x2020, 0x2021, //
    0x02C6, 0x2030, 0x0160, 0x2039, 0x0152, 0x008D, 0x017D, 0x008F, //
    0x0090, 0x2018, 0x2019, 0x201C, 0x201D, 0x2022, 0x2013, 0x2014, //
    0x02DC, 0x2122, 0x0161, 0x203A, 0x0153, 0x009D, 0x017E, 0x0178, //
  ];

  /// Parses CSV text asynchronously in a background isolate for larger files (>= 8192 chars)
  /// to ensure the main UI isolate does not drop frames.
  static Future<List<List<String>>> parseCsvAsync(String text) async {
    if (text.length < 8192) {
      return _parseCsv(text);
    }
    return await Isolate.run(() => _parseCsv(text));
  }

  /// Imports CSV rows using the specified column mappings.
  /// Mappings are strictly enforced: manual user mapping takes absolute precedence.
  static Future<KeyNestImportExportResult> importMappedCsv({
    required KdbxBloc kdbxBloc,
    required KdbxFile targetFile,
    KdbxGroup? targetGroup,
    required List<List<String>> rows,
    required List<KeyNestColumnMapping> mappings,
    KeyNestImportDuplicateStrategy duplicateStrategy =
        KeyNestImportDuplicateStrategy.skip,
  }) async {
    final newlyCreatedEntries = <KdbxEntry>[];
    final updatedSnapshots = <_EntrySnapshot>[];
    try {
      if (rows.length < 2) {
        return const KeyNestImportExportResult(
          success: false,
          message: 'CSV file is empty or does not have headers.',
        );
      }

      final dataRows = rows.sublist(1);

      // KeyNest's own CSV export prefixes spreadsheet-formula-looking values
      // of non-secret columns with an apostrophe (see [_escapeCsv]); undo
      // that here so an export -> import round trip is lossless.
      final headerNames = rows.first.map((h) => h.trim()).toSet();
      final isKeyNestExport =
          headerNames.contains('RecordType') &&
          headerNames.contains('CustomFields') &&
          headerNames.contains('CardNumber');

      // Pre-resolve column indices for mapped standard fields
      final colTitle = mappings
          .firstWhereOrNull((m) => m.isStandard(KeyNestStandardField.title))
          ?.sourceColumnIndex;
      final colUser = mappings
          .firstWhereOrNull((m) => m.isStandard(KeyNestStandardField.username))
          ?.sourceColumnIndex;
      final colEmail = mappings
          .firstWhereOrNull((m) => m.isStandard(KeyNestStandardField.email))
          ?.sourceColumnIndex;
      final colPass = mappings
          .firstWhereOrNull((m) => m.isStandard(KeyNestStandardField.password))
          ?.sourceColumnIndex;
      final colUrl = mappings
          .firstWhereOrNull((m) => m.isStandard(KeyNestStandardField.website))
          ?.sourceColumnIndex;
      final colNotes = mappings
          .firstWhereOrNull((m) => m.isStandard(KeyNestStandardField.notes))
          ?.sourceColumnIndex;
      final colTotp = mappings
          .firstWhereOrNull((m) => m.isStandard(KeyNestStandardField.totp))
          ?.sourceColumnIndex;
      final categoryMapping = mappings.firstWhereOrNull(
        (m) => m.isStandard(KeyNestStandardField.category),
      );
      final colCategory = categoryMapping?.sourceColumnIndex;
      final categorySourceLower =
          categoryMapping?.sourceColumnName
              .trim()
              .toLowerCase()
              .replaceAll(RegExp(r'[\s_\-]+'), '') ??
          '';
      final isCategoryActuallyFolder =
          categorySourceLower == 'folder' ||
          categorySourceLower == 'group' ||
          categorySourceLower == 'grouping';
      final colCardholder = mappings
          .firstWhereOrNull(
            (m) => m.isStandard(KeyNestStandardField.cardholder),
          )
          ?.sourceColumnIndex;
      final colCardNumber = mappings
          .firstWhereOrNull(
            (m) => m.isStandard(KeyNestStandardField.cardNumber),
          )
          ?.sourceColumnIndex;
      final colExpiry = mappings
          .firstWhereOrNull((m) => m.isStandard(KeyNestStandardField.expiry))
          ?.sourceColumnIndex;
      final colCvv = mappings
          .firstWhereOrNull((m) => m.isStandard(KeyNestStandardField.cvv))
          ?.sourceColumnIndex;
      final colPin = mappings
          .firstWhereOrNull((m) => m.isStandard(KeyNestStandardField.pin))
          ?.sourceColumnIndex;
      final colTags = mappings
          .firstWhereOrNull((m) => m.isStandard(KeyNestStandardField.tags))
          ?.sourceColumnIndex;

      // Detect dedicated Folder / Type / CustomFields columns (e.g. from KeyNest CSV export)
      final folderCustomMapping = mappings.firstWhereOrNull(
        (m) =>
            m.destinationType == KeyNestMappingDestinationType.customField &&
            (m.customFieldName ?? m.sourceColumnName).trim().toLowerCase() ==
                'folder',
      );
      final typeCustomMapping = mappings.firstWhereOrNull(
        (m) =>
            m.destinationType == KeyNestMappingDestinationType.customField &&
            const {
              'type',
              'itemtype',
              'keynest_itemtype',
            }.contains(
              (m.customFieldName ?? m.sourceColumnName).trim().toLowerCase(),
            ),
      );
      final jsonCustomFieldsMapping = mappings.firstWhereOrNull(
        (m) =>
            m.destinationType == KeyNestMappingDestinationType.customField &&
            (m.customFieldName ?? m.sourceColumnName).trim().toLowerCase() ==
                'customfields',
      );

      // Extract custom field mappings (excluding structural columns handled natively)
      final excludedCustomIndices = <int>{
        if (folderCustomMapping != null) folderCustomMapping.sourceColumnIndex,
        if (typeCustomMapping != null) typeCustomMapping.sourceColumnIndex,
        if (jsonCustomFieldsMapping != null)
          jsonCustomFieldsMapping.sourceColumnIndex,
      };
      final customMappings = mappings
          .where(
            (m) =>
                m.destinationType ==
                    KeyNestMappingDestinationType.customField &&
                !excludedCustomIndices.contains(m.sourceColumnIndex) &&
                m.customFieldName != null &&
                m.customFieldName!.trim().isNotEmpty,
          )
          .toList();

      // Pre-index existing entries for fast O(1) duplicate checks
      // (Trashed entries are excluded: matching one would skip the import of
      // a live item, or "update" an entry the user cannot see.)
      final existingEntries = targetFile.body.rootGroup
          .getAllEntries()
          .where((e) => !KeyNestItemTypeHelper.isEntryInTrash(e))
          .toList();
      final titleUserIndex = <String, List<KdbxEntry>>{};
      // Entries created or updated by this import run. A later row must never
      // overwrite one of them: two rows of one file are two items.
      final touchedEntries = Set<KdbxEntry>.identity();
      final urlIndex = <String, List<KdbxEntry>>{};

      for (final existing in existingEntries) {
        final t = KeyNestDuplicateDetector.normalize(
          existing.getString(KdbxKeyCommon.TITLE)?.getText(),
        );
        final u = KeyNestDuplicateDetector.normalize(
          existing.getString(KdbxKeyCommon.USER_NAME)?.getText(),
        );
        final em = KeyNestDuplicateDetector.normalize(
          existing.getString(KdbxKey('Email'))?.getText(),
        );
        final chosenUser = u.isNotEmpty ? u : em;
        if (t.isNotEmpty) {
          (titleUserIndex['$t|$chosenUser'] ??= []).add(existing);
        }
        final urlStr = KeyNestDuplicateDetector.normalizeUrl(
          existing.getString(KdbxKeyCommon.URL)?.getText(),
        );
        if (urlStr.isNotEmpty) {
          (urlIndex[urlStr] ??= []).add(existing);
        }
      }

      int addedCount = 0;
      int updatedCount = 0;
      int skippedCount = 0;

      for (int r = 0; r < dataRows.length; r++) {
        final row = dataRows[r];
        if (row.isEmpty) continue;

        if (r > 0 && r % 100 == 0) {
          await Future<void>.delayed(Duration.zero);
        }

        String getRawField(int? idx) =>
            (idx != null && idx >= 0 && idx < row.length) ? row[idx] : '';

        // Secret columns are exported verbatim, so they are never unguarded.
        String getField(int? idx, {bool secret = false}) {
          final value = getRawField(idx).trim();
          return (isKeyNestExport && !secret)
              ? _stripFormulaGuard(value)
              : value;
        }

        // The password is taken verbatim: trimming it silently changed
        // passwords that legitimately start or end with whitespace.
        final rawPass = getRawField(colPass);
        final pass = rawPass.trim().isEmpty ? '' : rawPass;

        final title = getField(colTitle);
        final user = getField(colUser);
        final email = getField(colEmail);
        final url = getField(colUrl);
        final notes = getField(colNotes);
        final totp = getField(colTotp, secret: true);
        final category = getField(colCategory);
        final cardholder = getField(colCardholder);
        final cardNumber = getField(colCardNumber, secret: true);
        final expiry = getField(colExpiry);
        final cvv = getField(colCvv, secret: true);
        final pin = getField(colPin, secret: true);
        final tags = getField(colTags);

        final folderPathRaw = folderCustomMapping != null
            ? getField(folderCustomMapping.sourceColumnIndex)
            : (isCategoryActuallyFolder ? category : '');
        final explicitItemType = typeCustomMapping != null
            ? getField(typeCustomMapping.sourceColumnIndex)
            : '';
        final rawJsonCustomFields = jsonCustomFieldsMapping != null
            ? getField(jsonCustomFieldsMapping.sourceColumnIndex)
            : '';
        final effectiveCategory = isCategoryActuallyFolder ? '' : category;

        // Check if row has any non-empty data across standard and custom fields
        final hasCustomData =
            rawJsonCustomFields.isNotEmpty ||
            customMappings.any(
              (cm) => getField(cm.sourceColumnIndex).isNotEmpty,
            );
        if (title.isEmpty &&
            user.isEmpty &&
            email.isEmpty &&
            pass.isEmpty &&
            url.isEmpty &&
            cardholder.isEmpty &&
            cardNumber.isEmpty &&
            totp.isEmpty &&
            notes.isEmpty &&
            !hasCustomData) {
          skippedCount++;
          continue;
        }

        final itemTitle = title.isNotEmpty
            ? title
            : (url.isNotEmpty ? url : 'Imported Item');

        final baseDestination = targetGroup ?? targetFile.body.rootGroup;
        final resolvedFolder = folderPathRaw.isNotEmpty
            ? _resolveOrCreateFolderPath(
                targetFile,
                baseDestination,
                folderPathRaw,
              )
            : baseDestination;

        void applyCsvFieldsToEntry(KdbxEntry entry) {
          if (itemTitle.isNotEmpty) {
            entry.setString(KdbxKeyCommon.TITLE, PlainValue(itemTitle));
          }
          if (explicitItemType.isNotEmpty) {
            entry.setString(
              KdbxKey(KeyNestItemTypeHelper.itemTypeKey),
              PlainValue(explicitItemType),
            );
          } else if (cardNumber.isNotEmpty || cardholder.isNotEmpty) {
            KeyNestItemTypeHelper.setItemType(entry, KeyNestItemType.card);
          }
          if (user.isNotEmpty) {
            entry.setString(KdbxKeyCommon.USER_NAME, PlainValue(user));
          }
          if (email.isNotEmpty) {
            entry.setString(KdbxKey('Email'), PlainValue(email));
          }
          if (pass.isNotEmpty) {
            entry.setString(
              KdbxKeyCommon.PASSWORD,
              ProtectedValue.fromString(pass),
            );
          } else if (cardNumber.isNotEmpty) {
            entry.setString(
              KdbxKeyCommon.PASSWORD,
              ProtectedValue.fromString(cardNumber),
            );
          }
          if (url.isNotEmpty) {
            entry.setString(KdbxKeyCommon.URL, PlainValue(url));
          }
          if (notes.isNotEmpty) {
            entry.setString(KdbxKey('Notes'), PlainValue(notes));
          }
          if (effectiveCategory.isNotEmpty) {
            entry.setString(
              KdbxKey('ItemCategory'),
              PlainValue(effectiveCategory),
            );
          }
          if (totp.isNotEmpty) {
            entry.setString(
              KdbxKey('OTPAuth'),
              ProtectedValue.fromString(totp),
            );
          }
          if (cardholder.isNotEmpty) {
            entry.setString(KdbxKey('Cardholder'), PlainValue(cardholder));
          }
          if (cardNumber.isNotEmpty) {
            entry.setString(
              KdbxKey('CardNumber'),
              ProtectedValue.fromString(cardNumber),
            );
          }
          if (expiry.isNotEmpty) {
            entry.setString(KdbxKey('Expiry'), PlainValue(expiry));
          }
          if (cvv.isNotEmpty) {
            entry.setString(KdbxKey('CVV'), ProtectedValue.fromString(cvv));
          }
          if (pin.isNotEmpty) {
            entry.setString(KdbxKey('PIN'), ProtectedValue.fromString(pin));
          }
          if (tags.isNotEmpty) {
            entry.setString(KdbxKey('Tags'), PlainValue(tags));
          }
          for (final cm in customMappings) {
            final val = getField(cm.sourceColumnIndex);
            if (val.isNotEmpty) {
              final fieldName = cm.customFieldName!.trim();
              final sensitive = KeyNestItemTypeHelper.isSensitiveFieldKey(
                fieldName,
              );
              entry.setString(
                KdbxKey(fieldName),
                sensitive ? ProtectedValue.fromString(val) : PlainValue(val),
              );
            }
          }
          if (rawJsonCustomFields.isNotEmpty) {
            try {
              final decodedExtra = jsonDecode(rawJsonCustomFields);
              if (decodedExtra is Map) {
                for (final kv in decodedExtra.entries) {
                  final k = kv.key.toString().trim();
                  final v = kv.value?.toString() ?? '';
                  if (k.isNotEmpty && v.isNotEmpty) {
                    final sensitive = KeyNestItemTypeHelper.isSensitiveFieldKey(
                      k,
                    );
                    entry.setString(
                      KdbxKey(k),
                      sensitive ? ProtectedValue.fromString(v) : PlainValue(v),
                    );
                  }
                }
              }
            } catch (_) {}
          }
          KeyNestItemTypeHelper.upgradeEntrySensitiveFields(entry);
        }

        // Check for duplicates
        final normT = KeyNestDuplicateDetector.normalize(itemTitle);
        final normU = KeyNestDuplicateDetector.normalize(
          user.isNotEmpty ? user : email,
        );
        final indexKey = '$normT|$normU';

        if (duplicateStrategy != KeyNestImportDuplicateStrategy.keepBoth) {
          final normUrl = KeyNestDuplicateDetector.normalizeUrl(url);

          var candidates = titleUserIndex[indexKey] ?? const <KdbxEntry>[];
          if (candidates.isEmpty &&
              normUrl.isNotEmpty &&
              urlIndex.containsKey(normUrl)) {
            candidates = [
              for (final cand in urlIndex[normUrl]!)
                if (KeyNestDuplicateDetector.normalize(
                      cand.getString(KdbxKeyCommon.TITLE)?.getText(),
                    ) ==
                    normT)
                  cand,
            ];
          }

          if (candidates.isNotEmpty) {
            // Same title + username only identifies *which* entry a row
            // refers to. The row is a true duplicate (safe to drop) only if
            // its secret and other identifying data match as well; otherwise
            // dropping it would silently lose a changed password or a second
            // account.
            final exact = candidates.firstWhereOrNull(
              (cand) => _csvRowMatchesEntry(
                cand,
                secret: pass.isNotEmpty ? pass : cardNumber,
                normalizedUrl: normUrl,
                notes: notes,
                totp: totp,
              ),
            );
            // A row without title and URL only carries the generic fallback
            // title, which is no identity to update another entry by.
            final hasOwnIdentity = title.isNotEmpty || url.isNotEmpty;

            if (duplicateStrategy == KeyNestImportDuplicateStrategy.skip) {
              if (exact != null) {
                skippedCount++;
                continue;
              }
            } else if (duplicateStrategy ==
                KeyNestImportDuplicateStrategy.update) {
              final existing = exact ?? candidates.first;
              if (!hasOwnIdentity || touchedEntries.contains(existing)) {
                if (exact != null) {
                  skippedCount++;
                  continue;
                }
                // Distinct item: fall through and add it as a new entry.
              } else {
                updatedSnapshots.add(_EntrySnapshot(existing));
                touchedEntries.add(existing);
                _archiveBeforeChange(existing);
                if (folderPathRaw.isNotEmpty &&
                    existing.parent != resolvedFolder) {
                  targetFile.move(existing, resolvedFolder);
                }
                applyCsvFieldsToEntry(existing);
                existing.times.lastModificationTime.set(DateTime.now().toUtc());
                updatedCount++;
                continue;
              }
            }
          }
        }

        final newEntry = kdbxBloc.createEntry(
          file: targetFile,
          group: resolvedFolder,
        );
        newlyCreatedEntries.add(newEntry);
        touchedEntries.add(newEntry);
        applyCsvFieldsToEntry(newEntry);

        if (normT.isNotEmpty) {
          (titleUserIndex[indexKey] ??= []).add(newEntry);
        }

        addedCount++;
      }

      await kdbxBloc.saveFile(targetFile);

      final totalProcessed = addedCount + updatedCount;
      final msgParts = <String>[];
      if (addedCount > 0) msgParts.add('$addedCount added');
      if (updatedCount > 0) msgParts.add('$updatedCount updated');
      if (skippedCount > 0) msgParts.add('$skippedCount duplicates skipped');

      return KeyNestImportExportResult(
        success: true,
        count: totalProcessed,
        addedCount: addedCount,
        updatedCount: updatedCount,
        skippedCount: skippedCount,
        message: 'CSV Import complete: ${msgParts.join(', ')}.',
      );
    } catch (e, st) {
      _logger.severe('Failed to parse or save CSV', e, st);
      _rollbackImport(targetFile, newlyCreatedEntries, updatedSnapshots);
      return KeyNestImportExportResult(
        success: false,
        message: 'Failed to import CSV: $e',
      );
    }
  }

  /// Parses and imports CSV data from Bitwarden, LastPass, or standard CSV format.
  /// Uses automatic column detection to map recognized headers.
  static Future<KeyNestImportExportResult> importCsvText({
    required KdbxBloc kdbxBloc,
    required KdbxFile targetFile,
    KdbxGroup? targetGroup,
    required String csvText,
    KeyNestImportDuplicateStrategy duplicateStrategy =
        KeyNestImportDuplicateStrategy.skip,
  }) async {
    final List<List<String>> rows;
    try {
      rows = _parseCsv(csvText);
    } on FormatException catch (e) {
      return KeyNestImportExportResult(
        success: false,
        message: 'Failed to import CSV: ${e.message}',
      );
    }
    if (rows.length < 2) {
      return const KeyNestImportExportResult(
        success: false,
        message: 'CSV file is empty or does not have headers.',
      );
    }
    final mappings = KeyNestCsvMappingHelper.autoDetectMappings(rows.first);
    return importMappedCsv(
      kdbxBloc: kdbxBloc,
      targetFile: targetFile,
      targetGroup: targetGroup,
      rows: rows,
      mappings: mappings,
      duplicateStrategy: duplicateStrategy,
    );
  }

  /// Parses and imports JSON data exported from KeyNest or Bitwarden.
  static Future<KeyNestImportExportResult> importJsonText({
    required KdbxBloc kdbxBloc,
    required KdbxFile targetFile,
    KdbxGroup? targetGroup,
    required String jsonText,
    KeyNestImportDuplicateStrategy duplicateStrategy =
        KeyNestImportDuplicateStrategy.skip,
  }) async {
    final newlyCreatedEntries = <KdbxEntry>[];
    final updatedSnapshots = <_EntrySnapshot>[];
    try {
      final decoded = json.decode(jsonText);
      List<dynamic> itemsList = [];
      final folderNames = <String, String>{};
      if (decoded is List) {
        itemsList = decoded;
      } else if (decoded is Map<String, dynamic>) {
        folderNames.addAll(_bitwardenFolderNames(decoded));
        if (decoded['items'] is List) {
          itemsList = decoded['items'] as List;
        } else if (decoded['encrypted'] == true) {
          return const KeyNestImportExportResult(
            success: false,
            message:
                'Encrypted JSON exports cannot be imported directly without their encryption key.',
          );
        }
      }

      if (itemsList.isEmpty) {
        return const KeyNestImportExportResult(
          success: false,
          message: 'No valid credential items found in JSON.',
        );
      }

      int addedCount = 0;
      int updatedCount = 0;
      int skippedCount = 0;

      // Built once: looking every item up with a full vault walk made large
      // imports quadratic and blocked the UI isolate.
      final credentialIndex = KeyNestCredentialIndex.fromFile(targetFile);

      for (int itemIndex = 0; itemIndex < itemsList.length; itemIndex++) {
        final raw = itemsList[itemIndex];
        if (raw is! Map<String, dynamic>) continue;

        if (itemIndex > 0 && itemIndex % 100 == 0) {
          await Future<void>.delayed(Duration.zero);
        }

        String title = '';
        String user = '';
        String pass = '';
        String url = '';
        String notes = '';
        String category = '';
        String totp = '';
        String rawFolder = '';
        String cardholder = raw['cardholder']?.toString().trim() ?? '';
        String cardNumber = raw['cardNumber']?.toString().trim() ?? '';
        String expiry = raw['expiry']?.toString().trim() ?? '';
        String cvv = raw['cvv']?.toString().trim() ?? '';
        final pin = raw['pin']?.toString().trim() ?? '';
        String network = raw['network']?.toString().trim() ?? '';
        final recordType = raw['recordType']?.toString().trim() ?? '';
        String itemType =
            raw['type']?.toString().trim() ??
            raw['itemType']?.toString().trim() ??
            '';

        if (raw.containsKey('title') ||
            raw.containsKey('username') ||
            raw.containsKey('cardNumber') ||
            raw.containsKey('cardholder') ||
            raw.containsKey('recordType')) {
          title = raw['title']?.toString().trim() ?? '';
          user = raw['username']?.toString().trim() ?? '';
          pass = raw['password']?.toString() ?? '';
          url = raw['url']?.toString().trim() ?? '';
          notes = raw['notes']?.toString().trim() ?? '';
          category = raw['category']?.toString().trim() ?? '';
          totp = raw['totp']?.toString().trim() ?? '';
          rawFolder = raw['folder']?.toString().trim() ?? '';
        } else {
          // Bitwarden JSON structure
          title = raw['name']?.toString().trim() ?? '';
          notes = raw['notes']?.toString().trim() ?? '';
          rawFolder = raw['folder']?.toString().trim() ?? '';
          if (rawFolder.isEmpty) {
            rawFolder = _bitwardenFolderOf(raw, folderNames);
          }
          final bwType = raw['type'];
          if (bwType is int) {
            if (bwType == 2) {
              itemType = KeyNestItemType.note.name;
            } else if (bwType == 3) {
              itemType = KeyNestItemType.card.name;
            } else if (bwType == 4) {
              itemType = KeyNestItemType.record.name;
            } else {
              itemType = KeyNestItemType.login.name;
            }
          }
          if (raw['login'] is Map) {
            final login = raw['login'] as Map;
            user = login['username']?.toString().trim() ?? '';
            pass = login['password']?.toString() ?? '';
            totp = login['totp']?.toString().trim() ?? '';
            if (login['uris'] is List && (login['uris'] as List).isNotEmpty) {
              final firstUri = (login['uris'] as List).first;
              if (firstUri is Map) {
                url = firstUri['uri']?.toString().trim() ?? '';
              } else if (firstUri is String) {
                url = firstUri.trim();
              }
            }
          }
          if (raw['card'] is Map) {
            final card = raw['card'] as Map;
            cardholder = card['cardholderName']?.toString().trim() ?? cardholder;
            cardNumber = card['number']?.toString().trim() ?? cardNumber;
            final expMonth = card['expMonth']?.toString().trim() ?? '';
            final expYear = card['expYear']?.toString().trim() ?? '';
            if (expiry.isEmpty && (expMonth.isNotEmpty || expYear.isNotEmpty)) {
              final shortYear = expYear.length == 4
                  ? expYear.substring(2)
                  : expYear;
              expiry = '${expMonth.padLeft(2, '0')}/$shortYear';
            }
            cvv = card['code']?.toString().trim() ?? cvv;
            network = card['brand']?.toString().trim() ?? network;
          }
        }

        final hasExtraFields =
            (raw['fields'] is Map && (raw['fields'] as Map).isNotEmpty) ||
            (raw['fields'] is List && (raw['fields'] as List).isNotEmpty);

        if (title.isEmpty &&
            user.isEmpty &&
            pass.isEmpty &&
            url.isEmpty &&
            notes.isEmpty &&
            totp.isEmpty &&
            cardholder.isEmpty &&
            cardNumber.isEmpty &&
            !hasExtraFields) {
          continue;
        }

        final itemTitle = title.isNotEmpty
            ? title
            : (url.isNotEmpty ? url : 'Imported Item');

        void applyJsonFieldsToEntry(KdbxEntry entry) {
          if (itemTitle.isNotEmpty) {
            entry.setString(KdbxKeyCommon.TITLE, PlainValue(itemTitle));
          }
          if (itemType.isNotEmpty) {
            entry.setString(
              KdbxKey(KeyNestItemTypeHelper.itemTypeKey),
              PlainValue(itemType),
            );
          } else if (cardNumber.isNotEmpty || cardholder.isNotEmpty) {
            KeyNestItemTypeHelper.setItemType(entry, KeyNestItemType.card);
          }
          if (user.isNotEmpty) {
            entry.setString(KdbxKeyCommon.USER_NAME, PlainValue(user));
          }
          if (pass.isNotEmpty) {
            entry.setString(
              KdbxKeyCommon.PASSWORD,
              ProtectedValue.fromString(pass),
            );
          } else if (cardNumber.isNotEmpty) {
            entry.setString(
              KdbxKeyCommon.PASSWORD,
              ProtectedValue.fromString(cardNumber),
            );
          }
          if (url.isNotEmpty) {
            entry.setString(KdbxKeyCommon.URL, PlainValue(url));
          }
          if (notes.isNotEmpty) {
            entry.setString(KdbxKey('Notes'), PlainValue(notes));
          }
          if (category.isNotEmpty) {
            entry.setString(KdbxKey('ItemCategory'), PlainValue(category));
          }
          if (totp.isNotEmpty) {
            entry.setString(
              KdbxKey('OTPAuth'),
              ProtectedValue.fromString(totp),
            );
          }
          if (cardholder.isNotEmpty) {
            entry.setString(KdbxKey('Cardholder'), PlainValue(cardholder));
          }
          if (cardNumber.isNotEmpty) {
            entry.setString(
              KdbxKey('CardNumber'),
              ProtectedValue.fromString(cardNumber),
            );
          }
          if (expiry.isNotEmpty) {
            entry.setString(KdbxKey('Expiry'), PlainValue(expiry));
          }
          if (cvv.isNotEmpty) {
            entry.setString(KdbxKey('CVV'), ProtectedValue.fromString(cvv));
          }
          if (pin.isNotEmpty) {
            entry.setString(KdbxKey('PIN'), ProtectedValue.fromString(pin));
          }
          if (network.isNotEmpty) {
            entry.setString(KdbxKey('Network'), PlainValue(network));
          }
          if (recordType.isNotEmpty) {
            entry.setString(KdbxKey('RecordType'), PlainValue(recordType));
          }

          const standardJsonKeys = {
            'Title',
            'UserName',
            'Password',
            'URL',
            'Notes',
            'ItemCategory',
            'OTPAuth',
            'TOTP',
            'Cardholder',
            'CardNumber',
            'Expiry',
            'CVV',
            'PIN',
            'Network',
            'RecordType',
            'ItemType',
            'KeyNest_ItemType',
            'KeyNest.ItemType',
            'KeyNest_Category',
          };

          if (raw['fields'] is Map) {
            final fields = raw['fields'] as Map;
            for (final f in fields.entries) {
              final k = f.key.toString().trim();
              final v = f.value?.toString() ?? '';
              if (k.isNotEmpty &&
                  !standardJsonKeys.contains(k) &&
                  v.isNotEmpty) {
                final sensitive = KeyNestItemTypeHelper.isSensitiveFieldKey(k);
                entry.setString(
                  KdbxKey(k),
                  sensitive ? ProtectedValue.fromString(v) : PlainValue(v),
                );
              }
            }
          } else if (raw['fields'] is List) {
            for (final f in raw['fields'] as List) {
              if (f is Map) {
                final k = f['name']?.toString().trim() ?? '';
                final v = f['value']?.toString() ?? '';
                final bwFieldType = f['type'];
                if (k.isNotEmpty &&
                    !standardJsonKeys.contains(k) &&
                    v.isNotEmpty) {
                  final sensitive =
                      bwFieldType == 1 ||
                      KeyNestItemTypeHelper.isSensitiveFieldKey(k);
                  entry.setString(
                    KdbxKey(k),
                    sensitive ? ProtectedValue.fromString(v) : PlainValue(v),
                  );
                }
              }
            }
          }

          KeyNestItemTypeHelper.upgradeEntrySensitiveFields(entry);
        }

        if (duplicateStrategy != KeyNestImportDuplicateStrategy.keepBoth) {
          final matches = credentialIndex.findMatches(
            title: itemTitle,
            username: user,
            url: url,
            password: pass.isNotEmpty ? pass : cardNumber,
          );

          if (matches.isNotEmpty) {
            if (duplicateStrategy == KeyNestImportDuplicateStrategy.skip) {
              skippedCount++;
              continue;
            } else if (duplicateStrategy ==
                KeyNestImportDuplicateStrategy.update) {
              final existing = matches.first.existingEntry;
              updatedSnapshots.add(_EntrySnapshot(existing));
              _archiveBeforeChange(existing);
              applyJsonFieldsToEntry(existing);
              existing.times.lastModificationTime.set(DateTime.now().toUtc());
              credentialIndex.add(existing);
              updatedCount++;
              continue;
            }
          }
        }

        final baseDestination = targetGroup ?? targetFile.body.rootGroup;
        final destinationFolder = rawFolder.isNotEmpty
            ? _resolveOrCreateFolderPath(targetFile, baseDestination, rawFolder)
            : baseDestination;
        final newEntry = kdbxBloc.createEntry(
          file: targetFile,
          group: destinationFolder,
        );
        newlyCreatedEntries.add(newEntry);
        applyJsonFieldsToEntry(newEntry);
        credentialIndex.add(newEntry);

        addedCount++;
      }

      await kdbxBloc.saveFile(targetFile);

      final totalProcessed = addedCount + updatedCount;
      final msgParts = <String>[];
      if (addedCount > 0) msgParts.add('$addedCount added');
      if (updatedCount > 0) msgParts.add('$updatedCount updated');
      if (skippedCount > 0) msgParts.add('$skippedCount duplicates skipped');

      return KeyNestImportExportResult(
        success: true,
        count: totalProcessed,
        addedCount: addedCount,
        updatedCount: updatedCount,
        skippedCount: skippedCount,
        message: 'JSON Import complete: ${msgParts.join(', ')}.',
      );
    } catch (e, st) {
      _logger.severe('Failed to parse or save JSON', e, st);
      _rollbackImport(targetFile, newlyCreatedEntries, updatedSnapshots);
      return KeyNestImportExportResult(
        success: false,
        message: 'Failed to import JSON: $e',
      );
    }
  }

  /// Names of the folders (personal export) and collections (organization
  /// export) of a Bitwarden JSON file by their id. Items only carry the id.
  static Map<String, String> _bitwardenFolderNames(
    Map<String, dynamic> export,
  ) {
    final names = <String, String>{};
    for (final list in [export['folders'], export['collections']]) {
      if (list is! List) {
        continue;
      }
      for (final folder in list) {
        if (folder is! Map) {
          continue;
        }
        final id = folder['id']?.toString() ?? '';
        final name = folder['name']?.toString().trim() ?? '';
        if (id.isNotEmpty && name.isNotEmpty) {
          names[id] = name;
        }
      }
    }
    return names;
  }

  static String _bitwardenFolderOf(
    Map<String, dynamic> item,
    Map<String, String> names,
  ) {
    final collections = item['collectionIds'];
    // An entry has one folder in KDBX. An item in several collections goes
    // into the first one that has a name.
    final ids = [
      item['folderId'],
      if (collections is List) ...collections,
    ];
    for (final id in ids) {
      final name = names[id?.toString()];
      if (name != null) {
        return name;
      }
    }
    return '';
  }

  static KdbxGroup _resolveOrCreateFolderPath(
    KdbxFile targetFile,
    KdbxGroup baseGroup,
    String rawFolderPath,
  ) {
    final stripped = rawFolderPath
        .trim()
        .replaceFirst(RegExp(r'^\[[^\]]+\]\s*(?:/\s*)?'), '')
        .trim();
    if (stripped.isEmpty) {
      return baseGroup;
    }

    final segments = stripped
        .split('/')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty && s != '.' && s != '..')
        .toList();
    if (segments.isEmpty) {
      return baseGroup;
    }

    var current = baseGroup;
    for (final segment in segments) {
      final lower = segment.toLowerCase();
      KdbxGroup? existingChild;
      for (final g in current.groups) {
        if (KeyNestItemTypeHelper.isTrashOrRecycleBin(g)) {
          continue;
        }
        if ((g.name.get() ?? '').trim().toLowerCase() == lower) {
          existingChild = g;
          break;
        }
      }
      existingChild ??= targetFile.createGroup(parent: current, name: segment);
      current = existingChild;
    }
    return current;
  }

  /// Undoes a failed CSV / JSON import in memory, so that a later save does
  /// not persist a half-applied import: entries created by the run are
  /// removed again and entries it updated get their previous state back.
  static void _rollbackImport(
    KdbxFile targetFile,
    List<KdbxEntry> created,
    List<_EntrySnapshot> updated,
  ) {
    for (final entry in created) {
      try {
        targetFile.deletePermanently(entry);
      } catch (e) {
        _logger.warning('Unable to roll back imported entry', e);
      }
    }
    for (final snapshot in updated.reversed) {
      try {
        snapshot.restore(targetFile);
      } catch (e) {
        _logger.warning('Unable to roll back updated entry', e);
      }
    }
  }

  /// Whether a CSV row that maps to [entry] by title / username carries the
  /// same data, i.e. importing it would add nothing.
  static bool _csvRowMatchesEntry(
    KdbxEntry entry, {
    required String secret,
    required String normalizedUrl,
    required String notes,
    required String totp,
  }) {
    if ((entry.getString(KdbxKeyCommon.PASSWORD)?.getText() ?? '') != secret) {
      return false;
    }
    final entryUrl = KeyNestDuplicateDetector.normalizeUrl(
      entry.getString(KdbxKeyCommon.URL)?.getText(),
    );
    if (normalizedUrl.isNotEmpty &&
        entryUrl.isNotEmpty &&
        entryUrl != normalizedUrl) {
      return false;
    }
    if (notes.isNotEmpty &&
        KeyNestDuplicateDetector.normalizeNotes(
              entry.getString(KdbxKey('Notes'))?.getText(),
            ) !=
            KeyNestDuplicateDetector.normalizeNotes(notes)) {
      return false;
    }
    if (totp.isNotEmpty &&
        (entry.getString(KdbxKey('OTPAuth'))?.getText() ?? '').trim() != totp) {
      return false;
    }
    return true;
  }

  /// Whether a spreadsheet application would interpret [val] as a formula
  /// (CSV injection), or [val] already looks like a guarded value. The latter
  /// keeps guarding reversible: see [_stripFormulaGuard].
  static bool _needsFormulaGuard(String val) {
    if (val.isEmpty) {
      return false;
    }
    if (val.startsWith('\t') || val.startsWith('\r')) {
      return true;
    }
    final trimmedLeft = val.trimLeft();
    if (trimmedLeft.startsWith('=') ||
        trimmedLeft.startsWith('+') ||
        trimmedLeft.startsWith('-') ||
        trimmedLeft.startsWith('@')) {
      return true;
    }
    return val.startsWith("'") && _needsFormulaGuard(val.substring(1));
  }

  /// Exact inverse of the apostrophe guard applied by [_escapeCsv].
  static String _stripFormulaGuard(String val) {
    if (val.length > 1 &&
        val.startsWith("'") &&
        _needsFormulaGuard(val.substring(1))) {
      return val.substring(1);
    }
    return val;
  }

  /// Quotes [val] for CSV output.
  ///
  /// With [guardFormulas], values a spreadsheet would evaluate as a formula
  /// are prefixed with an apostrophe. Secrets (passwords, TOTP seeds, card
  /// numbers, CVV, PIN) must be written with `guardFormulas: false`: an
  /// export exists to move credentials elsewhere, and a password that comes
  /// out as `'-abc` instead of `-abc` is a corrupted password.
  static String _escapeCsv(String val, {bool guardFormulas = true}) {
    if (val.isEmpty) {
      return val;
    }
    final safeVal = (guardFormulas && _needsFormulaGuard(val)) ? "'$val" : val;
    if (safeVal.contains(',') ||
        safeVal.contains('"') ||
        safeVal.contains('\n') ||
        safeVal.contains('\r') ||
        safeVal.startsWith("'") ||
        safeVal != safeVal.trim()) {
      return '"${safeVal.replaceAll('"', '""')}"';
    }
    return safeVal;
  }

  static const List<String> _csvDelimiterCandidates = [',', ';', '\t', '|'];

  /// Picks the delimiter that occurs most often outside quotes in the first
  /// non-empty record (the header row). Defaults to a comma.
  static String _detectCsvDelimiter(String text, int start) {
    final counts = <String, int>{
      for (final candidate in _csvDelimiterCandidates) candidate: 0,
    };
    bool inQuotes = false;
    bool sawContent = false;
    for (int i = start; i < text.length; i++) {
      final c = text[i];
      if (c == '"') {
        inQuotes = !inQuotes;
        sawContent = true;
      } else if (!inQuotes && (c == '\n' || c == '\r')) {
        if (sawContent) {
          break;
        }
      } else {
        if (!inQuotes && counts.containsKey(c)) {
          counts[c] = counts[c]! + 1;
        }
        if (c != ' ') {
          sawContent = true;
        }
      }
    }
    var best = ',';
    var bestCount = counts[best]!;
    for (final candidate in _csvDelimiterCandidates) {
      if (counts[candidate]! > bestCount) {
        best = candidate;
        bestCount = counts[candidate]!;
      }
    }
    return best;
  }

  static final RegExp _csvSeparatorHint = RegExp(
    r'sep=(.)\r?\n',
    caseSensitive: false,
  );

  static List<List<String>> _parseCsv(String text, {String? delimiter}) {
    final rows = <List<String>>[];
    final currentRow = <String>[];
    final currentField = StringBuffer();
    bool inQuotes = false;
    // A quote only opens a quoted section at the start of a field. A stray
    // quote in the middle of an unquoted value is data; treating it as an
    // opening quote swallowed the following delimiters and line breaks.
    bool fieldStarted = false;
    int line = 1;
    int quoteOpenedOnLine = 1;

    var start = text.startsWith('\uFEFF') ? 1 : 0;
    var delim = delimiter;
    // Excel's explicit separator hint line.
    final hint = _csvSeparatorHint.matchAsPrefix(text, start);
    if (hint != null) {
      delim ??= hint.group(1);
      start = hint.end;
      line++;
    }
    delim ??= _detectCsvDelimiter(text, start);

    void endRow() {
      currentRow.add(currentField.toString());
      currentField.clear();
      fieldStarted = false;
      if (currentRow.any((s) => s.trim().isNotEmpty)) {
        rows.add(List.of(currentRow));
      }
      currentRow.clear();
    }

    for (int i = start; i < text.length; i++) {
      final c = text[i];
      if (inQuotes) {
        if (c == '"') {
          if (i + 1 < text.length && text[i + 1] == '"') {
            currentField.write('"');
            i++;
          } else {
            inQuotes = false;
          }
        } else {
          if (c == '\n') {
            line++;
          }
          currentField.write(c);
        }
      } else if (c == '"' && !fieldStarted) {
        inQuotes = true;
        fieldStarted = true;
        quoteOpenedOnLine = line;
      } else if (c == delim) {
        currentRow.add(currentField.toString());
        currentField.clear();
        fieldStarted = false;
      } else if (c == '\n' || c == '\r') {
        if (c == '\r' && i + 1 < text.length && text[i + 1] == '\n') {
          i++;
        }
        line++;
        endRow();
      } else {
        if (c != ' ' && c != '\t') {
          fieldStarted = true;
        }
        currentField.write(c);
      }
    }
    if (inQuotes) {
      throw FormatException(
        'The CSV file is malformed: the quoted value starting on line '
        '$quoteOpenedOnLine is never closed.',
      );
    }
    if (currentField.isNotEmpty || currentRow.isNotEmpty) {
      endRow();
    }
    return rows;
  }
}

/// State of an existing entry captured before an import updates it, so the
/// update can be undone if the import fails part-way.
class _EntrySnapshot {
  _EntrySnapshot(this.entry)
    : _strings = {for (final s in entry.stringEntries) s.key: s.value},
      _parent = entry.parent,
      _historyLength = entry.history.length,
      _lastModified = entry.times.lastModificationTime.get();

  final KdbxEntry entry;
  final Map<KdbxKey, StringValue?> _strings;
  final KdbxGroup? _parent;
  final int _historyLength;
  final DateTime? _lastModified;

  void restore(KdbxFile file) {
    final currentKeys = entry.stringEntries.map((s) => s.key).toList();
    for (final key in currentKeys) {
      if (!_strings.containsKey(key)) {
        entry.removeString(key);
      }
    }
    _strings.forEach(entry.setString);
    if (entry.history.length > _historyLength) {
      entry.history.removeRange(_historyLength, entry.history.length);
    }
    final parent = _parent;
    if (parent != null && entry.parent != parent) {
      file.move(entry, parent);
    }
    final lastModified = _lastModified;
    if (lastModified != null) {
      entry.times.lastModificationTime.set(lastModified);
    }
    KeyNestItemTypeHelper.invalidateCache(entry);
  }
}
