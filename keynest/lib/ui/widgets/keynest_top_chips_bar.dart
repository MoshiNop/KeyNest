import 'package:flutter/material.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/password_list.dart' show VaultSortMode;
import 'package:keynest/ui/widgets/keynest_category_picker.dart';
import 'package:keynest/ui/widgets/keynest_chips.dart';
import 'package:keynest/ui/widgets/keynest_search_bar.dart';
import 'package:keynest/utils/item_type_helper.dart';
import 'package:keynest/utils/loc.dart';
import 'package:keynest/utils/platform.dart';
import 'package:keynest/utils/stored_names.dart';
import 'package:provider/provider.dart';

/// Standard, unified top chip toolbar used consistently across all tabs.
/// Contains expandable search, vault selector, sort mode, optional category
/// (exclusive to Secrets), and favorites toggle.
class KeyNestTopChipsBar extends StatelessWidget {
  const KeyNestTopChipsBar({
    super.key,
    required this.searchController,
    required this.searchFocusNode,
    required this.isSearchExpanded,
    required this.onSearchExpandedChanged,
    required this.onSearchChanged,
    this.tab = KeyNestTab.secrets,
    this.searchHintText,
    this.showCategoryChip = false,
    this.extraChips = const [],
    this.scrollController,
  });

  final TextEditingController searchController;
  final FocusNode searchFocusNode;
  final bool isSearchExpanded;
  final ValueChanged<bool> onSearchExpandedChanged;
  final ValueChanged<String> onSearchChanged;
  final KeyNestTab tab;

  /// By default a text about the whole vault.
  final String? searchHintText;
  final bool showCategoryChip;
  final List<Widget> extraChips;
  final ScrollController? scrollController;

  static String sortLabel(AppLocalizations loc, VaultSortMode mode) {
    switch (mode) {
      case VaultSortMode.alphabeticalAsc:
        return loc.topChipsSortNameAscending;
      case VaultSortMode.alphabeticalDesc:
        return loc.topChipsSortNameDescending;
      case VaultSortMode.lastModified:
        return loc.topChipsSortModified;
      case VaultSortMode.dateCreated:
        return loc.topChipsSortCreated;
    }
  }

  static void sortEntries(List<KdbxEntry> entries, VaultSortMode mode) {
    switch (mode) {
      case VaultSortMode.alphabeticalAsc:
        entries.sort(
          (a, b) => (a.label ?? '').toLowerCase().compareTo(
            (b.label ?? '').toLowerCase(),
          ),
        );
        break;
      case VaultSortMode.alphabeticalDesc:
        entries.sort(
          (a, b) => (b.label ?? '').toLowerCase().compareTo(
            (a.label ?? '').toLowerCase(),
          ),
        );
        break;
      case VaultSortMode.lastModified:
        entries.sort((a, b) {
          final aMod =
              a.times.lastModificationTime.get() ??
              DateTime.fromMillisecondsSinceEpoch(0);
          final bMod =
              b.times.lastModificationTime.get() ??
              DateTime.fromMillisecondsSinceEpoch(0);
          return bMod.compareTo(aMod);
        });
        break;
      case VaultSortMode.dateCreated:
        entries.sort((a, b) {
          final aCreated =
              a.times.creationTime.get() ??
              DateTime.fromMillisecondsSinceEpoch(0);
          final bCreated =
              b.times.creationTime.get() ??
              DateTime.fromMillisecondsSinceEpoch(0);
          return bCreated.compareTo(aCreated);
        });
        break;
    }
  }

  static void showVaultSelectionSheet(
    BuildContext context,
    KdbxBloc kdbxBloc, {
    KeyNestTab tab = KeyNestTab.secrets,
  }) {
    final loc = context.loc;
    final openedFiles = kdbxBloc.openedFilesKdbx;
    final selectedVault = KeyNestVaultScope.instance.getSelectedVault(
      kdbxBloc,
      tab,
    );

    _showMenu(
      context,
      width: 320,
      title: loc.topChipsSelectVault,
      subtitle: loc.topChipsSelectVaultSubtitle,
      builder: (ctx) {
        void select(KdbxFile? file) {
          KeyNestVaultScope.instance.setSelectedVault(kdbxBloc, file, tab);
          Navigator.pop(ctx);
        }

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _VaultTile(
              icon: KeyNestSymbols.allInclusive,
              title: loc.topChipsAllVaultItems,
              subtitle: loc.topChipsAllVaultItemsSubtitle(openedFiles.length),
              isSelected: selectedVault == null,
              onTap: () => select(null),
            ),
            for (final file in openedFiles)
              _VaultTile(
                icon: KeyNestSymbols.inventory2,
                title: KeyNestVaultScope.cleanVaultName(kdbxBloc, file),
                subtitle: loc.topChipsVaultItemCount(
                  file.body.rootGroup
                      .getAllEntries()
                      .where((e) => !KeyNestItemTypeHelper.isEntryInTrash(e))
                      .length,
                ),
                isSelected: file == selectedVault,
                onTap: () => select(file),
              ),
          ],
        );
      },
    );
  }

  static void showSortModal(
    BuildContext context, {
    KeyNestTab tab = KeyNestTab.secrets,
  }) {
    final loc = context.loc;
    _showMenu(
      context,
      width: 290,
      title: loc.topChipsSortTitle,
      builder: (ctx) => RadioGroup<VaultSortMode>(
        groupValue: KeyNestVaultScope.instance.getSortMode(tab),
        onChanged: (val) {
          if (val != null) {
            KeyNestVaultScope.instance.setSortMode(val, tab);
            Navigator.pop(ctx);
          }
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final (mode, title, subtitle) in [
              (
                VaultSortMode.alphabeticalAsc,
                loc.topChipsSortByTitleAscending,
                loc.topChipsSortByTitleAscendingSubtitle,
              ),
              (
                VaultSortMode.alphabeticalDesc,
                loc.topChipsSortByTitleDescending,
                loc.topChipsSortByTitleDescendingSubtitle,
              ),
              (
                VaultSortMode.lastModified,
                loc.topChipsSortByDateModified,
                loc.topChipsSortByDateModifiedSubtitle,
              ),
              (
                VaultSortMode.dateCreated,
                loc.topChipsSortByDateCreated,
                loc.topChipsSortByDateCreatedSubtitle,
              ),
            ])
              RadioListTile<VaultSortMode>(
                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                title: Text(title),
                subtitle: Text(subtitle),
                value: mode,
              ),
          ],
        ),
      ),
    );
  }

  /// A titled list of choices: a popover on the desktop, else a bottom sheet.
  static void _showMenu(
    BuildContext context, {
    required double width,
    required String title,
    String? subtitle,
    required WidgetBuilder builder,
  }) {
    final isDesktop = KeyNestPlatform.isDesktopOrWeb;
    Widget content(BuildContext ctx) {
      final theme = Theme.of(ctx);
      final isDark = theme.brightness == Brightness.dark;
      return Material(
        type: MaterialType.transparency,
        child: SingleChildScrollView(
          padding: EdgeInsets.only(top: isDesktop ? 12 : 0, bottom: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(
                  isDesktop ? 16 : 24,
                  0,
                  isDesktop ? 8 : 24,
                  8,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(title, style: theme.textTheme.titleLarge),
                          if (subtitle != null)
                            Text(
                              subtitle,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: KeyNestTokens.textSecondaryFor(isDark),
                              ),
                            ),
                        ],
                      ),
                    ),
                    if (isDesktop)
                      KeyNestRowAction(
                        icon: KeyNestSymbols.close,
                        tooltip: ctx.loc.close,
                        onPressed: () => Navigator.pop(ctx),
                      ),
                  ],
                ),
              ),
              builder(ctx),
            ],
          ),
        ),
      );
    }

    if (isDesktop) {
      showAnchoredPopover<void>(
        anchorContext: context,
        width: width,
        maxHeight: 460,
        builder: content,
      );
    } else {
      showModalBottomSheet<void>(
        context: context,
        showDragHandle: true,
        isScrollControlled: true,
        useSafeArea: true,
        builder: (ctx) => SafeArea(child: content(ctx)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final kdbxBloc = context.watch<KdbxBloc>();
    final scope = KeyNestVaultScope.instance;
    final selectedVault = scope.getSelectedVault(kdbxBloc, tab);
    final sortMode = scope.getSortMode(tab);
    final isSearchActive =
        isSearchExpanded || searchController.text.trim().isNotEmpty;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: SingleChildScrollView(
        controller: scrollController,
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            KeyNestExpandableSearchChip(
              controller: searchController,
              focusNode: searchFocusNode,
              isExpanded: isSearchActive,
              hintText: searchHintText,
              onChanged: onSearchChanged,
              onExpand: () {
                onSearchExpandedChanged(true);
                if (scrollController != null &&
                    scrollController!.hasClients &&
                    scrollController!.offset > 0) {
                  scrollController!.animateTo(
                    0,
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeOut,
                  );
                }
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (searchFocusNode.canRequestFocus) {
                    searchFocusNode.requestFocus();
                  }
                });
              },
              onCollapse: () {
                searchController.clear();
                onSearchChanged('');
                searchFocusNode.unfocus();
                onSearchExpandedChanged(false);
              },
            ),
            const SizedBox(width: 8),
            Builder(
              builder: (chipCtx) => KeyNestChip(
                label: selectedVault == null
                    ? loc.topChipsAllVaultItems
                    : KeyNestVaultScope.cleanVaultName(kdbxBloc, selectedVault),
                trailingIcon: KeyNestSymbols.keyboardArrowDown,
                isSelected: selectedVault != null,
                showCheckmark: false,
                onTap: () =>
                    showVaultSelectionSheet(chipCtx, kdbxBloc, tab: tab),
              ),
            ),
            const SizedBox(width: 8),
            Builder(
              builder: (chipCtx) => KeyNestChip(
                label: sortLabel(loc, sortMode),
                icon: KeyNestSymbols.sort,
                showCheckmark: false,
                isSelected: sortMode != VaultSortMode.alphabeticalAsc,
                onTap: () => showSortModal(chipCtx, tab: tab),
              ),
            ),
            if (showCategoryChip) ...[
              const SizedBox(width: 8),
              Builder(
                builder: (chipCtx) => KeyNestChip(
                  label: switch (scope.selectedCategory) {
                    final category? => storedNameLabel(loc, category),
                    null => loc.commonCategory,
                  },
                  trailingIcon: KeyNestSymbols.keyboardArrowDown,
                  isSelected: scope.selectedCategory != null,
                  showCheckmark: false,
                  onTap: () async {
                    final cat = await KeyNestCategoryPicker.show(
                      chipCtx,
                      selectedCategory: scope.selectedCategory,
                    );
                    if (cat != null) {
                      scope.setSelectedCategory(cat == 'All' ? null : cat);
                    }
                  },
                ),
              ),
            ],
            const SizedBox(width: 8),
            KeyNestChip(
              label: loc.topChipsFavorites,
              icon: scope.favoritesOnly
                  ? KeyNestSymbols.starFilled
                  : KeyNestSymbols.star,
              isSelected: scope.favoritesOnly,
              showCheckmark: false,
              onTap: () {
                scope.setFavoritesOnly(!scope.favoritesOnly);
              },
            ),
            if (showCategoryChip && scope.selectedCategory != null) ...[
              const SizedBox(width: 8),
              KeyNestChip(
                label: loc.topChipsClearCategory,
                icon: KeyNestSymbols.close,
                onTap: () {
                  scope.setSelectedCategory(null);
                },
              ),
            ],
            ...extraChips,
          ],
        ),
      ),
    );
  }
}

class _VaultTile extends StatelessWidget {
  const _VaultTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.symmetric(
      horizontal: KeyNestPlatform.isDesktopOrWeb ? 16 : 24,
    ),
    horizontalTitleGap: 12,
    leading: KeyNestItemAvatar(
      icon: icon,
      hue: isSelected ? KeyNestHue.secrets : KeyNestHue.neutral,
    ),
    title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
    subtitle: Text(subtitle),
    trailing: isSelected
        ? Icon(
            KeyNestSymbols.check,
            size: 20,
            color: Theme.of(context).colorScheme.primary,
          )
        : null,
    onTap: onTap,
  );
}
