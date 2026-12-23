import 'dart:io' as io;

import 'package:file_picker_writable/file_picker_writable.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:keynest/services/key_file_store.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/widgets/keynest_desktop_key_file_dialog.dart';
import 'package:keynest/ui/widgets/keynest_form_rows.dart';
import 'package:keynest/ui/widgets/keynest_notice.dart';
import 'package:keynest/utils/dialog_utils.dart';
import 'package:keynest/utils/key_file_handler.dart';
import 'package:keynest/utils/platform.dart';
import 'package:logging/logging.dart';
import 'package:macos_secure_bookmarks/macos_secure_bookmarks.dart';
import 'package:path/path.dart' as p;

final _logger = Logger('KeyNestKeyFileCreationSection');

enum KeyNestKeyFileOption {
  generate,
  existing,
}

/// Controller holding key file configuration for any vault creation flow.
class KeyNestKeyFileCreationController extends ChangeNotifier {
  bool _useKeyFile = false;
  KeyNestKeyFileOption _option = KeyNestKeyFileOption.generate;

  Uint8List? _keyFileBytes;
  String? _keyFileName;
  KeyNestKeyFileResult? _keyFileResult;
  String? _keyFilePath;
  String? _keyFilePickerIdentifier;
  String? _keyFileMacOsBookmark;
  Uint8List? _cachedGeneratedXmlBytes;

  bool get useKeyFile => _useKeyFile;
  KeyNestKeyFileOption get option => _option;
  Uint8List? get keyFileBytes => _keyFileBytes;
  String? get keyFileName => _keyFileName;
  KeyNestKeyFileResult? get keyFileResult => _keyFileResult;
  String? get keyFilePath => _keyFilePath;
  String? get keyFilePickerIdentifier => _keyFilePickerIdentifier;
  String? get keyFileMacOsBookmark => _keyFileMacOsBookmark;

  Uint8List? get effectiveKeyFileBytes => _useKeyFile ? _keyFileBytes : null;

  set useKeyFile(bool value) {
    if (_useKeyFile == value) {
      return;
    }
    _useKeyFile = value;
    if (!value) {
      clear(notify: false);
    }
    notifyListeners();
  }

  set option(KeyNestKeyFileOption value) {
    if (_option == value) {
      return;
    }
    _option = value;
    notifyListeners();
  }

  void clear({bool notify = true}) {
    _keyFileBytes = null;
    _keyFileName = null;
    _keyFileResult = null;
    _keyFilePath = null;
    _keyFilePickerIdentifier = null;
    _keyFileMacOsBookmark = null;
    _cachedGeneratedXmlBytes = null;
    if (notify) {
      notifyListeners();
    }
  }

  /// Prompts the user to save a newly generated XML v2.0 key file using the platform native picker.
  Future<bool> generateAndSaveKeyFile({
    required BuildContext context,
    required String defaultBaseName,
    bool forceRegenerate = false,
  }) async {
    try {
      if (forceRegenerate || _cachedGeneratedXmlBytes == null) {
        _cachedGeneratedXmlBytes = KeyNestKeyFile.generateXmlV2();
      }
      final xmlBytes = _cachedGeneratedXmlBytes!;
      final trimmed = defaultBaseName.trim();
      final defaultName = '${trimmed.isNotEmpty ? trimmed : "vault"}.keyx';

      if (KeyNestPlatform.isIOS || KeyNestPlatform.isAndroid) {
        final fileInfo = await FilePickerWritable().openFileForCreate(
          fileName: defaultName,
          writer: (file) async {
            await file.writeAsBytes(xmlBytes, flush: true);
          },
        );
        if (fileInfo != null) {
          final result = KeyNestKeyFile.parse(
            xmlBytes,
            fileName: fileInfo.fileName,
          );
          _keyFileResult = result;
          _keyFileName = fileInfo.fileName ?? defaultName;
          _keyFileBytes = xmlBytes;
          _keyFilePickerIdentifier = fileInfo.toJsonString();
          _keyFilePath = null;
          _keyFileMacOsBookmark = null;
          notifyListeners();
          return true;
        }
        return false;
      } else {
        final saveLocation = await getSaveLocation(
          suggestedName: defaultName,
          acceptedTypeGroups: const [
            XTypeGroup(
              label: 'KeePass Key File (*.keyx)',
              extensions: ['keyx'],
            ),
          ],
        );
        if (saveLocation != null) {
          final targetFile = io.File(saveLocation.path);
          await targetFile.writeAsBytes(xmlBytes, flush: true);
          String? macOsBookmark;
          if (KeyNestPlatform.isMacOS) {
            macOsBookmark = await SecureBookmarks().bookmark(targetFile);
          }
          final result = KeyNestKeyFile.parse(
            xmlBytes,
            fileName: p.basename(saveLocation.path),
          );
          _keyFileResult = result;
          _keyFileName = p.basename(saveLocation.path);
          _keyFileBytes = xmlBytes;
          _keyFilePath = saveLocation.path;
          _keyFilePickerIdentifier = null;
          _keyFileMacOsBookmark = macOsBookmark;
          notifyListeners();
          return true;
        }
        return false;
      }
    } catch (e) {
      _logger.warning('Failed to generate key file: $e');
      if (context.mounted) {
        await DialogUtils.showSimpleAlertDialog(
          context,
          'Key File Error',
          'Failed to generate or save key file: $e',
          routeAppend: 'generateKeyFileError',
        );
      }
      return false;
    }
  }

  /// Prompts the user to pick an existing key file and validates it.
  Future<bool> pickExistingKeyFile({required BuildContext context}) async {
    try {
      if (KeyNestPlatform.isIOS || KeyNestPlatform.isAndroid) {
        final fileInfo = await FilePickerWritable().openFile((
          info,
          file,
        ) async {
          final bytes = await file.readAsBytes();
          try {
            final result = KeyNestKeyFile.parse(bytes, fileName: info.fileName);
            _keyFileResult = result;
            _keyFileName = info.fileName;
            _keyFileBytes = bytes;
            _keyFilePickerIdentifier = info.toJsonString();
            _keyFilePath = null;
            _keyFileMacOsBookmark = null;
            notifyListeners();
          } on KeyFileValidationException catch (e) {
            if (context.mounted) {
              await DialogUtils.showSimpleAlertDialog(
                context,
                'Invalid Key File',
                e.message,
                routeAppend: 'invalidKeyFile',
              );
            }
          }
          return info;
        });
        return fileInfo != null && _keyFileBytes != null;
      } else {
        const typeGroup = XTypeGroup(
          label: 'Key Files (*.key, *.keyx, *.xml)',
          extensions: ['key', 'keyx', 'xml', 'bin', 'txt'],
        );
        final file = await openFile(acceptedTypeGroups: [typeGroup]);
        if (file != null) {
          final bytes = await file.readAsBytes();
          try {
            final result = KeyNestKeyFile.parse(bytes, fileName: file.name);
            String? macOsBookmark;
            if (KeyNestPlatform.isMacOS) {
              macOsBookmark = await SecureBookmarks().bookmark(
                io.File(file.path),
              );
            }
            _keyFileResult = result;
            _keyFileName = file.name;
            _keyFileBytes = bytes;
            _keyFilePath = file.path;
            _keyFilePickerIdentifier = null;
            _keyFileMacOsBookmark = macOsBookmark;
            notifyListeners();
            return true;
          } on KeyFileValidationException catch (e) {
            if (context.mounted) {
              await DialogUtils.showSimpleAlertDialog(
                context,
                'Invalid Key File',
                e.message,
                routeAppend: 'invalidKeyFile',
              );
            }
            return false;
          }
        }
        return false;
      }
    } catch (e) {
      _logger.warning('Failed to pick key file: $e');
      return false;
    }
  }

  /// Validates key file selection before finalizing vault creation.
  /// If key file generation was selected but not yet saved, launches the save dialog.
  /// Returns `true` if ready to proceed with vault creation, `false` otherwise.
  Future<bool> validateAndEnsureSaved({
    required BuildContext context,
    required String defaultBaseName,
  }) async {
    if (!_useKeyFile) {
      return true;
    }

    if (_keyFileBytes == null) {
      if (_option == KeyNestKeyFileOption.generate) {
        final saved = await generateAndSaveKeyFile(
          context: context,
          defaultBaseName: defaultBaseName,
        );
        if (!saved || _keyFileBytes == null) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'Please save your generated key file to create the protected vault.',
                ),
              ),
            );
          }
          return false;
        }
        return true;
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Please select an existing key file or switch to generate a new key file.',
              ),
            ),
          );
        }
        return false;
      }
    }

    return true;
  }

  /// Persists the key file reference for a newly created vault.
  Future<void> saveReferenceForVault(String vaultUuid) async {
    if (_useKeyFile && _keyFileBytes != null && _keyFileName != null) {
      await KeyNestKeyFileStore.instance.saveReference(
        vaultUuid: vaultUuid,
        displayName: _keyFileName!,
        filePath: _keyFilePath,
        filePickerIdentifier: _keyFilePickerIdentifier,
        macOsBookmark: _keyFileMacOsBookmark,
        formatName: _keyFileResult?.displayName,
      );
    }
  }
}

/// Shared UI component providing consistent key file protection options across all vault creation flows.
class KeyNestKeyFileCreationSection extends StatelessWidget {
  const KeyNestKeyFileCreationSection({
    super.key,
    required this.controller,
    required this.getVaultName,
  });

  final KeyNestKeyFileCreationController controller;
  final String Function() getVaultName;

  @override
  Widget build(BuildContext context) {
    final isDesktop = KeyNestPlatform.isDesktopOrWeb;
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Builder(
            builder: (switchContext) => KeyNestSwitchRow(
              icon: KeyNestSymbols.key,
              title: 'Use key file',
              subtitle:
                  'Protect this vault with a key file in addition to the master password.',
              value: controller.useKeyFile,
              onChanged: (val) {
                controller.useKeyFile = val;
                if (isDesktop && val && controller.keyFileBytes == null) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (switchContext.mounted) {
                      _configure(switchContext);
                    }
                  });
                }
              },
            ),
          ),
          if (controller.useKeyFile) ...[
            if (isDesktop)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: _buildDesktopFile(),
              )
            else
              ..._buildMobileOptions(context),
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 12, 16, 16),
              child: KeyNestNotice(
                isInset: true,
                title: 'Important Security Notice',
                message:
                    'Both your master password and this key file are required to unlock your vault. Keep the key file separate from your vault. If you lose this key file, your vault cannot be recovered.',
                tone: KeyNestSemanticTone.warning,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _configure(BuildContext anchorContext) =>
      showDesktopKeyFileCreationPopover(
        anchorContext: anchorContext,
        controller: controller,
        getVaultName: getVaultName,
      );

  Widget _buildDesktopFile() {
    if (controller.keyFileBytes == null) {
      return KeyNestNotice(
        isInset: true,
        icon: KeyNestSymbols.key,
        title: 'Key file not yet configured',
        message: 'Generate a new .keyx file or select an existing one.',
        trailing: Builder(
          builder: (btnContext) => OutlinedButton.icon(
            onPressed: () => _configure(btnContext),
            icon: const Icon(KeyNestSymbols.tune, size: 18),
            label: const Text('Configure...'),
          ),
        ),
      );
    }
    return KeyNestKeyFileTile(
      name: controller.keyFileName ?? 'keyfile',
      format: controller.keyFileResult?.displayName ?? 'Key File Attached',
      path: controller.keyFilePath,
      actions: [
        Builder(
          builder: (btnContext) => TextButton(
            onPressed: () => _configure(btnContext),
            child: const Text('Change'),
          ),
        ),
        KeyNestRowAction(
          icon: KeyNestSymbols.close,
          onPressed: controller.clear,
          tooltip: 'Remove key file',
        ),
      ],
    );
  }

  List<Widget> _buildMobileOptions(BuildContext context) {
    final isGenerate = controller.option == KeyNestKeyFileOption.generate;
    return [
      KeyNestRadioRow(
        title: 'Generate new key file',
        isSelected: isGenerate,
        onTap: () => controller.option = KeyNestKeyFileOption.generate,
      ),
      KeyNestRadioRow(
        title: 'Use existing key file',
        isSelected: !isGenerate,
        onTap: () => controller.option = KeyNestKeyFileOption.existing,
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
        child: controller.keyFileBytes != null
            ? KeyNestKeyFileTile(
                name: controller.keyFileName ?? 'keyfile',
                format:
                    controller.keyFileResult?.displayName ??
                    'Key File Attached',
                path: controller.keyFilePath,
                actions: [
                  if (isGenerate)
                    TextButton(
                      onPressed: () => controller.generateAndSaveKeyFile(
                        context: context,
                        defaultBaseName: getVaultName(),
                      ),
                      child: const Text('Re-save'),
                    ),
                  KeyNestRowAction(
                    icon: KeyNestSymbols.close,
                    onPressed: controller.clear,
                    tooltip: 'Remove key file',
                  ),
                ],
              )
            : isGenerate
            ? OutlinedButton.icon(
                onPressed: () => controller.generateAndSaveKeyFile(
                  context: context,
                  defaultBaseName: getVaultName(),
                ),
                icon: const Icon(KeyNestSymbols.download, size: 20),
                label: const Text('Save & Generate Key File (*.keyx)'),
              )
            : OutlinedButton.icon(
                onPressed: () =>
                    controller.pickExistingKeyFile(context: context),
                icon: const Icon(KeyNestSymbols.folderOpen, size: 20),
                label: const Text('Select Existing Key File'),
              ),
      ),
    ];
  }
}

/// The chosen key file: its name, format, place and what can be done with it.
class KeyNestKeyFileTile extends StatelessWidget {
  const KeyNestKeyFileTile({
    super.key,
    required this.name,
    this.format,
    this.path,
    this.isAttached = true,
    this.actions = const [],
  });

  final String name;
  final String? format;
  final String? path;

  /// False while there is no file and [name] says so.
  final bool isAttached;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final secondary = KeyNestTokens.textSecondaryFor(isDark);
    final path = this.path;
    return Container(
      constraints: const BoxConstraints(minHeight: 64),
      padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
      decoration: BoxDecoration(
        color: KeyNestTokens.hover(isDark),
        borderRadius: BorderRadius.circular(KeyNestTokens.radiusCompact),
      ),
      child: Row(
        children: [
          Icon(
            isAttached ? KeyNestSymbols.checkCircleFilled : KeyNestSymbols.key,
            size: 20,
            color: isAttached ? theme.colorScheme.primary : secondary,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: isAttached
                      ? theme.textTheme.titleSmall
                      : theme.textTheme.bodyMedium?.copyWith(color: secondary),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (format != null)
                  Text(
                    format!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: secondary,
                    ),
                  ),
                if (path != null && path.isNotEmpty)
                  Text(
                    path,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: secondary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
          ),
          ...actions,
        ],
      ),
    );
  }
}
