import 'dart:io' as io;

import 'package:file_selector/file_selector.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/widgets/keynest_form_rows.dart';
import 'package:keynest/ui/widgets/keynest_key_file_creation_section.dart';
import 'package:keynest/ui/widgets/keynest_notice.dart';
import 'package:keynest/utils/key_file_handler.dart';
import 'package:keynest/utils/platform.dart';
import 'package:macos_secure_bookmarks/macos_secure_bookmarks.dart';

/// Result returned from the desktop key file selection popover.
class DesktopKeyFileSelectionResult {
  const DesktopKeyFileSelectionResult({
    required this.cleared,
    this.name,
    this.path,
    this.bytes,
    this.parsed,
    this.macOsBookmark,
  });

  final bool cleared;
  final String? name;
  final String? path;
  final Uint8List? bytes;
  final KeyNestKeyFileResult? parsed;
  final String? macOsBookmark;
}

/// Centered floating dialog helper for desktop key file dialogs.
Future<T?> _showCenteredDesktopKeyFileDialog<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  double width = 460,
  double? maxHeight,
}) {
  final isDark = Theme.of(context).brightness == Brightness.dark;
  return showGeneralDialog<T>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Dismiss',
    barrierColor: const Color(0x73101018),
    transitionDuration: const Duration(milliseconds: 280),
    pageBuilder: (dialogContext, animation, secondaryAnimation) {
      return Center(
        child: Material(
          type: MaterialType.transparency,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: width,
              maxHeight:
                  maxHeight ??
                  (MediaQuery.of(context).size.height * 0.85).clamp(
                    200.0,
                    680.0,
                  ),
            ),
            child: Container(
              margin: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Theme.of(dialogContext).dialogTheme.backgroundColor,
                borderRadius: BorderRadius.circular(KeyNestTokens.radiusDialog),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(
                      alpha: isDark ? 0.45 : 0.16,
                    ),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              clipBehavior: Clip.antiAlias,
              child: ScaffoldMessenger(
                child: builder(dialogContext),
              ),
            ),
          ),
        ),
      );
    },
    transitionBuilder: (context, animation, _, child) =>
        keyNestPopIn(context, animation, child),
  );
}

/// Centered floating dialog for selecting a key file when opening an existing vault.
Future<DesktopKeyFileSelectionResult?> showDesktopKeyFileSelectionPopover({
  required BuildContext anchorContext,
  String? currentFileName,
  String? currentFormatName,
}) async {
  return _showCenteredDesktopKeyFileDialog<DesktopKeyFileSelectionResult>(
    context: anchorContext,
    width: 440,
    builder: (dialogContext) => _DesktopKeyFileSelectionContent(
      currentFileName: currentFileName,
      currentFormatName: currentFormatName,
    ),
  );
}

class _DesktopKeyFileSelectionContent extends StatefulWidget {
  const _DesktopKeyFileSelectionContent({
    this.currentFileName,
    this.currentFormatName,
  });

  final String? currentFileName;
  final String? currentFormatName;

  @override
  State<_DesktopKeyFileSelectionContent> createState() =>
      _DesktopKeyFileSelectionContentState();
}

class _DesktopKeyFileSelectionContentState
    extends State<_DesktopKeyFileSelectionContent> {
  String? _selectedName;
  String? _selectedPath;
  Uint8List? _selectedBytes;
  KeyNestKeyFileResult? _selectedParsed;
  String? _macOsBookmark;
  String? _errorMessage;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _selectedName = widget.currentFileName;
  }

  Future<void> _browseKeyFile() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      const typeGroup = XTypeGroup(
        label: 'Key Files (*.key, *.keyx, *.xml)',
        extensions: ['key', 'keyx', 'xml', 'bin', 'txt'],
      );
      final file = await openFile(acceptedTypeGroups: [typeGroup]);
      if (file == null) {
        if (mounted) {
          setState(() => _isLoading = false);
        }
        return;
      }

      final bytes = await file.readAsBytes();
      final parsed = KeyNestKeyFile.parse(bytes, fileName: file.name);

      String? macOsBookmark;
      if (KeyNestPlatform.isMacOS) {
        try {
          macOsBookmark = await SecureBookmarks().bookmark(io.File(file.path));
        } catch (_) {}
      }

      if (mounted) {
        setState(() {
          _selectedName = file.name;
          _selectedPath = file.path;
          _selectedBytes = bytes;
          _selectedParsed = parsed;
          _macOsBookmark = macOsBookmark;
          _isLoading = false;
        });
      }
    } on KeyFileValidationException catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage = e.message;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage = 'Failed to read key file: $e';
          _isLoading = false;
        });
      }
    }
  }

  void _removeKeyFile() {
    setState(() {
      _selectedName = null;
      _selectedPath = null;
      _selectedBytes = null;
      _selectedParsed = null;
      _macOsBookmark = null;
      _errorMessage = null;
    });
  }

  void _apply() {
    if (_selectedBytes != null &&
        _selectedName != null &&
        _selectedParsed != null) {
      Navigator.of(context).pop(
        DesktopKeyFileSelectionResult(
          cleared: false,
          name: _selectedName,
          path: _selectedPath,
          bytes: _selectedBytes,
          parsed: _selectedParsed,
          macOsBookmark: _macOsBookmark,
        ),
      );
    } else if (_selectedName == null) {
      Navigator.of(context).pop(
        const DesktopKeyFileSelectionResult(cleared: true),
      );
    } else {
      Navigator.of(context).pop(null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasFile = _selectedName != null;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          KeyNestDialogHeader(
            icon: KeyNestSymbols.key,
            title: 'Vault Key File',
            subtitle: 'Select the key file required to decrypt this vault.',
            onClose: () => Navigator.of(context).pop(null),
          ),
          const SizedBox(height: 24),
          if (_errorMessage != null) ...[
            KeyNestNotice(
              isInset: true,
              message: _errorMessage!,
              tone: KeyNestSemanticTone.error,
            ),
            const SizedBox(height: 12),
          ],
          KeyNestKeyFileTile(
            name: _selectedName ?? 'No key file selected',
            format: hasFile
                ? _selectedParsed?.displayName ?? widget.currentFormatName
                : null,
            isAttached: hasFile,
            actions: [
              if (hasFile)
                KeyNestRowAction(
                  icon: KeyNestSymbols.delete,
                  tooltip: 'Remove key file',
                  onPressed: _removeKeyFile,
                ),
            ],
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _isLoading ? null : _browseKeyFile,
            icon: _isLoading
                ? const KeyNestLoader(size: 18)
                : const Icon(KeyNestSymbols.fileUpload, size: 18),
            label: Text(hasFile ? 'Change Key File...' : 'Browse Key File...'),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(null),
                child: const Text('Cancel'),
              ),
              const SizedBox(width: 8),
              ElevatedButton(onPressed: _apply, child: const Text('Apply')),
            ],
          ),
        ],
      ),
    );
  }
}

/// Centered floating dialog for configuring a key file during vault creation.
Future<void> showDesktopKeyFileCreationPopover({
  required BuildContext anchorContext,
  required KeyNestKeyFileCreationController controller,
  required String Function() getVaultName,
}) async {
  return _showCenteredDesktopKeyFileDialog<void>(
    context: anchorContext,
    width: 460,
    builder: (dialogContext) => _DesktopKeyFileCreationContent(
      controller: controller,
      getVaultName: getVaultName,
    ),
  );
}

class _DesktopKeyFileCreationContent extends StatelessWidget {
  const _DesktopKeyFileCreationContent({
    required this.controller,
    required this.getVaultName,
  });

  final KeyNestKeyFileCreationController controller;
  final String Function() getVaultName;

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: controller,
    builder: (context, _) {
      final isGenerate = controller.option == KeyNestKeyFileOption.generate;
      return SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            KeyNestDialogHeader(
              icon: KeyNestSymbols.key,
              title: 'Key File Protection',
              subtitle:
                  'Protect your new vault with an encrypted key file in addition to your master password.',
              onClose: () => Navigator.of(context).pop(),
            ),
            const SizedBox(height: 24),
            KeyNestFieldGroup(
              margin: EdgeInsets.zero,
              children: [
                KeyNestRadioRow(
                  title: 'Generate New (*.keyx)',
                  isSelected: isGenerate,
                  onTap: () =>
                      controller.option = KeyNestKeyFileOption.generate,
                ),
                KeyNestRadioRow(
                  title: 'Use Existing Key File',
                  isSelected: !isGenerate,
                  onTap: () =>
                      controller.option = KeyNestKeyFileOption.existing,
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (controller.keyFileBytes != null)
              KeyNestKeyFileTile(
                name: controller.keyFileName ?? 'Key File Attached',
                format:
                    controller.keyFileResult?.displayName ??
                    'XML v2.0 Key File',
                actions: [
                  if (isGenerate)
                    KeyNestRowAction(
                      icon: KeyNestSymbols.refresh,
                      tooltip: 'Regenerate',
                      onPressed: () => controller.generateAndSaveKeyFile(
                        context: context,
                        defaultBaseName: getVaultName(),
                        forceRegenerate: true,
                      ),
                    ),
                  KeyNestRowAction(
                    icon: KeyNestSymbols.close,
                    tooltip: 'Remove key file',
                    onPressed: () => controller.clear(),
                  ),
                ],
              )
            else if (isGenerate)
              OutlinedButton.icon(
                onPressed: () => controller.generateAndSaveKeyFile(
                  context: context,
                  defaultBaseName: getVaultName(),
                ),
                icon: const Icon(KeyNestSymbols.download, size: 18),
                label: const Text('Save & Generate Key File (*.keyx)'),
              )
            else
              OutlinedButton.icon(
                onPressed: () =>
                    controller.pickExistingKeyFile(context: context),
                icon: const Icon(KeyNestSymbols.folderOpen, size: 18),
                label: const Text('Browse Existing Key File...'),
              ),
            const SizedBox(height: 12),
            const KeyNestNotice(
              isInset: true,
              title: 'Important Security Requirement',
              message:
                  'Both your master password and this key file are required to unlock your vault. If lost, your vault cannot be recovered.',
              tone: KeyNestSemanticTone.warning,
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Cancel'),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Done'),
                ),
              ],
            ),
          ],
        ),
      );
    },
  );
}
