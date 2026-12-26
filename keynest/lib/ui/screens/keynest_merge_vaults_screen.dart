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
import 'package:keynest/utils/loc.dart';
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
    final loc = context.loc;

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.mergeVaultsTitle),
        actions: [
          if (KeyNestPlatform.isDesktopOrWeb)
            IconButton(
              icon: const Icon(KeyNestSymbols.close),
              tooltip: loc.close,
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
                  Text(
                    loc.mergeVaultsMerging,
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    loc.mergeVaultsMergingDetails,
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
                  loc.mergeVaultsDestinationHeader,
                  loc.mergeVaultsDestinationHint,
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
                  loc.mergeVaultsSourcesHeader,
                  loc.mergeVaultsSourcesHint,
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
                  loc.mergeVaultsStrategyHeader,
                  loc.mergeVaultsStrategyHint,
                  isDark,
                ),
                _buildStrategySelector(isDark),
                const SizedBox(height: 24),

                // SECTION 4: Source Vault Preservation
                _buildSectionHeader(
                  loc.mergeVaultsPreservationHeader,
                  loc.mergeVaultsPreservationHint,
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
                  child: Text(loc.mergeVaultsStart),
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
    final loc = context.loc;
    return KeyNestPlaceholder(
      icon: KeyNestSymbols.mergeType,
      hue: KeyNestHue.orchid,
      shape: KeyNestShape.leaf,
      title: loc.mergeVaultsInsufficientTitle,
      message: openedCount == 1
          ? loc.mergeVaultsOneOpen
          : loc.mergeVaultsNoneOpen,
      action: FilledButton(
        onPressed: () =>
            Navigator.of(context).push(KeyNestVaultManagerScreen.route()),
        child: Text(loc.mergeVaultsOpenManager),
      ),
    );
  }

  Widget _buildOverviewCard(bool isDark) {
    return Text(
      context.loc.mergeVaultsOverview,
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
    return context.loc.mergeVaultsVaultSize(entriesCount, foldersCount);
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
    final loc = context.loc;

    return KeyNestFieldGroup(
      margin: EdgeInsets.zero,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 8, 4),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  loc.mergeVaultsSelectedCount(
                    _selectedSourceVaults.length,
                    candidateSources.length,
                  ),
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
                child: Text(
                  areAllSelected ? loc.commonDeselectAll : loc.commonSelectAll,
                ),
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
    final loc = context.loc;
    final strategies = [
      (
        VaultMergeDuplicateStrategy.smartMerge,
        loc.mergeVaultsStrategySmartTitle,
        loc.mergeVaultsStrategySmartSubtitle,
      ),
      (
        VaultMergeDuplicateStrategy.keepAllDuplicate,
        loc.mergeVaultsStrategyKeepTitle,
        loc.mergeVaultsStrategyKeepSubtitle,
      ),
      (
        VaultMergeDuplicateStrategy.skipDuplicates,
        loc.mergeVaultsStrategySkipTitle,
        loc.mergeVaultsStrategySkipSubtitle,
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
    final loc = context.loc;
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
                      loc.mergeVaultsPreservedTitle,
                      style: theme.textTheme.titleSmall,
                    ),
                    Text(
                      loc.mergeVaultsPreservedSubtitle,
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
          title: loc.mergeVaultsCloseSourcesTitle,
          subtitle: loc.mergeVaultsCloseSourcesSubtitle,
          value: _closeSourceVaultsAfterMerge,
          onChanged: (val) =>
              setState(() => _closeSourceVaultsAfterMerge = val),
        ),
      ],
    );
  }

  Widget _buildSummaryCard(bool isDark, KdbxBloc kdbxBloc) {
    final loc = context.loc;
    final destName = _selectedDestinationVault != null
        ? _getVaultName(_selectedDestinationVault!, kdbxBloc)
        : loc.mergeVaultsNoDestination;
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
      title: loc.mergeVaultsSummaryTitle,
      margin: EdgeInsets.zero,
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _summaryRow(
                loc.mergeVaultsSummaryDestination,
                destName,
                isDark,
                isHighlight: true,
              ),
              const SizedBox(height: 8),
              _summaryRow(
                loc.mergeVaultsSummarySources(_selectedSourceVaults.length),
                sourceNames.isNotEmpty ? sourceNames : loc.mergeVaultsNoSources,
                isDark,
              ),
              const SizedBox(height: 8),
              _summaryRow(
                loc.mergeVaultsSummaryItems,
                loc.mergeVaultsSummaryItemCount(
                  totalSourceItems,
                  _selectedSourceVaults.length,
                ),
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
    final loc = context.loc;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: Text(loc.mergeVaultsConfirmTitle),
          content: Text(
            loc.mergeVaultsConfirmMessage(
              _selectedSourceVaults.length,
              _getVaultName(_selectedDestinationVault!, kdbxBloc),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(loc.cancel),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text(loc.mergeVaultsConfirm),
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
              Expanded(child: Text(loc.mergeVaultsSuccessTitle)),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                loc.mergeVaultsSuccessMessage(
                  _getVaultName(_selectedDestinationVault!, kdbxBloc),
                ),
              ),
              const SizedBox(height: 12),
              _statRow(loc.mergeVaultsStatAdded, '${result.newEntriesAdded}'),
              _statRow(loc.mergeVaultsStatUpdated, '${result.entriesUpdated}'),
              _statRow(
                loc.mergeVaultsStatDuplicates,
                '${result.duplicatesSkipped}',
              ),
              _statRow(loc.mergeVaultsStatFolders, '${result.foldersCreated}'),
            ],
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.of(ctx).pop();
                Navigator.of(context).pop();
              },
              child: Text(loc.doneButtonLabel),
            ),
          ],
        ),
      );
    } else {
      DialogUtils.showErrorDialog(
        context,
        loc.mergeVaultsFailedTitle,
        result.errorMessage ?? loc.mergeVaultsFailedMessage,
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
