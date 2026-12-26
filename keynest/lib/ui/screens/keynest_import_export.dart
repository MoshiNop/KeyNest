import 'dart:typed_data';

import 'package:file_picker_writable/file_picker_writable.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/services/keynest_import_export_service.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/keynest_csv_import_screen.dart';
import 'package:keynest/ui/widgets/keynest_card.dart';
import 'package:keynest/ui/widgets/keynest_desktop_key_file_dialog.dart';
import 'package:keynest/ui/widgets/keynest_destination_picker.dart';
import 'package:keynest/ui/widgets/keynest_export_options_sheet.dart';
import 'package:keynest/ui/widgets/keynest_form_rows.dart';
import 'package:keynest/ui/widgets/password_input_field.dart';
import 'package:keynest/utils/dialog_utils.dart';
import 'package:keynest/utils/item_type_helper.dart';
import 'package:keynest/utils/key_file_handler.dart';
import 'package:keynest/utils/loc.dart';
import 'package:keynest/utils/platform.dart';
import 'package:provider/provider.dart';

class KeyNestImportExportScreen extends StatefulWidget {
  const KeyNestImportExportScreen({super.key});

  static Route<void> route() {
    if (KeyNestPlatform.isDesktopOrWeb) {
      return KeyNestDesktopDialogRoute<void>(
        settings: const RouteSettings(name: '/keynest/import_export'),
        maxWidth: 540,
        maxHeight: 620,
        builder: (context) => const KeyNestImportExportScreen(),
      );
    }
    return MaterialPageRoute(
      settings: const RouteSettings(name: '/keynest/import_export'),
      builder: (context) => const KeyNestImportExportScreen(),
    );
  }

  @override
  State<KeyNestImportExportScreen> createState() =>
      _KeyNestImportExportScreenState();
}

class _KeyNestImportExportScreenState extends State<KeyNestImportExportScreen> {
  bool _isLoading = false;
  String? _statusMessage;

  Future<KeyNestDestination?> _selectImportDestination() async {
    final loc = context.loc;
    final kdbxBloc = context.read<KdbxBloc>();
    final openedFiles = kdbxBloc.openedFilesKdbx;
    if (openedFiles.isEmpty) {
      _showSnack(loc.importExportNoVaultForImport, isError: true);
      return null;
    }

    final destination = await KeyNestDestinationPickerSheet.show(context);
    if (destination == null) {
      return null;
    }

    if (!kdbxBloc.openedFilesKdbx.contains(destination.file)) {
      _showSnack(loc.importExportVaultUnavailable, isError: true);
      return null;
    }

    if (KeyNestItemTypeHelper.isTrashOrRecycleBin(destination.group)) {
      _showSnack(loc.importExportTrashSelected, isError: true);
      return null;
    }

    return destination;
  }

  Future<void> _exportKdbx() async {
    final loc = context.loc;
    final kdbxBloc = context.read<KdbxBloc>();
    final openedFiles = kdbxBloc.openedFilesKdbx;
    if (openedFiles.isEmpty) {
      _showSnack(loc.importExportNoVaultForExport, isError: true);
      return;
    }

    final config = await KeyNestExportOptionsSheet.show(
      context,
      kdbxBloc: kdbxBloc,
      format: KeyNestExportFormat.kdbx,
    );
    if (config == null || !mounted) {
      return;
    }

    setState(() {
      _isLoading = true;
      _statusMessage = loc.importExportExportingKdbx;
    });

    try {
      final result = await KeyNestImportExportService.exportKdbx(
        kdbxBloc: kdbxBloc,
        file: config.file,
        newMasterPassword: config.newMasterPassword,
        newKeyFileBytes: config.newKeyFileBytes,
        selection: config.selection,
      );
      if (!mounted) {
        return;
      }
      if (result.isCancelled) {
        return;
      }
      if (result.success) {
        _showSnack(loc.importExportKdbxExported(result.count));
      } else {
        _showSnack(
          result.message ?? loc.importExportExportFailed,
          isError: true,
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _exportCsv() async {
    final loc = context.loc;
    final kdbxBloc = context.read<KdbxBloc>();
    final openedFiles = kdbxBloc.openedFilesKdbx;
    if (openedFiles.isEmpty) {
      _showSnack(loc.importExportNoVaultForExport, isError: true);
      return;
    }

    final config = await KeyNestExportOptionsSheet.show(
      context,
      kdbxBloc: kdbxBloc,
      format: KeyNestExportFormat.csv,
    );
    if (config == null || !mounted) {
      return;
    }

    setState(() {
      _isLoading = true;
      _statusMessage = loc.importExportExportingCsv;
    });

    try {
      final result = await KeyNestImportExportService.exportCsv(
        file: config.file,
        kdbxBloc: kdbxBloc,
        selection: config.selection,
      );
      if (!mounted) {
        return;
      }
      if (result.isCancelled) {
        return;
      }
      if (result.success) {
        _showSnack(loc.importExportCsvExported(result.count));
      } else {
        _showSnack(
          result.message ?? loc.importExportExportFailed,
          isError: true,
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _exportJson() async {
    final loc = context.loc;
    final kdbxBloc = context.read<KdbxBloc>();
    final openedFiles = kdbxBloc.openedFilesKdbx;
    if (openedFiles.isEmpty) {
      _showSnack(loc.importExportNoVaultForExport, isError: true);
      return;
    }

    final config = await KeyNestExportOptionsSheet.show(
      context,
      kdbxBloc: kdbxBloc,
      format: KeyNestExportFormat.json,
    );
    if (config == null || !mounted) {
      return;
    }

    setState(() {
      _isLoading = true;
      _statusMessage = loc.importExportExportingJson;
    });

    try {
      final result = await KeyNestImportExportService.exportJson(
        file: config.file,
        kdbxBloc: kdbxBloc,
        selection: config.selection,
      );
      if (!mounted) {
        return;
      }
      if (result.isCancelled) {
        return;
      }
      if (result.success) {
        _showSnack(loc.importExportJsonExported(result.count));
      } else {
        _showSnack(
          result.message ?? loc.importExportExportFailed,
          isError: true,
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _importKdbx() async {
    final loc = context.loc;
    final kdbxBloc = context.read<KdbxBloc>();
    final destination = await _selectImportDestination();
    if (destination == null) {
      return;
    }

    try {
      final xFile = await openFile(
        acceptedTypeGroups: [
          _fileType(loc.importExportFileTypeKdbx, ['kdbx'], ['public.data']),
        ],
      );
      if (xFile == null || !mounted) {
        return;
      }

      final creds = await _promptImportCredentialsDialog(
        title: loc.importExportCredentialsTitle(xFile.name),
      );
      if (creds == null || !mounted) {
        return;
      }

      setState(() {
        _isLoading = true;
        _statusMessage = loc.importExportImportingKdbx;
      });

      final bytes = await xFile.readAsBytes();
      final result = await KeyNestImportExportService.importKdbxBytes(
        kdbxBloc: kdbxBloc,
        targetFile: destination.file,
        targetGroup: destination.group,
        bytes: bytes,
        password: creds.password,
        keyFileBytes: creds.keyFileBytes,
      );

      if (!mounted) {
        return;
      }
      if (result.success) {
        KeyNestVaultScope.instance.setSelectedVault(kdbxBloc, destination.file);
        KeyNestVaultScope.instance.notifyScopeChanged();
        _showSnack(loc.importExportKdbxImported(result.count));
      } else {
        _showSnack(
          result.message ?? loc.importExportImportFailed,
          isError: true,
        );
      }
    } catch (e) {
      if (mounted) {
        _showSnack(loc.importExportImportError('$e'), isError: true);
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _startUnifiedCsvImport() async {
    final loc = context.loc;
    final kdbxBloc = context.read<KdbxBloc>();
    final openedFiles = kdbxBloc.openedFilesKdbx;
    if (openedFiles.isEmpty) {
      _showSnack(loc.importExportNoVaultForImport, isError: true);
      return;
    }

    try {
      final xFile = await openFile(
        acceptedTypeGroups: [
          _fileType(
            loc.importExportFileTypeCsv,
            ['csv', 'txt'],
            ['public.comma-separated-values-text', 'public.plain-text'],
          ),
        ],
      );
      if (xFile == null || !mounted) {
        return;
      }

      setState(() {
        _isLoading = true;
        _statusMessage = loc.importExportReadingCsv;
      });

      final csvText = KeyNestImportExportService.decodeImportText(
        await xFile.readAsBytes(),
      );
      final rows = await KeyNestImportExportService.parseCsvAsync(csvText);
      if (rows.length < 2) {
        _showSnack(loc.importExportCsvEmpty, isError: true);
        return;
      }

      final activeFile =
          KeyNestVaultScope.instance.getSelectedVault(kdbxBloc) ??
          openedFiles.first;
      final initialDestination = KeyNestDestination(
        file: activeFile,
        group: activeFile.body.rootGroup,
      );

      if (!mounted) {
        return;
      }
      setState(() => _isLoading = false);

      final result = await Navigator.of(context)
          .push<KeyNestImportExportResult>(
            KeyNestCsvImportScreen.route(
              fileName: xFile.name,
              csvText: csvText,
              parsedRows: rows,
              initialDestination: initialDestination,
            ),
          );

      if (!mounted) {
        return;
      }
      if (result != null) {
        if (result.success) {
          KeyNestVaultScope.instance.notifyScopeChanged();
          _showSnack(
            result.message ?? loc.importExportCsvImported(result.count),
          );
        } else if (result.message != null && !result.isCancelled) {
          _showSnack(result.message!, isError: true);
        }
      }
    } catch (e) {
      if (mounted) {
        _showSnack(loc.importExportImportError('$e'), isError: true);
      }
    } finally {
      if (mounted && _isLoading) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _importJson() async {
    final loc = context.loc;
    final kdbxBloc = context.read<KdbxBloc>();
    final destination = await _selectImportDestination();
    if (destination == null) {
      return;
    }

    try {
      final xFile = await openFile(
        acceptedTypeGroups: [
          _fileType(loc.importExportJsonDocument, ['json'], ['public.json']),
        ],
      );
      if (xFile == null || !mounted) {
        return;
      }

      setState(() {
        _isLoading = true;
        _statusMessage = loc.importExportImportingJson;
      });

      final jsonText = KeyNestImportExportService.decodeImportText(
        await xFile.readAsBytes(),
      );
      final result = await KeyNestImportExportService.importJsonText(
        kdbxBloc: kdbxBloc,
        targetFile: destination.file,
        targetGroup: destination.group,
        jsonText: jsonText,
      );

      if (!mounted) {
        return;
      }
      if (result.success) {
        _showSnack(
          result.message ?? loc.importExportJsonImported(result.count),
        );
      } else {
        _showSnack(
          result.message ?? loc.importExportImportFailed,
          isError: true,
        );
      }
    } catch (e) {
      if (mounted) {
        _showSnack(loc.importExportImportError('$e'), isError: true);
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<({String password, Uint8List? keyFileBytes})?>
  _promptImportCredentialsDialog({required String title}) async {
    final loc = context.loc;
    final controller = TextEditingController();
    Uint8List? selectedKeyBytes;
    String? selectedKeyName;

    try {
      return await showDialog<({String password, Uint8List? keyFileBytes})>(
        context: context,
        builder: (dialogCtx) {
          return StatefulBuilder(
            builder: (dialogCtx, setDialogState) {
              final isDark = Theme.of(dialogCtx).brightness == Brightness.dark;
              return AlertDialog(
                title: Text(title),
                content: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: KeyNestPlatform.isDesktopOrWeb
                        ? 460
                        : double.infinity,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(loc.importExportCredentialsMessage),
                      const SizedBox(height: 16),
                      PasswordInputField(
                        controller: controller,
                        autofocus: true,
                        labelText: loc.inputMasterPasswordText,
                      ),
                      const SizedBox(height: 12),
                      // Key file row
                      Container(
                        padding: const EdgeInsets.fromLTRB(14, 6, 8, 6),
                        decoration: BoxDecoration(
                          color: KeyNestTokens.hover(isDark),
                          borderRadius: BorderRadius.circular(
                            KeyNestTokens.radiusCompact,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              KeyNestSymbols.key,
                              size: 20,
                              color: selectedKeyBytes == null
                                  ? KeyNestTokens.textSecondaryFor(isDark)
                                  : KeyNestTokens.primaryColorFor(isDark),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                selectedKeyBytes == null
                                    ? loc.importExportNoKeyFile
                                    : (selectedKeyName ??
                                          loc.importExportKeyFileSelected),
                                style: Theme.of(dialogCtx).textTheme.titleSmall
                                    ?.copyWith(
                                      color: selectedKeyBytes == null
                                          ? KeyNestTokens.textSecondaryFor(
                                              isDark,
                                            )
                                          : null,
                                    ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            if (selectedKeyBytes != null)
                              IconButton(
                                tooltip: loc.importExportRemoveKeyFile,
                                icon: const Icon(
                                  KeyNestSymbols.close,
                                  size: 18,
                                ),
                                onPressed: () => setDialogState(() {
                                  selectedKeyBytes = null;
                                  selectedKeyName = null;
                                }),
                              )
                            else
                              Builder(
                                builder: (btnCtx) => TextButton(
                                  onPressed: () async {
                                    if (KeyNestPlatform.isDesktopOrWeb) {
                                      final res =
                                          await showDesktopKeyFileSelectionPopover(
                                            anchorContext: btnCtx,
                                            currentFileName: selectedKeyName,
                                          );
                                      if (res != null) {
                                        setDialogState(() {
                                          if (res.cleared) {
                                            selectedKeyBytes = null;
                                            selectedKeyName = null;
                                          } else {
                                            selectedKeyBytes = res.bytes;
                                            selectedKeyName = res.name;
                                          }
                                        });
                                      }
                                      return;
                                    }

                                    try {
                                      if (KeyNestPlatform.isIOS ||
                                          KeyNestPlatform.isAndroid) {
                                        await FilePickerWritable().openFile((
                                          fileInfo,
                                          file,
                                        ) async {
                                          final bytes = await file
                                              .readAsBytes();
                                          try {
                                            KeyNestKeyFile.parse(
                                              bytes,
                                              fileName: fileInfo.fileName,
                                            );
                                            setDialogState(() {
                                              selectedKeyBytes = bytes;
                                              selectedKeyName =
                                                  fileInfo.fileName;
                                            });
                                          } on KeyFileValidationException catch (
                                            e
                                          ) {
                                            if (dialogCtx.mounted) {
                                              await DialogUtils.showSimpleAlertDialog(
                                                dialogCtx,
                                                loc.importExportInvalidKeyFile,
                                                e.message,
                                                routeAppend: 'invalidKeyFile',
                                              );
                                            }
                                          }
                                          return fileInfo;
                                        });
                                      } else {
                                        final typeGroup = _fileType(
                                          loc.importExportFileTypeKeyFiles,
                                          ['key', 'keyx', 'xml', 'bin', 'txt'],
                                          ['public.data'],
                                        );
                                        final file = await openFile(
                                          acceptedTypeGroups: [typeGroup],
                                        );
                                        if (file != null) {
                                          final bytes = await file
                                              .readAsBytes();
                                          try {
                                            KeyNestKeyFile.parse(
                                              bytes,
                                              fileName: file.name,
                                            );
                                            setDialogState(() {
                                              selectedKeyBytes = bytes;
                                              selectedKeyName = file.name;
                                            });
                                          } on KeyFileValidationException catch (
                                            e
                                          ) {
                                            if (dialogCtx.mounted) {
                                              await DialogUtils.showSimpleAlertDialog(
                                                dialogCtx,
                                                loc.importExportInvalidKeyFile,
                                                e.message,
                                                routeAppend: 'invalidKeyFile',
                                              );
                                            }
                                          }
                                        }
                                      }
                                    } catch (_) {}
                                  },
                                  child: Text(loc.importExportBrowse),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(dialogCtx).pop(),
                    child: Text(loc.cancel),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if (controller.text.isEmpty && selectedKeyBytes == null) {
                        return;
                      }
                      Navigator.of(dialogCtx).pop((
                        password: controller.text,
                        keyFileBytes: selectedKeyBytes,
                      ));
                    },
                    child: Text(loc.importExportUnlockAndMerge),
                  ),
                ],
              );
            },
          );
        },
      );
    } finally {
      controller.clear();
      controller.dispose();
    }
  }

  void _showSnack(String text, {bool isError = false}) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(keyNestStatusSnackBar(text, isError: isError));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final accentColor = isDark
        ? KeyNestPalette.primaryDark
        : KeyNestPalette.primary;
    final loc = context.loc;

    return Scaffold(
      backgroundColor: isDark ? KeyNestPalette.bgDark : KeyNestPalette.bgLight,
      appBar: AppBar(
        title: Text(loc.importExportTitle),
        elevation: 0,
        backgroundColor: Colors.transparent,
        actions: [
          if (KeyNestPlatform.isDesktopOrWeb)
            IconButton(
              icon: const Icon(KeyNestSymbols.close),
              tooltip: loc.close,
              onPressed: () => Navigator.of(context).pop(),
            ),
        ],
      ),
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: [
              // SECTION: EXPORT
              KeyNestFieldGroup(
                title: loc.commonExport,
                margin: const EdgeInsets.only(bottom: 24),
                children: [
                  _buildTile(
                    icon: KeyNestSymbols.shield,
                    iconColor: accentColor,
                    title: loc.importExportExportKdbxTitle,
                    badge: loc.importExportBadgeEncrypted,
                    badgeColor: accentColor,
                    subtitle: loc.importExportExportKdbxSubtitle,
                    actionLabel: loc.importExportExportKdbx,
                    onAction: _exportKdbx,
                  ),
                  _buildTile(
                    icon: KeyNestSymbols.tableChart,
                    iconColor: accentColor,
                    title: loc.importExportExportCsvTitle,
                    badge: loc.importExportBadgeUnencrypted,
                    badgeColor: KeyNestPalette.warningColorFor(isDark),
                    subtitle: loc.importExportExportCsvSubtitle,
                    actionLabel: loc.importExportExportCsv,
                    onAction: _exportCsv,
                  ),
                  _buildTile(
                    icon: KeyNestSymbols.code,
                    iconColor: accentColor,
                    title: loc.importExportExportJsonTitle,
                    badge: loc.importExportBadgeUnencrypted,
                    badgeColor: KeyNestPalette.warningColorFor(isDark),
                    subtitle: loc.importExportExportJsonSubtitle,
                    actionLabel: loc.importExportExportJson,
                    onAction: _exportJson,
                  ),
                ],
              ),

              // SECTION: IMPORT
              KeyNestFieldGroup(
                title: loc.commonImport,
                margin: EdgeInsets.zero,
                children: [
                  _buildTile(
                    icon: KeyNestSymbols.folderZip,
                    iconColor: accentColor,
                    title: loc.importExportImportKdbxTitle,
                    subtitle: loc.importExportImportKdbxSubtitle,
                    actionLabel: loc.importExportSelectKdbx,
                    onAction: _importKdbx,
                  ),
                  _buildTile(
                    icon: KeyNestSymbols.tableChart,
                    iconColor: accentColor,
                    title: loc.importExportImportCsvTitle,
                    badge: loc.importExportBadgeUnified,
                    badgeColor: KeyNestPalette.successColorFor(isDark),
                    subtitle: loc.importExportImportCsvSubtitle,
                    actionLabel: loc.importExportImportCsv,
                    onAction: _startUnifiedCsvImport,
                  ),
                  _buildTile(
                    icon: KeyNestSymbols.code,
                    iconColor: accentColor,
                    title: loc.importExportJsonDocument,
                    subtitle: loc.importExportImportJsonSubtitle,
                    actionLabel: loc.importExportImportJson,
                    onAction: _importJson,
                  ),
                ],
              ),
            ],
          ),

          if (_isLoading)
            Container(
              color: Colors.black45,
              alignment: Alignment.center,
              child: KeyNestCard(
                margin: const EdgeInsets.all(24),
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const KeyNestLoader(),
                    const SizedBox(height: 20),
                    Text(
                      _statusMessage ?? loc.importExportProcessing,
                      style: theme.textTheme.titleSmall,
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTile({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required String actionLabel,
    required VoidCallback onAction,
    String? badge,
    Color? badgeColor,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 2,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(title, style: theme.textTheme.titleSmall),
            if (badge != null)
              Text(
                badge,
                style: theme.textTheme.labelSmall?.copyWith(
                  letterSpacing: 0.4,
                  color: badgeColor,
                ),
              ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          subtitle,
          style: theme.textTheme.bodySmall?.copyWith(
            color: KeyNestTokens.textSecondaryFor(isDark),
          ),
        ),
      ],
    );
    final action = FilledButton(
      onPressed: _isLoading ? null : onAction,
      style: FilledButton.styleFrom(
        backgroundColor: KeyNestTokens.hover(isDark),
        foregroundColor: KeyNestTokens.textPrimaryFor(isDark),
        // Six of them on one page: small to look at, not to touch.
        minimumSize: const Size(64, 40),
        padding: const EdgeInsets.symmetric(horizontal: 18),
        tapTargetSize: MaterialTapTargetSize.padded,
      ),
      child: Text(actionLabel),
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        // The button moves below before it squeezes the text into a column.
        final isNarrow =
            constraints.maxWidth < MediaQuery.textScalerOf(context).scale(440);
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: isNarrow
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.center,
            children: [
              KeyNestCompactIconTile(
                icon: icon,
                tint: iconColor,
                containerColor: iconColor.withValues(alpha: 0.12),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: isNarrow
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [text, const SizedBox(height: 8), action],
                      )
                    : text,
              ),
              if (!isNarrow) ...[const SizedBox(width: 16), action],
            ],
          ),
        );
      },
    );
  }
}

/// iOS knows files by type identifier and refuses groups without any.
XTypeGroup _fileType(
  String label,
  List<String> extensions,
  List<String> iosTypes,
) => XTypeGroup(
  label: label,
  extensions: extensions,
  uniformTypeIdentifiers: KeyNestPlatform.isIOS ? iosTypes : null,
);
