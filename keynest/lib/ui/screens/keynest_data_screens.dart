// ignore_for_file: use_build_context_synchronously, always_put_control_body_on_new_line
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/services/keynest_import_export_service.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/barcodescan_screen.dart';
import 'package:keynest/ui/screens/entry_details.dart';
import 'package:keynest/ui/widgets/keynest_category_picker.dart';
import 'package:keynest/ui/widgets/keynest_notice.dart';
import 'package:keynest/ui/widgets/keynest_popup_menu.dart';
import 'package:keynest/ui/widgets/keynest_search_bar.dart';
import 'package:keynest/ui/widgets/keynest_settings_tile.dart';
import 'package:keynest/utils/item_type_helper.dart';
import 'package:keynest/utils/loc.dart';
import 'package:keynest/utils/platform.dart';
import 'package:keynest/utils/stored_names.dart';
import 'package:keynest/utils/totp_parser.dart';
import 'package:provider/provider.dart';

// 2. Manage Categories Screen
class KeyNestManageCategoriesScreen extends StatefulWidget {
  const KeyNestManageCategoriesScreen({super.key});

  static Route<void> route() {
    if (KeyNestPlatform.isDesktopOrWeb) {
      return KeyNestDesktopDialogRoute<void>(
        settings: const RouteSettings(name: '/categories/manage'),
        maxWidth: 540,
        maxHeight: 620,
        builder: (context) => const KeyNestManageCategoriesScreen(),
      );
    }
    return MaterialPageRoute(
      settings: const RouteSettings(name: '/categories/manage'),
      builder: (context) => const KeyNestManageCategoriesScreen(),
    );
  }

  @override
  State<KeyNestManageCategoriesScreen> createState() =>
      _KeyNestManageCategoriesScreenState();
}

class _KeyNestManageCategoriesScreenState
    extends State<KeyNestManageCategoriesScreen> {
  final _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedFilter = 'All'; // 'All', 'Custom', 'Default', 'With Items'
  bool _sortByCount = false;
  KdbxFile? _selectedVault;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showMessage(String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(text),
          duration: const Duration(milliseconds: 1800),
        ),
      );
  }

  Future<void> _onCreateCategory(KdbxFile file, KdbxBloc kdbxBloc) async {
    final loc = context.loc;
    final newCat = await KeyNestCategories.showCategoryEditorDialog(
      context,
      takenNames: _namesIn(file),
    );
    if (newCat != null && newCat.name.isNotEmpty) {
      await KeyNestCategoryService.addCategory(
        file: file,
        kdbxBloc: kdbxBloc,
        category: newCat,
      );
      if (!mounted) {
        return;
      }
      _showMessage(loc.manageCategoriesCreated(newCat.name));
      setState(() {});
    }
  }

  Future<void> _onEditCategory(
    KdbxFile file,
    KdbxBloc kdbxBloc,
    KeyNestCategoryItem category,
  ) async {
    final loc = context.loc;
    final updated = await KeyNestCategories.showCategoryEditorDialog(
      context,
      existing: category,
      takenNames: _namesIn(file),
    );
    if (updated != null && updated.name.isNotEmpty) {
      await KeyNestCategoryService.updateCategory(
        file: file,
        kdbxBloc: kdbxBloc,
        oldName: category.name,
        updated: updated,
      );
      if (!mounted) {
        return;
      }
      _showMessage(
        loc.manageCategoriesUpdated(storedNameLabel(loc, updated.name)),
      );
      setState(() {});
    }
  }

  Future<void> _onDeleteCategory(
    KdbxFile file,
    KdbxBloc kdbxBloc,
    KeyNestCategoryItem category,
    int count,
  ) async {
    final loc = context.loc;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          loc.manageCategoriesDeleteTitle(storedNameLabel(loc, category.name)),
        ),
        content: count > 0
            ? Text(
                loc.manageCategoriesDeleteWithItems(count, loc.categoryGeneral),
              )
            : Text(loc.manageCategoriesDeleteEmpty),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(loc.cancel),
          ),
          ElevatedButton(
            style: keyNestDangerButton,
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(
              count > 0 ? loc.manageCategoriesMoveAndDelete : loc.deleteAction,
            ),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await KeyNestCategoryService.deleteCategory(
        file: file,
        kdbxBloc: kdbxBloc,
        categoryName: category.name,
        reassignTo: 'General',
      );
      if (!mounted) {
        return;
      }
      _showMessage(
        count > 0
            ? loc.manageCategoriesDeletedAndMoved(
                storedNameLabel(loc, category.name),
                count,
                loc.categoryGeneral,
              )
            : loc.manageCategoriesDeleted(storedNameLabel(loc, category.name)),
      );
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final kdbxBloc = context.watch<KdbxBloc>();
    final openedFiles = kdbxBloc.openedFilesKdbx;
    final scopedVault = KeyNestVaultScope.instance.getSelectedVault(kdbxBloc);
    final currentFile =
        (_selectedVault != null && openedFiles.contains(_selectedVault))
        ? _selectedVault
        : (scopedVault ?? openedFiles.firstOrNull);

    if (currentFile == null) {
      return Scaffold(
        appBar: AppBar(
          title: Text(loc.manageCategoriesTitle),
        ),
        body: KeyNestPlaceholder(
          icon: KeyNestSymbols.lock,
          hue: KeyNestHue.indigo,
          shape: KeyNestShape.gem,
          title: loc.manageCategoriesNoVaultTitle,
          message: loc.manageCategoriesNoVaultMessage,
        ),
      );
    }

    final categories = KeyNestCategoryService.getAllCategories(currentFile);
    final counts = KeyNestCategoryService.getCategoryCounts(currentFile);
    final totalCategorized = counts.values.fold<int>(
      0,
      (prev, val) => prev + val,
    );
    final customCount = categories.where((c) => c.isCustom).length;

    // Filter categories
    final filtered = categories.where((c) {
      if (_searchQuery.isNotEmpty &&
          !c.name.toLowerCase().contains(_searchQuery.toLowerCase()) &&
          !storedNameLabel(
            context.loc,
            c.name,
          ).toLowerCase().contains(_searchQuery.toLowerCase())) {
        return false;
      }
      if (_selectedFilter == 'Custom') return c.isCustom;
      if (_selectedFilter == 'Default') return !c.isCustom;
      if (_selectedFilter == 'With Items') return (counts[c.name] ?? 0) > 0;
      return true;
    }).toList();

    // Sort categories
    filtered.sort((a, b) {
      if (_sortByCount) {
        final countA = counts[a.name] ?? 0;
        final countB = counts[b.name] ?? 0;
        return countB.compareTo(countA);
      }
      return a.name.toLowerCase().compareTo(b.name.toLowerCase());
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.manageCategoriesTitle),
        actions: [
          IconButton(
            tooltip: _sortByCount
                ? loc.manageCategoriesSortByName
                : loc.manageCategoriesSortByItemCount,
            icon: Icon(
              _sortByCount
                  ? KeyNestSymbols.formatListNumbered
                  : KeyNestSymbols.sortByAlpha,
            ),
            onPressed: () => setState(() => _sortByCount = !_sortByCount),
          ),
          if (KeyNestPlatform.isDesktopOrWeb)
            IconButton(
              icon: const Icon(KeyNestSymbols.add),
              tooltip: loc.manageCategoriesNewCategory,
              onPressed: () => _onCreateCategory(currentFile, kdbxBloc),
            ),
          if (KeyNestPlatform.isDesktopOrWeb)
            IconButton(
              icon: const Icon(KeyNestSymbols.close),
              tooltip: loc.close,
              onPressed: () => Navigator.of(context).pop(),
            ),
        ],
      ),
      floatingActionButton: KeyNestPlatform.isDesktopOrWeb
          ? null
          : FloatingActionButton(
              tooltip: loc.manageCategoriesNewCategory,
              onPressed: () => _onCreateCategory(currentFile, kdbxBloc),
              child: const Icon(KeyNestSymbols.add),
            ),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          keyNestPageInset,
          8,
          keyNestPageInset,
          KeyNestPlatform.isDesktopOrWeb ? 24 : 96,
        ),
        children: [
          if (openedFiles.length > 1) ...[
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: openedFiles.map((vaultFile) {
                  final isSelected = vaultFile == currentFile;
                  final vaultName = KeyNestVaultScope.cleanVaultName(
                    kdbxBloc,
                    vaultFile,
                  );
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(vaultName),
                      selected: isSelected,
                      onSelected: (_) {
                        setState(() {
                          _selectedVault = vaultFile;
                        });
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 12),
          ],
          KeyNestSearchBar(
            controller: _searchController,
            hintText: loc.manageCategoriesSearchHint,
            padding: EdgeInsets.zero,
            onChanged: (val) => setState(() => _searchQuery = val.trim()),
            onClear: () => setState(() => _searchQuery = ''),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final (filter, label) in [
                  ('All', loc.manageCategoriesFilterAll),
                  ('Custom', loc.manageCategoriesFilterCustom),
                  ('Default', loc.manageCategoriesFilterDefault),
                  ('With Items', loc.manageCategoriesFilterWithItems),
                ])
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: KeyNestFilterChip(
                      label: label,
                      selected: _selectedFilter == filter,
                      onClick: () => setState(() => _selectedFilter = filter),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 16, 4, 8),
            child: Text(
              loc.manageCategoriesSummary(
                categories.length,
                customCount,
                totalCategorized,
              ),
              style: theme.textTheme.bodySmall?.copyWith(
                color: KeyNestTokens.textSecondaryFor(isDark),
              ),
            ),
          ),

          // CATEGORIES LIST
          if (filtered.isEmpty)
            KeyNestListMessage(
              _searchQuery.isNotEmpty
                  ? loc.manageCategoriesNoMatch(_searchQuery)
                  : loc.manageCategoriesNoneInFilter,
            )
          else
            KeyNestFieldGroup(
              margin: EdgeInsets.zero,
              children: [
                for (final cat in filtered)
                  _DataRow(
                    icon: cat.icon,
                    iconColor: cat.color,
                    title: storedNameLabel(loc, cat.name),
                    subtitle: cat.isCustom
                        ? loc.manageCategoriesItemCountCustom(
                            counts[cat.name] ?? 0,
                          )
                        : loc.manageCategoriesItemCount(counts[cat.name] ?? 0),
                    onTap: () => Navigator.of(context)
                        .push(
                          KeyNestCategoryDetailScreen.route(
                            category: cat,
                            file: currentFile,
                          ),
                        )
                        .then((_) => setState(() {})),
                    actions: [
                      if (!KeyNestCategoryService.isTypeCategory(cat.name))
                        KeyNestRowAction(
                          icon: KeyNestSymbols.edit,
                          size: keyNestRowActionSize,
                          tooltip: loc.manageCategoriesEditCategory,
                          onPressed: () =>
                              _onEditCategory(currentFile, kdbxBloc, cat),
                        ),
                      if (cat.isCustom &&
                          !KeyNestCategoryService.isTypeCategory(cat.name))
                        KeyNestRowAction(
                          icon: KeyNestSymbols.delete,
                          size: keyNestRowActionSize,
                          tooltip: loc.manageCategoriesDeleteCategory,
                          onPressed: () => _onDeleteCategory(
                            currentFile,
                            kdbxBloc,
                            cat,
                            counts[cat.name] ?? 0,
                          ),
                        ),
                    ],
                  ),
              ],
            ),
          const SizedBox(height: 70), // Spacing for FAB
        ],
      ),
    );
  }
}

Set<String> _namesIn(KdbxFile file) => {
  for (final c in KeyNestCategoryService.getAllCategories(file)) c.name,
};

/// Detailed inspection and organization screen for items in a specific category.
class KeyNestCategoryDetailScreen extends StatefulWidget {
  const KeyNestCategoryDetailScreen({
    super.key,
    required this.category,
    required this.file,
  });

  final KeyNestCategoryItem category;
  final KdbxFile file;

  static Route<void> route({
    required KeyNestCategoryItem category,
    required KdbxFile file,
  }) => MaterialPageRoute(
    settings: RouteSettings(name: '/category/${category.name}'),
    builder: (context) => KeyNestCategoryDetailScreen(
      category: category,
      file: file,
    ),
  );

  @override
  State<KeyNestCategoryDetailScreen> createState() =>
      _KeyNestCategoryDetailScreenState();
}

class _KeyNestCategoryDetailScreenState
    extends State<KeyNestCategoryDetailScreen> {
  late KeyNestCategoryItem _category;

  @override
  void initState() {
    super.initState();
    _category = widget.category;
  }

  void _showMessage(String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(text),
          duration: const Duration(milliseconds: 1800),
        ),
      );
  }

  Future<void> _addNewItem() async {
    final kdbxBloc = context.read<KdbxBloc>();
    final entry = kdbxBloc.createEntry(file: widget.file);
    entry.setString(KdbxKey('ItemCategory'), PlainValue(_category.name));

    await Navigator.of(context).push(
      EntryDetailsScreen.route(entry: entry, isNew: true),
    );
    if (mounted) setState(() {});
  }

  Future<void> _editCategory() async {
    final loc = context.loc;
    final kdbxBloc = context.read<KdbxBloc>();
    final updated = await KeyNestCategories.showCategoryEditorDialog(
      context,
      existing: _category,
      takenNames: _namesIn(widget.file),
    );
    if (updated != null && updated.name.isNotEmpty) {
      await KeyNestCategoryService.updateCategory(
        file: widget.file,
        kdbxBloc: kdbxBloc,
        oldName: _category.name,
        updated: updated,
      );
      if (!mounted) {
        return;
      }
      setState(() => _category = updated);
      _showMessage(
        loc.manageCategoriesUpdated(storedNameLabel(loc, updated.name)),
      );
    }
  }

  Future<void> _changeEntryCategory(KdbxEntry entry) async {
    final loc = context.loc;
    final kdbxBloc = context.read<KdbxBloc>();
    final targetCategory = await KeyNestCategoryPicker.show(
      context,
      selectedCategory: _category.name,
      showAllOption: false,
      file: widget.file,
    );
    if (targetCategory != null &&
        targetCategory.isNotEmpty &&
        targetCategory != _category.name) {
      entry.setString(KdbxKey('ItemCategory'), PlainValue(targetCategory));
      await kdbxBloc.saveFile(widget.file);
      if (!mounted) {
        return;
      }
      _showMessage(loc.categoryDetailMovedItem(targetCategory));
      setState(() {});
    }
  }

  Future<void> _removeFromCategory(KdbxEntry entry) async {
    final loc = context.loc;
    final kdbxBloc = context.read<KdbxBloc>();
    entry.setString(KdbxKey('ItemCategory'), PlainValue('General'));
    await kdbxBloc.saveFile(widget.file);
    if (!mounted) {
      return;
    }
    _showMessage(loc.categoryDetailMovedItem(loc.categoryGeneral));
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final color =
        _category.color ??
        (isDark ? KeyNestPalette.primaryDark : KeyNestPalette.primary);

    final entries = KeyNestCategoryService.getEntriesForCategory(
      widget.file,
      _category.name,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(storedNameLabel(loc, _category.name)),
        actions: [
          if (!KeyNestCategoryService.isTypeCategory(_category.name))
            IconButton(
              icon: const Icon(KeyNestSymbols.edit),
              tooltip: loc.manageCategoriesEditCategory,
              onPressed: _editCategory,
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addNewItem,
        icon: const Icon(KeyNestSymbols.add),
        label: Text(loc.categoryDetailAddItem),
      ),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          keyNestPageInset,
          8,
          keyNestPageInset,
          96,
        ),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 0, 4, 12),
            child: Row(
              children: [
                Icon(_category.icon, color: color, size: 22),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    loc.categoryDetailCredentialCount(entries.length),
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          ),
          if (entries.isEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 24),
              child: KeyNestPlaceholder(
                icon: KeyNestSymbols.folderOpen,
                hue: KeyNestHue.teal,
                shape: KeyNestShape.arch,
                title: loc.categoryDetailEmptyTitle,
                message: loc.categoryDetailEmptyMessage(
                  storedNameLabel(loc, _category.name),
                ),
                action: FilledButton.tonalIcon(
                  style: keyNestTonalButton(context),
                  onPressed: _addNewItem,
                  icon: const Icon(KeyNestSymbols.add, size: 18),
                  label: Text(loc.categoryDetailAddFirstItem),
                ),
              ),
            )
          else
            KeyNestFieldGroup(
              margin: EdgeInsets.zero,
              children: [
                for (final entry in entries)
                  _DataRow(
                    icon: KeyNestSymbols.key,
                    title: entry.label?.isNotEmpty == true
                        ? entry.label!
                        : loc.categoryDetailUntitled,
                    subtitle:
                        entry.getString(KdbxKeyCommon.USER_NAME)?.getText() ??
                        '',
                    onTap: () => Navigator.of(context)
                        .push(EntryDetailsScreen.route(entry: entry))
                        .then((_) => setState(() {})),
                    actions: [
                      KeyNestPopupMenuButton<String>(
                        icon: const Icon(KeyNestSymbols.moreVert, size: 20),
                        onSelected: (action) {
                          if (action == 'open') {
                            Navigator.of(context)
                                .push(
                                  EntryDetailsScreen.route(entry: entry),
                                )
                                .then((_) => setState(() {}));
                          } else if (action == 'move') {
                            _changeEntryCategory(entry);
                          } else if (action == 'remove') {
                            _removeFromCategory(entry);
                          }
                        },
                        itemBuilder: (ctx) => [
                          PopupMenuItem(
                            value: 'open',
                            child: Row(
                              children: [
                                const Icon(KeyNestSymbols.openInNew, size: 18),
                                const SizedBox(width: 10),
                                Text(loc.categoryDetailOpenDetails),
                              ],
                            ),
                          ),
                          PopupMenuItem(
                            value: 'move',
                            child: Row(
                              children: [
                                const Icon(
                                  KeyNestSymbols.driveFileMove,
                                  size: 18,
                                ),
                                const SizedBox(width: 10),
                                Text(loc.categoryDetailMoveToCategory),
                              ],
                            ),
                          ),
                          PopupMenuItem(
                            value: 'remove',
                            child: Row(
                              children: [
                                const Icon(
                                  KeyNestSymbols.doNotDisturbOn,
                                  size: 18,
                                ),
                                const SizedBox(width: 10),
                                Text(loc.categoryDetailRemoveFromCategory),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
              ],
            ),
          const SizedBox(height: 70), // Spacing for FAB
        ],
      ),
    );
  }
}

// 3. Recently Deleted / Trash Bin Screen
class KeyNestRecentlyDeletedScreen extends StatefulWidget {
  const KeyNestRecentlyDeletedScreen({super.key});

  static Route<void> route() {
    if (KeyNestPlatform.isDesktopOrWeb) {
      return KeyNestDesktopDialogRoute<void>(
        settings: const RouteSettings(name: '/trash'),
        maxWidth: 540,
        maxHeight: 620,
        builder: (context) => const KeyNestRecentlyDeletedScreen(),
      );
    }
    return MaterialPageRoute(
      settings: const RouteSettings(name: '/trash'),
      builder: (context) => const KeyNestRecentlyDeletedScreen(),
    );
  }

  @override
  State<KeyNestRecentlyDeletedScreen> createState() =>
      _KeyNestRecentlyDeletedScreenState();
}

class _KeyNestRecentlyDeletedScreenState
    extends State<KeyNestRecentlyDeletedScreen> {
  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final kdbxBloc = context.watch<KdbxBloc>();
    final openedFiles = kdbxBloc.openedFilesKdbx;

    final trashEntries = <KdbxEntry>[];
    for (final file in openedFiles) {
      for (final e in file.body.rootGroup.getAllEntries()) {
        if (KeyNestItemTypeHelper.isEntryInTrash(e)) {
          trashEntries.add(e);
        }
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.recentlyDeletedTitle),
        actions: [
          if (trashEntries.isNotEmpty)
            TextButton.icon(
              onPressed: () async {
                final confirm = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: Text(loc.recentlyDeletedEmptyTrashTitle),
                    content: Text(
                      loc.recentlyDeletedEmptyTrashBody(trashEntries.length),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx, false),
                        child: Text(loc.cancel),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(ctx, true),
                        style: TextButton.styleFrom(
                          foregroundColor: Theme.of(context).colorScheme.error,
                        ),
                        child: Text(loc.recentlyDeletedEmptyTrashAction),
                      ),
                    ],
                  ),
                );
                if (confirm == true && mounted) {
                  final affectedFiles = <KdbxFile>{};
                  for (final e in trashEntries) {
                    if (e.parent != null) {
                      affectedFiles.add(e.file);
                      e.file.deletePermanently(e);
                      KeyNestItemTypeHelper.invalidateCache(e);
                    }
                  }
                  for (final file in openedFiles) {
                    final recycleBin = file.recycleBin;
                    if (recycleBin != null) {
                      affectedFiles.add(file);
                      List<KdbxGroup>.from(
                        recycleBin.groups,
                      ).forEach(file.deletePermanently);
                      for (final re in List<KdbxEntry>.from(
                        recycleBin.entries,
                      )) {
                        file.deletePermanently(re);
                        KeyNestItemTypeHelper.invalidateCache(re);
                      }
                    }
                  }
                  setState(() {});
                  for (final file in affectedFiles) {
                    await kdbxBloc.saveFile(file);
                  }
                  try {
                    KeyNestVaultScope.instance.notifyScopeChanged();
                  } catch (_) {}
                  if (mounted) {
                    setState(() {});
                    ScaffoldMessenger.of(context)
                      ..clearSnackBars()
                      ..showSnackBar(
                        SnackBar(
                          content: Text(loc.recentlyDeletedTrashEmptied),
                          duration: const Duration(milliseconds: 1800),
                        ),
                      );
                  }
                }
              },
              style: TextButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.error,
              ),
              icon: const Icon(KeyNestSymbols.deleteSweep, size: 20),
              label: Text(loc.recentlyDeletedEmptyButton),
            ),
          if (KeyNestPlatform.isDesktopOrWeb)
            IconButton(
              icon: const Icon(KeyNestSymbols.close),
              tooltip: loc.close,
              onPressed: () => Navigator.of(context).pop(),
            ),
        ],
      ),
      body: trashEntries.isEmpty
          ? KeyNestPlaceholder(
              icon: KeyNestSymbols.delete,
              hue: KeyNestHue.neutral,
              shape: KeyNestShape.circle,
              title: loc.recentlyDeletedPlaceholderTitle,
              message: loc.recentlyDeletedPlaceholderMessage,
            )
          : ListView.builder(
              padding: EdgeInsets.fromLTRB(
                keyNestPageInset,
                8,
                keyNestPageInset,
                24,
              ),
              itemCount: trashEntries.length,
              itemBuilder: (context, index) {
                final e = trashEntries[index];
                final title =
                    e.getString(KdbxKeyCommon.TITLE)?.getText() ??
                    loc.categoryDetailUntitled;
                final username =
                    e.getString(KdbxKeyCommon.USER_NAME)?.getText() ?? '';

                return KeyNestListSegment(
                  index: index,
                  count: trashEntries.length,
                  child: _DataRow(
                    icon: KeyNestSymbols.delete,
                    title: title,
                    subtitle: username,
                    actions: [
                      // Restore Button
                      TextButton(
                        onPressed: () async {
                          if (e.parent == null) return;
                          if (e.isInRecycleBin() ||
                              KeyNestItemTypeHelper.isTrashOrRecycleBin(
                                e.parent,
                              )) {
                            e.file.move(e, e.file.body.rootGroup);
                          }
                          e.removeString(KdbxKey('IsDeleted'));
                          if (e.getString(KdbxKey('ItemCategory'))?.getText() ==
                              'Trash') {
                            e.setString(
                              KdbxKey('ItemCategory'),
                              PlainValue('General'),
                            );
                          }
                          KeyNestItemTypeHelper.invalidateCache(e);
                          setState(() {});
                          await kdbxBloc.saveFile(e.file);
                          try {
                            KeyNestVaultScope.instance.notifyScopeChanged();
                          } catch (_) {}
                          if (mounted) {
                            setState(() {});
                            ScaffoldMessenger.of(context)
                              ..clearSnackBars()
                              ..showSnackBar(
                                SnackBar(
                                  content: Text(loc.recentlyDeletedRestored),
                                  duration: const Duration(milliseconds: 1800),
                                ),
                              );
                          }
                        },
                        child: Text(loc.commonRestore),
                      ),
                      // Delete Permanently
                      KeyNestRowAction(
                        tooltip: loc.deletePermanentlyAction,
                        icon: KeyNestSymbols.deleteForever,
                        color: Theme.of(context).colorScheme.error,
                        size: keyNestRowActionSize,
                        onPressed: () async {
                          final confirm = await showDialog<bool>(
                            context: context,
                            builder: (ctx) => AlertDialog(
                              title: Text(loc.recentlyDeletedDeleteTitle),
                              content: Text(
                                loc.recentlyDeletedDeleteBody(title),
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(ctx, false),
                                  child: Text(loc.cancel),
                                ),
                                TextButton(
                                  onPressed: () => Navigator.pop(ctx, true),
                                  style: TextButton.styleFrom(
                                    foregroundColor: Theme.of(
                                      context,
                                    ).colorScheme.error,
                                  ),
                                  child: Text(loc.deleteAction),
                                ),
                              ],
                            ),
                          );
                          if (confirm == true && mounted) {
                            if (e.parent != null) {
                              final f = e.file;
                              f.deletePermanently(e);
                              KeyNestItemTypeHelper.invalidateCache(e);
                              setState(() {});
                              await kdbxBloc.saveFile(f);
                              try {
                                KeyNestVaultScope.instance.notifyScopeChanged();
                              } catch (_) {}
                            }
                            if (mounted) {
                              setState(() {});
                              ScaffoldMessenger.of(context)
                                ..clearSnackBars()
                                ..showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      loc.recentlyDeletedItemDeleted,
                                    ),
                                    duration: const Duration(
                                      milliseconds: 1800,
                                    ),
                                  ),
                                );
                            }
                          }
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}

// 4. Archived Items Screen
class KeyNestArchivedScreen extends StatelessWidget {
  const KeyNestArchivedScreen({super.key});

  static Route<void> route() => MaterialPageRoute(
    settings: const RouteSettings(name: '/archived'),
    builder: (context) => const KeyNestArchivedScreen(),
  );

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final kdbxBloc = context.watch<KdbxBloc>();
    final openedFiles = kdbxBloc.openedFilesKdbx;
    final scopedVault = KeyNestVaultScope.instance.getSelectedVault(kdbxBloc);
    final filesToScan = scopedVault != null ? [scopedVault] : openedFiles;

    final archivedEntries = <KdbxEntry>[];
    final seenEntries = <KdbxEntry>{};
    for (final file in filesToScan) {
      for (final e in file.body.rootGroup.getAllEntries()) {
        if (!seenEntries.add(e)) {
          continue;
        }
        if (KeyNestItemTypeHelper.isEntryInTrash(e)) {
          continue;
        }
        final cat =
            (e.getString(KdbxKey('ItemCategory'))?.getText() ??
                    e.getString(KdbxKey('KeyNest_Category'))?.getText() ??
                    '')
                .trim();
        if (cat == 'Archived') {
          archivedEntries.add(e);
        }
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.archivedTitle),
      ),
      body: archivedEntries.isEmpty
          ? KeyNestPlaceholder(
              icon: KeyNestSymbols.archive,
              hue: KeyNestHue.amber,
              shape: KeyNestShape.squircle,
              title: loc.archivedEmptyTitle,
              message: loc.archivedEmptyMessage,
            )
          : ListView.builder(
              padding: EdgeInsets.fromLTRB(
                keyNestPageInset,
                8,
                keyNestPageInset,
                24,
              ),
              itemCount: archivedEntries.length,
              itemBuilder: (context, index) {
                final e = archivedEntries[index];
                final title =
                    e.getString(KdbxKeyCommon.TITLE)?.getText() ??
                    loc.categoryDetailUntitled;
                final vaultLabel = openedFiles.length > 1
                    ? KeyNestVaultScope.cleanVaultName(kdbxBloc, e.file)
                    : null;
                return KeyNestListSegment(
                  index: index,
                  count: archivedEntries.length,
                  child: _DataRow(
                    icon: KeyNestSymbols.archive,
                    title: title,
                    subtitle: vaultLabel ?? '',
                    actions: [
                      TextButton(
                        onPressed: () async {
                          final messenger = ScaffoldMessenger.of(context);
                          e.setString(
                            KdbxKey('ItemCategory'),
                            PlainValue('General'),
                          );
                          if (e.getString(KdbxKey('KeyNest_Category')) !=
                              null) {
                            e.setString(
                              KdbxKey('KeyNest_Category'),
                              PlainValue('General'),
                            );
                          }
                          await kdbxBloc.saveFile(e.file);
                          messenger
                            ..clearSnackBars()
                            ..showSnackBar(
                              SnackBar(
                                content: Text(loc.archivedUnarchived),
                                duration: const Duration(milliseconds: 1800),
                              ),
                            );
                        },
                        child: Text(loc.archivedUnarchiveAction),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}

// 5. Receive Item Sheet
class KeyNestReceiveItemSheet extends StatefulWidget {
  const KeyNestReceiveItemSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const KeyNestReceiveItemSheet(),
    );
  }

  @override
  State<KeyNestReceiveItemSheet> createState() =>
      _KeyNestReceiveItemSheetState();
}

class _KeyNestReceiveItemSheetState extends State<KeyNestReceiveItemSheet> {
  final TextEditingController _codeController = TextEditingController();
  bool _isImporting = false;
  String? _errorMessage;

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  Future<void> _importSharedPayload(String rawPayload) async {
    final loc = context.loc;
    final trimmed = rawPayload.trim();
    if (trimmed.isEmpty) {
      setState(() {
        _errorMessage = loc.receiveItemErrorEmpty;
      });
      return;
    }

    final kdbxBloc = context.read<KdbxBloc>();
    final targetFile =
        KeyNestVaultScope.instance.getSelectedVault(kdbxBloc) ??
        kdbxBloc.openedFilesKdbx.firstOrNull;
    if (targetFile == null) {
      setState(() {
        _errorMessage = loc.receiveItemErrorNoVault;
      });
      return;
    }

    setState(() {
      _isImporting = true;
      _errorMessage = null;
    });

    try {
      String importedSummary;
      final lower = trimmed.toLowerCase();

      if (lower.startsWith('otpauth://')) {
        final parsedTotp = TotpQrData.parse(trimmed);
        if (parsedTotp == null) {
          throw FormatException(loc.receiveItemErrorInvalidOtp);
        }
        final entry = kdbxBloc.createEntry(
          file: targetFile,
          group: targetFile.body.rootGroup,
        );
        final issuer = parsedTotp.issuer?.trim() ?? '';
        final account = parsedTotp.accountName?.trim() ?? '';
        final title = issuer.isNotEmpty
            ? issuer
            : (parsedTotp.title.trim().isNotEmpty
                  ? parsedTotp.title.trim()
                  : (account.isNotEmpty ? account : 'Shared Authenticator'));
        entry.setString(KdbxKeyCommon.TITLE, PlainValue(title));
        if (account.isNotEmpty) {
          entry.setString(
            KdbxKeyCommon.USER_NAME,
            PlainValue(account),
          );
        }
        entry.setString(
          KdbxKey('OTPAuth'),
          ProtectedValue.fromString(trimmed),
        );
        KeyNestItemTypeHelper.setItemType(entry, KeyNestItemType.twoFactor);
        await kdbxBloc.saveFile(targetFile);
        importedSummary = loc.receiveItemImported2fa(title);
      } else if (lower.startsWith('keynest://share')) {
        final uri = Uri.tryParse(trimmed);
        if (uri == null) {
          throw FormatException(loc.receiveItemErrorMalformedLink);
        }

        String? jsonCandidate =
            uri.queryParameters['data'] ?? uri.queryParameters['payload'];
        if ((jsonCandidate == null || jsonCandidate.isEmpty) &&
            uri.pathSegments.isNotEmpty) {
          jsonCandidate = uri.pathSegments.last;
        }

        if (jsonCandidate != null && jsonCandidate.isNotEmpty) {
          final normalized = base64Url.normalize(jsonCandidate.trim());
          final decodedJson = utf8.decode(base64Url.decode(normalized));
          final decodedObj = jsonDecode(decodedJson);
          final wrappedJson = decodedObj is List
              ? jsonEncode(decodedObj)
              : jsonEncode([decodedObj]);
          final res = await KeyNestImportExportService.importJsonText(
            kdbxBloc: kdbxBloc,
            targetFile: targetFile,
            jsonText: wrappedJson,
            duplicateStrategy: KeyNestImportDuplicateStrategy.keepBoth,
          );
          if (!res.success || res.addedCount + res.updatedCount == 0) {
            throw FormatException(
              res.message ?? loc.receiveItemErrorCredentialImport,
            );
          }
          importedSummary = res.message ?? loc.receiveItemImported;
        } else if (uri.queryParameters.isNotEmpty) {
          final itemMap = <String, dynamic>{
            'title': uri.queryParameters['title'] ?? '',
            'username': uri.queryParameters['username'] ?? '',
            'password': uri.queryParameters['password'] ?? '',
            'url': uri.queryParameters['url'] ?? '',
            'notes': uri.queryParameters['notes'] ?? '',
            'totp': uri.queryParameters['totp'] ?? '',
            'type': uri.queryParameters['type'] ?? '',
          };
          final res = await KeyNestImportExportService.importJsonText(
            kdbxBloc: kdbxBloc,
            targetFile: targetFile,
            jsonText: jsonEncode([itemMap]),
            duplicateStrategy: KeyNestImportDuplicateStrategy.keepBoth,
          );
          if (!res.success || res.addedCount + res.updatedCount == 0) {
            throw FormatException(
              res.message ?? loc.receiveItemErrorCredentialImport,
            );
          }
          importedSummary = res.message ?? loc.receiveItemImported;
        } else {
          throw FormatException(loc.receiveItemErrorNoData);
        }
      } else if (trimmed.startsWith('{') || trimmed.startsWith('[')) {
        final decodedObj = jsonDecode(trimmed);
        final normalizedJson =
            (decodedObj is Map<String, dynamic> &&
                !decodedObj.containsKey('items'))
            ? jsonEncode([decodedObj])
            : trimmed;
        final res = await KeyNestImportExportService.importJsonText(
          kdbxBloc: kdbxBloc,
          targetFile: targetFile,
          jsonText: normalizedJson,
          duplicateStrategy: KeyNestImportDuplicateStrategy.keepBoth,
        );
        if (!res.success || res.addedCount + res.updatedCount == 0) {
          throw FormatException(
            res.message ?? loc.receiveItemErrorCredentialImport,
          );
        }
        importedSummary = res.message ?? loc.receiveItemImported;
      } else {
        throw FormatException(loc.receiveItemErrorUnrecognized);
      }

      if (!mounted) return;
      final navigator = Navigator.of(context);
      final messenger = ScaffoldMessenger.of(navigator.context);
      navigator.pop();
      messenger
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(importedSummary),
            duration: const Duration(milliseconds: 2200),
          ),
        );
    } catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage = e is FormatException
              ? e.message
              : loc.receiveItemErrorImport(e.toString());
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          _isImporting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: KeyNestBottomSheet(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            KeyNestPanelHeader(
              title: loc.receiveItemTitle,
              icon: KeyNestSymbols.qrCodeScanner,
              canClose: !_isImporting,
            ),
            const SizedBox(height: 12),
            Text(
              loc.receiveItemDescription,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            if (_errorMessage != null) ...[
              const SizedBox(height: 16),
              KeyNestNotice(
                message: _errorMessage!,
                icon: KeyNestSymbols.error,
                tone: KeyNestSemanticTone.error,
              ),
            ],
            const SizedBox(height: 20),
            FilledButton.icon(
              icon: const Icon(KeyNestSymbols.qrCodeScanner, size: 20),
              label: Text(loc.shareCodeInputDialogScan),
              onPressed: _isImporting
                  ? null
                  : () async {
                      final scanResult = await BarcodeScanHelper.scanBarcode(
                        context,
                      );
                      if (!mounted) return;
                      if (scanResult case ScanResultValid(
                        barcode: final barcode,
                      )) {
                        _codeController.text = barcode.text;
                        await _importSharedPayload(barcode.text);
                      }
                    },
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _codeController,
              enabled: !_isImporting,
              decoration: InputDecoration(
                labelText: loc.receiveItemPasteLabel,
                hintText: 'keynest://share/...',
              ),
            ),
            const SizedBox(height: 12),
            FilledButton.tonal(
              style: keyNestTonalButton(context),
              onPressed: _isImporting
                  ? null
                  : () => _importSharedPayload(_codeController.text),
              child: _isImporting
                  ? const KeyNestLoader(size: 26)
                  : Text(loc.receiveItemImportButton),
            ),
          ],
        ),
      ),
    );
  }
}

class _DataRow extends StatelessWidget {
  const _DataRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.iconColor,
    this.onTap,
    this.actions = const [],
  });

  final IconData icon;
  final Color? iconColor;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final secondary = KeyNestTokens.textSecondaryFor(
      theme.brightness == Brightness.dark,
    );
    // Large text needs the whole line for itself.
    final actionsBelow =
        actions.isNotEmpty && MediaQuery.textScalerOf(context).scale(10) > 14;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          16,
          KeyNestPlatform.isDesktopOrWeb ? 9 : 12,
          8,
          KeyNestPlatform.isDesktopOrWeb ? 9 : 12,
        ),
        child: Row(
          children: [
            iconColor == null
                ? KeyNestTileIcon(icon: icon, hue: KeyNestHue.neutral)
                : KeyNestTileIcon(icon: icon, color: iconColor),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium,
                  ),
                  if (subtitle.isNotEmpty)
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: secondary,
                      ),
                    ),
                  if (actionsBelow) Wrap(children: actions),
                ],
              ),
            ),
            if (!actionsBelow) ...actions,
          ],
        ),
      ),
    );
  }
}
