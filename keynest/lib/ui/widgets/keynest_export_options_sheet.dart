import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/services/keynest_import_export_service.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/master_password_change.dart';
import 'package:keynest/ui/widgets/keynest_form_rows.dart';
import 'package:keynest/ui/widgets/keynest_key_file_creation_section.dart';
import 'package:keynest/ui/widgets/keynest_notice.dart';
import 'package:keynest/utils/constants.dart';
import 'package:keynest/utils/item_type_helper.dart';
import 'package:keynest/utils/loc.dart';
import 'package:keynest/utils/platform.dart';

enum KeyNestExportFormat {
  kdbx,
  csv,
  json,
}

class KeyNestExportConfig {
  const KeyNestExportConfig({
    required this.file,
    required this.selection,
    this.newMasterPassword,
    this.newKeyFileBytes,
  });

  final KdbxFile file;
  final KeyNestExportSelection selection;
  final String? newMasterPassword;
  final Uint8List? newKeyFileBytes;
}

/// A bottom sheet that allows users to configure:
/// 1. Vault selection (supports single vault or multi-vault cross-vault selection)
/// 2. Scope: Entire vault, specific folder (and nested subfolders), or selected entries
/// 3. Setting & confirming new master password (for KDBX)
/// 4. Warning banner for unencrypted CSV/JSON exports
class KeyNestExportOptionsSheet extends StatefulWidget {
  const KeyNestExportOptionsSheet({
    super.key,
    required this.kdbxBloc,
    required this.format,
    required this.initialFile,
  });

  final KdbxBloc kdbxBloc;
  final KeyNestExportFormat format;
  final KdbxFile initialFile;

  static Future<KeyNestExportConfig?> show(
    BuildContext context, {
    required KdbxBloc kdbxBloc,
    required KeyNestExportFormat format,
    KdbxFile? initialFile,
  }) {
    final files = kdbxBloc.openedFilesKdbx;
    if (files.isEmpty) {
      return Future.value(null);
    }
    final targetFile = initialFile ?? files.first;

    if (KeyNestPlatform.isDesktopOrWeb) {
      return showDialog<KeyNestExportConfig>(
        context: context,
        builder: (ctx) => Dialog(
          insetPadding: const EdgeInsets.all(24),
          clipBehavior: Clip.antiAlias,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520, maxHeight: 680),
            child: KeyNestExportOptionsSheet(
              kdbxBloc: kdbxBloc,
              format: format,
              initialFile: targetFile,
            ),
          ),
        ),
      );
    }

    return showModalBottomSheet<KeyNestExportConfig>(
      context: context,
      isScrollControlled: true,
      clipBehavior: Clip.antiAlias,
      builder: (ctx) => KeyNestExportOptionsSheet(
        kdbxBloc: kdbxBloc,
        format: format,
        initialFile: targetFile,
      ),
    );
  }

  @override
  State<KeyNestExportOptionsSheet> createState() =>
      _KeyNestExportOptionsSheetState();
}

class _KeyNestExportOptionsSheetState extends State<KeyNestExportOptionsSheet> {
  KdbxFile? _selectedFile;
  KeyNestExportScope _scope = KeyNestExportScope.entireVault;
  KdbxGroup? _selectedFolder;
  final Map<String, KdbxEntry> _selectedEntries = {};
  String _searchQuery = '';

  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final TextEditingController _verifyPasswordController =
      TextEditingController();

  bool _obscureNew = true;
  bool _obscureConfirm = true;
  bool _obscureVerify = true;
  bool _isVerifying = false;
  String? _errorMessage;
  final KeyNestKeyFileCreationController _keyFileController =
      KeyNestKeyFileCreationController();

  static String _entryKey(KdbxEntry e) =>
      '${e.file.body.rootGroup.uuid.uuid}:${e.uuid.uuid}';

  @override
  void initState() {
    super.initState();
    _selectedFile = widget.initialFile;
    _selectedFolder = _selectedFile?.body.rootGroup;
  }

  @override
  void dispose() {
    _newPasswordController.clear();
    _confirmPasswordController.clear();
    _verifyPasswordController.clear();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    _verifyPasswordController.dispose();
    _keyFileController.dispose();
    super.dispose();
  }

  /// The folder the menu shows, which is the first one until one is chosen.
  KdbxGroup? get _effectiveFolder =>
      _selectedFolder ??
      (_selectedFile ?? widget.kdbxBloc.openedFilesKdbx.firstOrNull)
          ?.body
          .rootGroup;

  /// The vault the export is taken from. Its master password is asked for.
  KdbxFile get _targetVault =>
      switch (_scope) {
        KeyNestExportScope.entireVault => _selectedFile,
        KeyNestExportScope.folder => _effectiveFolder?.file,
        KeyNestExportScope.selectedEntries =>
          _selectedEntries.values.firstOrNull?.file ?? _selectedFile,
      } ??
      widget.initialFile;

  void _onVaultChanged(KdbxFile? file) {
    setState(() {
      _selectedFile = file;
      _selectedFolder = file?.body.rootGroup;
      _errorMessage = null;
    });
  }

  List<_FolderItem> _flattenFolders(
    KdbxGroup root, {
    int depth = 0,
    String? vaultName,
  }) {
    final items = <_FolderItem>[];
    if (!KeyNestItemTypeHelper.isTrashOrRecycleBin(root)) {
      items.add(_FolderItem(group: root, depth: depth, vaultName: vaultName));
      final sortedChildren = KeyNestItemTypeHelper.sortGroupsWithTrashLast(
        root.groups,
      );
      for (final child in sortedChildren) {
        if (!KeyNestItemTypeHelper.isTrashOrRecycleBin(child)) {
          items.addAll(
            _flattenFolders(child, depth: depth + 1, vaultName: vaultName),
          );
        }
      }
    }
    return items;
  }

  List<KdbxEntry> _getAllActiveEntries([KdbxFile? target]) {
    if (target != null) {
      return target.body.rootGroup
          .getAllEntries()
          .where((e) => !KeyNestItemTypeHelper.isEntryInTrash(e))
          .toList();
    }
    if (_selectedFile != null) {
      return _selectedFile!.body.rootGroup
          .getAllEntries()
          .where((e) => !KeyNestItemTypeHelper.isEntryInTrash(e))
          .toList();
    }
    return widget.kdbxBloc.openedFilesKdbx
        .expand((f) => f.body.rootGroup.getAllEntries())
        .where((e) => !KeyNestItemTypeHelper.isEntryInTrash(e))
        .toList();
  }

  Future<void> _handleSubmit() async {
    final loc = context.loc;
    setState(() => _errorMessage = null);

    // Validate Scope Selection
    final KeyNestExportSelection selection;
    switch (_scope) {
      case KeyNestExportScope.entireVault:
        final all = _getAllActiveEntries();
        if (all.isEmpty) {
          setState(() => _errorMessage = loc.exportOptionsVaultEmpty);
          return;
        }
        if (_selectedFile != null) {
          selection = const KeyNestExportSelection.entireVault();
        } else {
          selection = KeyNestExportSelection.entries(all);
        }
        break;

      case KeyNestExportScope.folder:
        final folder = _effectiveFolder;
        if (folder == null) {
          setState(() => _errorMessage = loc.exportOptionsNoFolder);
          return;
        }
        final folderEntries = folder
            .getAllEntries()
            .where((e) => !KeyNestItemTypeHelper.isEntryInTrash(e))
            .toList();
        if (folderEntries.isEmpty) {
          setState(() => _errorMessage = loc.exportOptionsFolderEmpty);
          return;
        }
        selection = KeyNestExportSelection.folder(folder);
        break;

      case KeyNestExportScope.selectedEntries:
        if (_selectedEntries.isEmpty) {
          setState(() => _errorMessage = loc.exportOptionsNoEntries);
          return;
        }
        selection = KeyNestExportSelection.entries(
          _selectedEntries.values.toList(),
        );
        break;
    }

    // Validate KDBX Master Passwords and Key File
    String? newPassword;
    if (widget.format == KeyNestExportFormat.kdbx) {
      newPassword = _newPasswordController.text;
      final confirmPass = _confirmPasswordController.text;

      // Without a password the key file alone protects the export.
      if (newPassword.isNotEmpty &&
          newPassword.length < AppConstants.minMasterPasswordLength) {
        setState(() => _errorMessage = loc.masterPasswordTooShort);
        return;
      }

      final keyFileOk = await _keyFileController.validateAndEnsureSaved(
        context: context,
        defaultBaseName: _selectedFile != null
            ? KeyNestVaultScope.cleanVaultName(widget.kdbxBloc, _selectedFile!)
            : 'keynest_export',
      );
      if (!keyFileOk || !mounted) {
        return;
      }

      final effectiveKeyBytes = _keyFileController.effectiveKeyFileBytes;

      if (newPassword.isEmpty && effectiveKeyBytes == null) {
        setState(() => _errorMessage = loc.exportOptionsNoCredentials);
        return;
      }

      if (newPassword.isNotEmpty && newPassword != confirmPass) {
        setState(() => _errorMessage = loc.exportOptionsPasswordMismatch);
        return;
      }
    } else {
      // Require Master Password re-verification before unencrypted CSV/JSON export
      final targetVault = _targetVault;
      final currentPass = _verifyPasswordController.text;
      setState(() => _isVerifying = true);
      final isValid = await MasterPasswordChangeScreen.validateCurrentPassword(
        kdbxBloc: widget.kdbxBloc,
        file: targetVault,
        currentPassword: currentPass,
      );
      if (!mounted) {
        return;
      }
      setState(() => _isVerifying = false);
      if (!isValid) {
        final vaultName = KeyNestVaultScope.cleanVaultName(
          widget.kdbxBloc,
          targetVault,
        );
        setState(
          () => _errorMessage = currentPass.isEmpty
              ? loc.exportOptionsPasswordMissing(vaultName)
              : loc.exportOptionsPasswordIncorrect(vaultName),
        );
        return;
      }
      _verifyPasswordController.clear();
    }

    if (!mounted) {
      return;
    }
    Navigator.of(context).pop(
      KeyNestExportConfig(
        file: _targetVault,
        selection: selection,
        newMasterPassword: newPassword,
        newKeyFileBytes: _keyFileController.effectiveKeyFileBytes,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final openedFiles = widget.kdbxBloc.openedFilesKdbx;
    final loc = context.loc;

    final List<_FolderItem> folders;
    if (_selectedFile != null) {
      folders = _flattenFolders(_selectedFile!.body.rootGroup);
    } else {
      folders = openedFiles
          .expand(
            (f) => _flattenFolders(
              f.body.rootGroup,
              vaultName: KeyNestVaultScope.cleanVaultName(widget.kdbxBloc, f),
            ),
          )
          .toList();
    }

    final allEntries = _getAllActiveEntries();

    final filteredEntries = _searchQuery.isEmpty
        ? allEntries
        : allEntries.where((e) {
            final title = e.getString(KdbxKeyCommon.TITLE)?.getText() ?? '';
            final user = e.getString(KdbxKeyCommon.USER_NAME)?.getText() ?? '';
            final vaultName = openedFiles.length > 1
                ? KeyNestVaultScope.cleanVaultName(widget.kdbxBloc, e.file)
                : '';
            return title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                user.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                vaultName.toLowerCase().contains(_searchQuery.toLowerCase());
          }).toList();

    final isDesktop = KeyNestPlatform.isDesktopOrWeb;
    const gap = SizedBox(height: 24);

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.90,
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (!isDesktop)
                Center(
                  child: Container(
                    margin: const EdgeInsets.only(top: 12),
                    width: 32,
                    height: 4,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.outlineVariant,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 12, 16),
                child: KeyNestDialogHeader(
                  icon: switch (widget.format) {
                    KeyNestExportFormat.kdbx => KeyNestSymbols.shield,
                    KeyNestExportFormat.csv => KeyNestSymbols.tableChart,
                    KeyNestExportFormat.json => KeyNestSymbols.code,
                  },
                  shape: KeyNestShape.squircle,
                  title: switch (widget.format) {
                    KeyNestExportFormat.kdbx => loc.importExportExportKdbxTitle,
                    KeyNestExportFormat.csv => loc.importExportExportCsvTitle,
                    KeyNestExportFormat.json => loc.importExportExportJsonTitle,
                  },
                  subtitle: loc.exportOptionsSubtitle,
                  onClose: () => Navigator.of(context).pop(),
                ),
              ),

              // Scrollable Body
              Flexible(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                  shrinkWrap: true,
                  children: [
                    if (_errorMessage != null) ...[
                      KeyNestNotice(
                        message: _errorMessage!,
                        tone: KeyNestSemanticTone.error,
                      ),
                      gap,
                    ],
                    if (openedFiles.length > 1) ...[
                      _buildVaultChoice(openedFiles),
                      gap,
                    ],
                    _buildScopeChoice(allEntries.length),
                    gap,
                    if (_scope == KeyNestExportScope.folder) ...[
                      _buildFolderChoice(folders, isDark),
                      gap,
                    ],
                    if (_scope == KeyNestExportScope.selectedEntries) ...[
                      _buildEntriesChoice(
                        allEntries,
                        filteredEntries,
                        showsVault: openedFiles.length > 1,
                        isDark: isDark,
                      ),
                      gap,
                    ],
                    if (widget.format != KeyNestExportFormat.kdbx)
                      ..._buildPlaintextSection()
                    else
                      ..._buildKdbxSection(isDark),
                  ],
                ),
              ),

              // Bottom Action Buttons
              Divider(height: 1, color: KeyNestTokens.hairline(isDark)),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                child: _buildActions(isDesktop),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActions(bool isDesktop) {
    final loc = context.loc;
    final cancel = TextButton(
      onPressed: () => Navigator.of(context).pop(),
      child: Text(loc.cancel),
    );
    final export = FilledButton(
      onPressed: _handleSubmit,
      child: Text(
        switch (widget.format) {
          KeyNestExportFormat.kdbx => loc.importExportExportKdbx,
          KeyNestExportFormat.csv => loc.importExportExportCsv,
          KeyNestExportFormat.json => loc.importExportExportJson,
        },
      ),
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        if (isDesktop) cancel else Expanded(child: cancel),
        const SizedBox(width: 8),
        if (isDesktop) export else Expanded(child: export),
      ],
    );
  }

  Widget _buildVaultChoice(List<KdbxFile> openedFiles) {
    final loc = context.loc;
    return KeyNestFieldGroup(
      title: loc.commonVault,
      margin: EdgeInsets.zero,
      children: [
        KeyNestRadioRow(
          icon: KeyNestSymbols.allInclusive,
          title: _selectedEntries.isEmpty
              ? loc.exportOptionsAllOpenVaults(openedFiles.length)
              : loc.exportOptionsAllOpenVaultsSelected(
                  openedFiles.length,
                  _selectedEntries.length,
                ),
          isSelected: _selectedFile == null,
          onTap: () => _onVaultChanged(null),
        ),
        ...openedFiles.map((f) {
          final name = KeyNestVaultScope.cleanVaultName(widget.kdbxBloc, f);
          final vaultSelectedCount = _selectedEntries.values
              .where((e) => e.file == f)
              .length;
          return KeyNestRadioRow(
            icon: KeyNestSymbols.lock,
            title: vaultSelectedCount > 0
                ? loc.exportOptionsVaultSelected(name, vaultSelectedCount)
                : name,
            isSelected: f == _selectedFile,
            onTap: () => _onVaultChanged(f),
          );
        }),
      ],
    );
  }

  Widget _buildScopeChoice(int entryCount) {
    final loc = context.loc;
    KeyNestRadioRow option(
      KeyNestExportScope scope,
      String title,
      String subtitle,
      IconData icon,
    ) => KeyNestRadioRow(
      icon: icon,
      title: title,
      subtitle: subtitle,
      isSelected: _scope == scope,
      onTap: () => setState(() => _scope = scope),
    );
    return KeyNestFieldGroup(
      title: loc.exportOptionsScopeHeader,
      margin: EdgeInsets.zero,
      children: [
        option(
          KeyNestExportScope.entireVault,
          _selectedFile == null
              ? loc.exportOptionsScopeAllVaults
              : loc.exportOptionsScopeEntireVault,
          loc.exportOptionsItemCount(entryCount),
          KeyNestSymbols.allInbox,
        ),
        option(
          KeyNestExportScope.folder,
          loc.commonFolder,
          loc.exportOptionsScopeFolderSubtitle,
          KeyNestSymbols.folder,
        ),
        option(
          KeyNestExportScope.selectedEntries,
          loc.exportOptionsScopeSelected,
          loc.exportOptionsChosenCount(_selectedEntries.length),
          KeyNestSymbols.checklist,
        ),
      ],
    );
  }

  Widget _buildFolderChoice(List<_FolderItem> folders, bool isDark) {
    final loc = context.loc;
    final theme = Theme.of(context);
    return KeyNestFieldGroup(
      title: loc.commonFolder,
      margin: EdgeInsets.zero,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 12, 4),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<KdbxGroup>(
              isExpanded: true,
              value: _effectiveFolder,
              icon: const Icon(KeyNestSymbols.expandMore, size: 20),
              borderRadius: BorderRadius.circular(KeyNestTokens.radiusCompact),
              dropdownColor: theme.popupMenuTheme.color,
              style: theme.textTheme.titleSmall?.copyWith(
                color: KeyNestTokens.textPrimaryFor(isDark),
              ),
              items: folders.map((folderItem) {
                final g = folderItem.group;
                final name = g.name.get() ?? loc.importExportRootFolder;
                final prefix = folderItem.vaultName != null
                    ? '[${folderItem.vaultName}] '
                    : '';
                final count = g
                    .getAllEntries()
                    .where((e) => !KeyNestItemTypeHelper.isEntryInTrash(e))
                    .length;
                return DropdownMenuItem<KdbxGroup>(
                  value: g,
                  child: Row(
                    children: [
                      // Deeper folders stay readable on a phone.
                      SizedBox(width: 12.0 * folderItem.depth.clamp(0, 6)),
                      Icon(
                        KeyNestSymbols.folder,
                        size: 20,
                        color: KeyNestTokens.textSecondaryFor(isDark),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          loc.exportOptionsFolderItemCount(
                            '$prefix$name',
                            count,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
              onChanged: (newFolder) {
                if (newFolder != null) {
                  setState(() => _selectedFolder = newFolder);
                }
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEntriesChoice(
    List<KdbxEntry> allEntries,
    List<KdbxEntry> filteredEntries, {
    required bool showsVault,
    required bool isDark,
  }) {
    final loc = context.loc;
    final theme = Theme.of(context);
    final secondary = KeyNestTokens.textSecondaryFor(isDark);
    return KeyNestFieldGroup(
      title: loc.exportOptionsEntriesHeader,
      margin: EdgeInsets.zero,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextButton(
            onPressed: () {
              setState(() {
                for (final e in allEntries) {
                  _selectedEntries[_entryKey(e)] = e;
                }
              });
            },
            child: Text(loc.commonSelectAll),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                if (_selectedFile != null) {
                  _selectedEntries.removeWhere(
                    (_, e) => e.file == _selectedFile,
                  );
                } else {
                  _selectedEntries.clear();
                }
              });
            },
            child: Text(loc.clear),
          ),
        ],
      ),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Icon(KeyNestSymbols.search, size: 20, color: secondary),
              const SizedBox(width: 14),
              Expanded(
                child: TextField(
                  decoration: keyNestInlineInput(loc.exportOptionsSearchHint),
                  onChanged: (val) => setState(() => _searchQuery = val.trim()),
                ),
              ),
            ],
          ),
        ),
        ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 220),
          child: filteredEntries.isEmpty
              ? Padding(
                  padding: const EdgeInsets.all(20),
                  child: Text(
                    loc.exportOptionsNoResults,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: secondary,
                    ),
                  ),
                )
              : ListView.builder(
                  shrinkWrap: true,
                  itemCount: filteredEntries.length,
                  itemBuilder: (ctx, idx) {
                    final entry = filteredEntries[idx];
                    final title =
                        entry.getString(KdbxKeyCommon.TITLE)?.getText() ??
                        loc.exportOptionsUntitled;
                    final user =
                        entry.getString(KdbxKeyCommon.USER_NAME)?.getText() ??
                        '';
                    final vaultName = showsVault
                        ? KeyNestVaultScope.cleanVaultName(
                            widget.kdbxBloc,
                            entry.file,
                          )
                        : '';
                    final subtitle = [
                      if (vaultName.isNotEmpty) vaultName,
                      if (user.isNotEmpty) user,
                    ].join(' • ');

                    return CheckboxListTile(
                      dense: true,
                      contentPadding: const EdgeInsets.only(left: 16, right: 8),
                      value: _selectedEntries.containsKey(_entryKey(entry)),
                      title: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall,
                      ),
                      subtitle: subtitle.isNotEmpty
                          ? Text(
                              subtitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: secondary,
                              ),
                            )
                          : null,
                      onChanged: (val) {
                        setState(() {
                          if (val == true) {
                            _selectedEntries[_entryKey(entry)] = entry;
                          } else {
                            _selectedEntries.remove(_entryKey(entry));
                          }
                        });
                      },
                    );
                  },
                ),
        ),
      ],
    );
  }

  /// CSV and JSON: the warning, and the password that authorizes the export.
  List<Widget> _buildPlaintextSection() => [
    KeyNestNotice(
      title: context.loc.exportOptionsUnencryptedTitle,
      message: widget.format == KeyNestExportFormat.csv
          ? context.loc.exportOptionsUnencryptedCsv
          : context.loc.exportOptionsUnencryptedJson,
      tone: KeyNestSemanticTone.warning,
    ),
    const SizedBox(height: 24),
    KeyNestSectionLabel(context.loc.exportOptionsConfirmHeader),
    _buildPasswordField(
      controller: _verifyPasswordController,
      label: context.loc.exportOptionsConfirmLabel(
        KeyNestVaultScope.cleanVaultName(widget.kdbxBloc, _targetVault),
      ),
      icon: KeyNestSymbols.lock,
      isObscured: _obscureVerify,
      isEnabled: !_isVerifying,
      onToggle: () => setState(() => _obscureVerify = !_obscureVerify),
    ),
  ];

  /// KDBX: password and key file of the new vault.
  List<Widget> _buildKdbxSection(bool isDark) => [
    KeyNestSectionLabel(context.loc.exportOptionsNewPasswordHeader),
    Padding(
      padding: const EdgeInsets.fromLTRB(6, 0, 6, 12),
      child: Text(
        context.loc.exportOptionsNewPasswordHint,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: KeyNestTokens.textSecondaryFor(isDark),
        ),
      ),
    ),
    _buildPasswordField(
      controller: _newPasswordController,
      label: context.loc.exportOptionsNewPasswordLabel,
      icon: KeyNestSymbols.key,
      isObscured: _obscureNew,
      onToggle: () => setState(() => _obscureNew = !_obscureNew),
    ),
    const SizedBox(height: 12),
    _buildPasswordField(
      controller: _confirmPasswordController,
      label: context.loc.exportOptionsConfirmPasswordLabel,
      icon: KeyNestSymbols.checkCircle,
      isObscured: _obscureConfirm,
      onToggle: () => setState(() => _obscureConfirm = !_obscureConfirm),
    ),
    const SizedBox(height: 16),
    KeyNestFieldGroup(
      margin: EdgeInsets.zero,
      children: [
        KeyNestKeyFileCreationSection(
          controller: _keyFileController,
          getVaultName: () => _selectedFile != null
              ? KeyNestVaultScope.cleanVaultName(
                  widget.kdbxBloc,
                  _selectedFile!,
                )
              : 'keynest_export',
        ),
      ],
    ),
  ];

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required bool isObscured,
    required VoidCallback onToggle,
    bool isEnabled = true,
  }) => TextFormField(
    controller: controller,
    obscureText: isObscured,
    enableSuggestions: false,
    autocorrect: false,
    enabled: isEnabled,
    decoration: InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, size: 20),
      suffixIcon: IconButton(
        tooltip: isObscured
            ? context.loc.exportOptionsShowPassword
            : context.loc.exportOptionsHidePassword,
        icon: Icon(
          isObscured ? KeyNestSymbols.visibility : KeyNestSymbols.visibilityOff,
          size: 20,
        ),
        onPressed: onToggle,
      ),
    ),
  );
}

class _FolderItem {
  _FolderItem({
    required this.group,
    required this.depth,
    this.vaultName,
  });

  final KdbxGroup group;
  final int depth;
  final String? vaultName;
}
