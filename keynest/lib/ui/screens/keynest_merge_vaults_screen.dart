// ignore_for_file: use_build_context_synchronously, always_put_control_body_on_new_line, unawaited_futures, deprecated_member_use
import 'package:flutter/material.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/services/keynest_vault_merge_engine.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/keynest_vault_manager_screen.dart';
import 'package:keynest/ui/widgets/keynest_form_rows.dart';
import 'package:keynest/ui/widgets/primary_button.dart';
import 'package:keynest/utils/dialog_utils.dart';
import 'package:keynest/utils/item_type_helper.dart';
import 'package:keynest/utils/platform.dart';
import 'package:provider/provider.dart';

/// Dedicated Vault Merge screen accessible from Settings.
class KeyNestMergeVaultsScreen extends StatefulWidget {
  const KeyNestMergeVaultsScreen({super.key});

  static Route<void> route() {
    if (KeyNestPlatform.isDesktopOrWeb) {
      return KeyNestDesktopDialogRoute<void>(
        settings: const RouteSettings(name: '/merge_vaults'),
        maxWidth: 540,
        maxHeight: 620,
        builder: (_) => const KeyNestMergeVaultsScreen(),
      );
    }
    return MaterialPageRoute<void>(
      settings: const RouteSettings(name: '/merge_vaults'),
      builder: (_) => const KeyNestMergeVaultsScreen(),
    );
  }

  @override
  State<KeyNestMergeVaultsScreen> createState() =>
      _KeyNestMergeVaultsScreenState();
}

class _KeyNestMergeVaultsScreenState extends State<KeyNestMergeVaultsScreen> {
  KdbxFile? _selectedDestinationVault;
  final Set<KdbxFile> _selectedSourceVaults = {};
  VaultMergeDuplicateStrategy _strategy =
      VaultMergeDuplicateStrategy.smartMerge;
  bool _closeSourceVaultsAfterMerge = false;
  bool _isMerging = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final kdbxBloc = context.watch<KdbxBloc>();
    final vaults = kdbxBloc.openedFilesKdbx;

    // Initialize destination if not yet set
    if (_selectedDestinationVault == null && vaults.isNotEmpty) {
      _selectedDestinationVault = vaults.first;
    }

    // Default select all other vaults as sources if none selected yet
    if (_selectedSourceVaults.isEmpty && vaults.length > 1) {
      _selectedSourceVaults.addAll(
        vaults.where((v) => v != _selectedDestinationVault),
      );
    }
  }

  String _getVaultName(KdbxFile file, KdbxBloc kdbxBloc) {
    return KeyNestVaultScope.cleanVaultName(kdbxBloc, file);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final kdbxBloc = context.watch<KdbxBloc>();
    final openedVaults = kdbxBloc.openedFilesKdbx;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Merge KDBX Vaults'),
        actions: [
          if (KeyNestPlatform.isDesktopOrWeb)
            IconButton(
              icon: const Icon(KeyNestSymbols.close),
              tooltip: 'Close',
              onPressed: () => Navigator.of(context).pop(),
            ),
        ],
      ),
      body: _isMerging
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const KeyNestLoader(),
                  const SizedBox(height: 20),
                  Text('Merging vaults...', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(
                    'Preserving folders, attachments, and entry fields',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: KeyNestTokens.textSecondaryFor(isDark),
                    ),
                  ),
                ],
              ),
            )
          : openedVaults.length < 2
          ? _buildInsufficientVaultsView(context, isDark, openedVaults.length)
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              children: [
                // Overview banner
                _buildOverviewCard(isDark),
                const SizedBox(height: 24),

                // SECTION 1: Destination Vault
                _buildSectionHeader(
                  'Merge into',
                  'The vault that will receive all merged folders and entries.',
                  isDark,
                ),
                _buildDestinationSelector(
                  context,
                  isDark,
                  openedVaults,
                  kdbxBloc,
                ),
                const SizedBox(height: 24),

                // SECTION 2: Source Vaults
                _buildSectionHeader(
                  'Merge from',
                  'Select the vaults whose folders and items will be merged into destination.',
                  isDark,
                ),
                _buildSourceVaultsSelector(
                  context,
                  isDark,
                  openedVaults,
                  kdbxBloc,
                ),
                const SizedBox(height: 24),

                // SECTION 3: Duplicate & Conflict Strategy
                _buildSectionHeader(
                  'When an entry exists in both',
                  'How to handle entries with identical titles, credentials, or folders.',
                  isDark,
                ),
                _buildStrategySelector(isDark),
                const SizedBox(height: 24),

                // SECTION 4: Source Vault Preservation
                _buildSectionHeader(
                  'Source vaults',
                  'Source vaults are never modified or deleted.',
                  isDark,
                ),
                _buildOptionsCard(isDark),
                const SizedBox(height: 24),

                // SECTION 5: Summary & Merge Button
                _buildSummaryCard(isDark, kdbxBloc),
                const SizedBox(height: 16),
                PrimaryButton(
                  icon: const Icon(KeyNestSymbols.mergeType),
                  onPressed:
                      _selectedSourceVaults.isEmpty ||
                          _selectedDestinationVault == null
                      ? null
                      : () => _executeMerge(context, kdbxBloc),
                  child: const Text('Start Vault Merge'),
                ),
              ],
            ),
    );
  }

  Widget _buildInsufficientVaultsView(
    BuildContext context,
    bool isDark,
    int openedCount,
  ) {
    return KeyNestPlaceholder(
      icon: KeyNestSymbols.mergeType,
      hue: KeyNestHue.orchid,
      shape: KeyNestShape.leaf,
      title: 'Open a second vault first',
      message: openedCount == 1
          ? 'Merging needs two open vaults. You have one open.'
          : 'Merging needs two open vaults. You have none open.',
      action: FilledButton(
        onPressed: () =>
            Navigator.of(context).push(KeyNestVaultManagerScreen.route()),
        child: const Text('Open Vault Manager'),
      ),
    );
  }

  Widget _buildOverviewCard(bool isDark) {
    return Text(
      'Copies folders, entries, attachments and protected fields from one or '
      'more vaults into another. The source vaults are not changed.',
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
        color: KeyNestTokens.textSecondaryFor(isDark),
      ),
    );
  }

  Widget _buildSectionHeader(String title, String subtitle, bool isDark) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(6, 0, 6, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.titleSmall?.copyWith(
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: theme.textTheme.bodySmall?.copyWith(
              color: KeyNestTokens.textSecondaryFor(isDark),
            ),
          ),
        ],
      ),
    );
  }

  static const _rowPadding = EdgeInsets.fromLTRB(8, 2, 16, 2);

  String _describeSize(KdbxFile vault) {
    final root = vault.body.rootGroup;
    final entriesCount = root
        .getAllEntries()
        .where((e) => !KeyNestItemTypeHelper.isEntryInTrash(e))
        .length;
    final foldersCount = root
        .getAllGroups()
        .where(
          (g) => g != root && !KeyNestItemTypeHelper.isTrashOrRecycleBin(g),
        )
        .length;
    return '$entriesCount items • $foldersCount folders';
  }

  Widget _buildDestinationSelector(
    BuildContext context,
    bool isDark,
    List<KdbxFile> vaults,
    KdbxBloc kdbxBloc,
  ) {
    return KeyNestFieldGroup(
      margin: EdgeInsets.zero,
      children: [
        for (final vault in vaults)
          RadioListTile<KdbxFile>(
            value: vault,
            groupValue: _selectedDestinationVault,
            contentPadding: _rowPadding,
            title: Text(_getVaultName(vault, kdbxBloc)),
            subtitle: Text(_describeSize(vault)),
            secondary: Icon(
              KeyNestSymbols.archive,
              color: _selectedDestinationVault == vault
                  ? KeyNestTokens.primaryColorFor(isDark)
                  : KeyNestTokens.textSecondaryFor(isDark),
              size: 20,
            ),
            onChanged: (newDest) {
              if (newDest != null) {
                setState(() {
                  _selectedDestinationVault = newDest;
                  _selectedSourceVaults.remove(newDest);
                });
              }
            },
          ),
      ],
    );
  }

  Widget _buildSourceVaultsSelector(
    BuildContext context,
    bool isDark,
    List<KdbxFile> vaults,
    KdbxBloc kdbxBloc,
  ) {
    final candidateSources = vaults
        .where((v) => v != _selectedDestinationVault)
        .toList();
    final areAllSelected =
        _selectedSourceVaults.length == candidateSources.length;

    return KeyNestFieldGroup(
      margin: EdgeInsets.zero,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 8, 4),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  '${_selectedSourceVaults.length} of ${candidateSources.length} selected',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: KeyNestTokens.textSecondaryFor(isDark),
                  ),
                ),
              ),
              TextButton(
                onPressed: () {
                  setState(() {
                    if (areAllSelected) {
                      _selectedSourceVaults.clear();
                    } else {
                      _selectedSourceVaults.clear();
                      _selectedSourceVaults.addAll(candidateSources);
                    }
                  });
                },
                child: Text(areAllSelected ? 'Deselect All' : 'Select All'),
              ),
            ],
          ),
        ),
        for (final sourceVault in candidateSources)
          CheckboxListTile(
            value: _selectedSourceVaults.contains(sourceVault),
            controlAffinity: ListTileControlAffinity.leading,
            contentPadding: _rowPadding,
            title: Text(_getVaultName(sourceVault, kdbxBloc)),
            subtitle: Text(_describeSize(sourceVault)),
            secondary: Icon(
              KeyNestSymbols.folderShared,
              color: _selectedSourceVaults.contains(sourceVault)
                  ? KeyNestTokens.primaryColorFor(isDark)
                  : KeyNestTokens.textSecondaryFor(isDark),
              size: 20,
            ),
            onChanged: (checked) {
              setState(() {
                if (checked == true) {
                  _selectedSourceVaults.add(sourceVault);
                } else {
                  _selectedSourceVaults.remove(sourceVault);
                }
              });
            },
          ),
      ],
    );
  }

  Widget _buildStrategySelector(bool isDark) {
    const strategies = [
      (
        VaultMergeDuplicateStrategy.smartMerge,
        'Smart Merge (Recommended)',
        'Skips exact duplicates. For modified entries, keeps newer revision and archives older to history.',
      ),
      (
        VaultMergeDuplicateStrategy.keepAllDuplicate,
        'Keep Everything (Duplicate-Safe)',
        'Never overwrites. Conflicting entries are cloned with "(Merged)" suffix so all versions exist.',
      ),
      (
        VaultMergeDuplicateStrategy.skipDuplicates,
        'Skip Conflicting Entries',
        'Only imports entries that do not already exist in destination vault.',
      ),
    ];
    return KeyNestFieldGroup(
      margin: EdgeInsets.zero,
      children: [
        for (final (strategy, title, subtitle) in strategies)
          RadioListTile<VaultMergeDuplicateStrategy>(
            value: strategy,
            groupValue: _strategy,
            contentPadding: _rowPadding,
            title: Text(title),
            subtitle: Text(subtitle),
            onChanged: (val) => setState(() => _strategy = val!),
          ),
      ],
    );
  }

  Widget _buildOptionsCard(bool isDark) {
    final theme = Theme.of(context);
    return KeyNestFieldGroup(
      margin: EdgeInsets.zero,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: Row(
            children: [
              Icon(
                KeyNestSymbols.checkCircle,
                size: 20,
                color: KeyNestTokens.successColorFor(isDark),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Source vaults preserved intact',
                      style: theme.textTheme.titleSmall,
                    ),
                    Text(
                      'Source KDBX files on disk remain completely unmodified.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: KeyNestTokens.textSecondaryFor(isDark),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        KeyNestSwitchRow(
          icon: KeyNestSymbols.close,
          title: 'Close source vaults after merge',
          subtitle:
              'Removes source vaults from the active session after merging into target.',
          value: _closeSourceVaultsAfterMerge,
          onChanged: (val) =>
              setState(() => _closeSourceVaultsAfterMerge = val),
        ),
      ],
    );
  }

  Widget _buildSummaryCard(bool isDark, KdbxBloc kdbxBloc) {
    final destName = _selectedDestinationVault != null
        ? _getVaultName(_selectedDestinationVault!, kdbxBloc)
        : 'None';
    final sourceNames = _selectedSourceVaults
        .map((s) => _getVaultName(s, kdbxBloc))
        .join(', ');
    final totalSourceItems = _selectedSourceVaults.fold<int>(
      0,
      (sum, v) =>
          sum +
          v.body.rootGroup
              .getAllEntries()
              .where((e) => !KeyNestItemTypeHelper.isEntryInTrash(e))
              .length,
    );

    return KeyNestFieldGroup(
      title: 'Merge Preview Summary',
      margin: EdgeInsets.zero,
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _summaryRow('Destination:', destName, isDark, isHighlight: true),
              const SizedBox(height: 8),
              _summaryRow(
                'Source Vaults (${_selectedSourceVaults.length}):',
                sourceNames.isNotEmpty ? sourceNames : 'None selected',
                isDark,
              ),
              const SizedBox(height: 8),
              _summaryRow(
                'Total Items to Merge:',
                '$totalSourceItems items across ${_selectedSourceVaults.length} vaults',
                isDark,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _summaryRow(
    String label,
    String value,
    bool isDark, {
    bool isHighlight = false,
  }) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: KeyNestTokens.textSecondaryFor(isDark),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: 3,
          child: Text(
            value,
            style: theme.textTheme.titleSmall?.copyWith(
              color: isHighlight ? theme.colorScheme.primary : null,
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _executeMerge(BuildContext context, KdbxBloc kdbxBloc) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text('Confirm Vault Merge'),
          content: Text(
            'Merge ${_selectedSourceVaults.length} vault(s) into '
            '"${_getVaultName(_selectedDestinationVault!, kdbxBloc)}"?\n\n'
            'All folder hierarchies and entries will be safely combined according to the selected strategy.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('Merge Now'),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) return;

    setState(() => _isMerging = true);

    final result = await KeyNestVaultMergeEngine.mergeVaults(
      sourceVaults: _selectedSourceVaults.toList(),
      destinationVault: _selectedDestinationVault!,
      kdbxBloc: kdbxBloc,
      duplicateStrategy: _strategy,
      closeSourceVaultsAfterMerge: _closeSourceVaultsAfterMerge,
    );

    if (!mounted) return;
    setState(() => _isMerging = false);

    if (result.success) {
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Row(
            children: [
              Icon(
                KeyNestSymbols.checkCircleFilled,
                color: KeyNestTokens.successColor(ctx),
              ),
              const SizedBox(width: 12),
              const Expanded(child: Text('Merge Successful')),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Successfully merged into "${_getVaultName(_selectedDestinationVault!, kdbxBloc)}":',
              ),
              const SizedBox(height: 12),
              _statRow('New Entries Added', '${result.newEntriesAdded}'),
              _statRow('Existing Entries Updated', '${result.entriesUpdated}'),
              _statRow(
                'Duplicates Handled / Skipped',
                '${result.duplicatesSkipped}',
              ),
              _statRow('Folders Created', '${result.foldersCreated}'),
            ],
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.of(ctx).pop();
                Navigator.of(context).pop();
              },
              child: const Text('Done'),
            ),
          ],
        ),
      );
    } else {
      DialogUtils.showErrorDialog(
        context,
        'Merge Failed',
        result.errorMessage ?? 'An error occurred during merge.',
      );
    }
  }

  Widget _statRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          const SizedBox(width: 12),
          Text(
            value,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}
