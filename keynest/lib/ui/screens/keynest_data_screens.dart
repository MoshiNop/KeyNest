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
import 'package:keynest/ui/widgets/keynest_card.dart';
import 'package:keynest/ui/widgets/keynest_category_picker.dart';
import 'package:keynest/ui/widgets/keynest_popup_menu.dart';
import 'package:keynest/ui/widgets/keynest_search_bar.dart';
import 'package:keynest/utils/entry_totp_helper.dart';
import 'package:keynest/utils/item_type_helper.dart';
import 'package:keynest/utils/platform.dart';
import 'package:keynest/utils/totp_parser.dart';
import 'package:provider/provider.dart';

// 1. Privacy Score & Password Health Audit Screen
class KeyNestPrivacyScoreSheet extends StatelessWidget {
  const KeyNestPrivacyScoreSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const KeyNestPrivacyScoreSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final kdbxBloc = context.watch<KdbxBloc>();
    final openedFiles = kdbxBloc.openedFilesKdbx;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (openedFiles.isEmpty) {
      return Container(
        decoration: BoxDecoration(
          color: isDark ? KeyNestPalette.bgDark : KeyNestPalette.bgLight,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.all(32),
        child: const Center(child: Text('No active vault open to analyze.')),
      );
    }

    // Collect deduplicated non-trashed entries across all opened vaults
    final seenEntryUuids = <KdbxUuid>{};
    final seenEntries = <KdbxEntry>{};
    final allEntries = <KdbxEntry>[];

    for (final f in openedFiles) {
      for (final e in f.body.rootGroup.getAllEntries()) {
        if (KeyNestItemTypeHelper.isEntryInTrash(e)) {
          continue;
        }
        if (seenEntries.add(e)) {
          if (!seenEntryUuids.add(e.uuid)) {
            continue;
          }
          allEntries.add(e);
        }
      }
    }

    // Security metrics
    final passwordCounts = <String, int>{};
    final weakEntries = <KdbxEntry>[];
    final reusedEntries = <KdbxEntry>[];
    int withTotp = 0;

    for (final e in allEntries) {
      if (EntryTotpHelper.hasTotp(e)) {
        withTotp++;
      }

      final pass = e.getString(KdbxKeyCommon.PASSWORD)?.getText() ?? '';
      if (pass.isEmpty) continue;

      passwordCounts[pass] = (passwordCounts[pass] ?? 0) + 1;
      if (pass.length < 8 ||
          pass.toLowerCase() == pass ||
          pass.toUpperCase() == pass) {
        weakEntries.add(e);
      }
    }

    for (final e in allEntries) {
      final pass = e.getString(KdbxKeyCommon.PASSWORD)?.getText() ?? '';
      if (pass.isNotEmpty && (passwordCounts[pass] ?? 0) > 1) {
        reusedEntries.add(e);
      }
    }

    final total = allEntries.length;
    final weakCount = weakEntries.length;
    final reusedCount = reusedEntries.length;

    int score = 100;
    if (total > 0) {
      final deductions = (weakCount * 15) + (reusedCount * 10);
      score = (100 - deductions).clamp(20, 100);
    }

    Color scoreColor =
        isDark ? KeyNestPalette.successDark : KeyNestPalette.success;
    String scoreStatus = 'Excellent Health';
    if (score < 60) {
      scoreColor = Theme.of(context).colorScheme.error;
      scoreStatus = 'Critical Attention Needed';
    } else if (score < 80) {
      scoreColor = KeyNestPalette.warningColorFor(Theme.of(context).brightness == Brightness.dark);
      scoreStatus = 'Moderate Health';
    }

    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: isDark ? KeyNestPalette.bgDark : KeyNestPalette.bgLight,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),
              Container(
                width: 44,
                height: 4,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Security Intelligence',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: isDark
                            ? KeyNestPalette.textPrimaryDark
                            : KeyNestPalette.textPrimaryLight,
                      ),
                    ),
                    IconButton(
                      tooltip: 'Close',
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 8,
                  ),
                  children: [
                    // HERO SCORE CARD
                    KeyNestCard(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: scoreColor, width: 6),
                              color: scoreColor.withValues(alpha: 0.1),
                            ),
                            alignment: Alignment.center,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '$score',
                                  style: TextStyle(
                                    fontSize: 32,
                                    fontWeight: FontWeight.bold,
                                    color: scoreColor,
                                  ),
                                ),
                                Text(
                                  '/ 100',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            scoreStatus,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: scoreColor,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Auditing $total password credentials in your vault.',
                            style: TextStyle(
                              fontSize: 13,
                              color: isDark
                                  ? KeyNestPalette.textSecondaryDark
                                  : KeyNestPalette.textSecondaryLight,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // METRICS ROW
                    Row(
                      children: [
                        Expanded(
                          child: KeyNestCard(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.repeat_rounded,
                                  color: KeyNestPalette.warningColorFor(Theme.of(context).brightness == Brightness.dark),
                                  size: 22,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '$reusedCount',
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Reused Passwords',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: KeyNestCard(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.error_outline_rounded,
                                  color: Theme.of(context).colorScheme.error,
                                  size: 22,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '$weakCount',
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Weak Passwords',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: KeyNestCard(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.security_rounded,
                                  color: isDark
                                      ? KeyNestPalette.primaryDark
                                      : KeyNestPalette.primary,
                                  size: 22,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '$withTotp',
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '2FA Authenticator',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: KeyNestCard(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.check_circle_outline_rounded,
                                  color: isDark
                                      ? KeyNestPalette.successDark
                                      : KeyNestPalette.success,
                                  size: 22,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '${total - weakCount}',
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Strong Passwords',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    if (weakEntries.isNotEmpty) ...[
                      const SizedBox(height: 24),
                      const Text(
                        'Weak Passwords to Upgrade',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ...weakEntries.take(5).map((e) {
                        final title =
                            e.getString(KdbxKeyCommon.TITLE)?.getText() ??
                            'Untitled';
                        final user =
                            e.getString(KdbxKeyCommon.USER_NAME)?.getText() ??
                            '';
                        return ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: CircleAvatar(
                            backgroundColor: Color(0x22F43F5E),
                            child: Icon(
                              Icons.lock_open_rounded,
                              color: Theme.of(context).colorScheme.error,
                              size: 18,
                            ),
                          ),
                          title: Text(
                            title,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          subtitle: Text(
                            user.isNotEmpty ? user : 'No username',
                            style: const TextStyle(fontSize: 12),
                          ),
                          trailing: const Icon(
                            Icons.chevron_right_rounded,
                            size: 18,
                          ),
                          onTap: () {
                            final navigator = Navigator.of(context);
                            navigator.pop();
                            navigator.push(EntryDetailsScreen.route(entry: e));
                          },
                        );
                      }),
                    ],

                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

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
      _showMessage('Category "${newCat.name}" created.');
      setState(() {});
    }
  }

  Future<void> _onEditCategory(
    KdbxFile file,
    KdbxBloc kdbxBloc,
    KeyNestCategoryItem category,
  ) async {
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
      _showMessage('Category "${updated.name}" updated.');
      setState(() {});
    }
  }

  Future<void> _onDeleteCategory(
    KdbxFile file,
    KdbxBloc kdbxBloc,
    KeyNestCategoryItem category,
    int count,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(KeyNestTokens.radiusCard)),
        title: Text('Delete "${category.name}"?'),
        content: count > 0
            ? Text(
                'This category currently contains $count item(s).\n\n'
                'Items will be automatically reassigned to "General" so no credentials are lost.',
              )
            : Text('Are you sure you want to delete this custom category?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: keyNestDangerButton,
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(count > 0 ? 'Move & Delete' : 'Delete'),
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
            ? 'Category "${category.name}" deleted. $count items moved to General.'
            : 'Category "${category.name}" deleted.',
      );
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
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
        backgroundColor: isDark
            ? KeyNestPalette.bgDark
            : KeyNestPalette.bgLight,
        appBar: AppBar(
          title: const Text('Manage Categories'),
          elevation: 0,
          backgroundColor: Colors.transparent,
        ),
        body: const KeyNestPlaceholder(
          icon: Icons.lock_outline_rounded,
          hue: KeyNestHue.indigo,
          shape: KeyNestShape.gem,
          title: 'No vault open',
          message: 'Open or unlock a vault to manage its categories.',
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
          !c.name.toLowerCase().contains(_searchQuery.toLowerCase())) {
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
      backgroundColor: isDark ? KeyNestPalette.bgDark : KeyNestPalette.bgLight,
      appBar: AppBar(
        title: const Text('Manage Categories'),
        elevation: 0,
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            tooltip: _sortByCount ? 'Sort by Name' : 'Sort by Item Count',
            icon: Icon(
              _sortByCount
                  ? Icons.format_list_numbered_rounded
                  : Icons.sort_by_alpha_rounded,
            ),
            onPressed: () => setState(() => _sortByCount = !_sortByCount),
          ),
          if (KeyNestPlatform.isDesktopOrWeb)
            IconButton(
              icon: const Icon(Icons.add_rounded),
              tooltip: 'New Category',
              onPressed: () => _onCreateCategory(currentFile, kdbxBloc),
            ),
          if (KeyNestPlatform.isDesktopOrWeb)
            IconButton(
              icon: const Icon(Icons.close_rounded),
              tooltip: 'Close',
              onPressed: () => Navigator.of(context).pop(),
            ),
        ],
      ),
      floatingActionButton: KeyNestPlatform.isDesktopOrWeb
          ? null
          : FloatingActionButton(
              tooltip: 'New Category',
              onPressed: () => _onCreateCategory(currentFile, kdbxBloc),
              child: const Icon(Icons.add_rounded),
            ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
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
            hintText: 'Search categories...',
            padding: EdgeInsets.zero,
            onChanged: (val) => setState(() => _searchQuery = val.trim()),
            onClear: () => setState(() => _searchQuery = ''),
          ),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final filter in const [
                  'All',
                  'Custom',
                  'Default',
                  'With Items',
                ])
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: KeyNestFilterChip(
                      label: filter,
                      selected: _selectedFilter == filter,
                      onClick: () => setState(() => _selectedFilter = filter),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(2, 12, 2, 8),
            child: Text(
              '${categories.length} categories, $customCount custom, '
              '$totalCategorized items',
              style: theme.textTheme.bodySmall?.copyWith(
                color: KeyNestTokens.textSecondaryFor(isDark),
              ),
            ),
          ),

          // CATEGORIES LIST
          if (filtered.isEmpty)
            KeyNestListMessage(
              _searchQuery.isNotEmpty
                  ? 'No categories matching "$_searchQuery"'
                  : 'No categories in this filter',
            )
          else
            KeyNestFieldGroup(
              margin: EdgeInsets.zero,
              children: [
                for (final cat in filtered)
                  _DataRow(
                    icon: cat.icon,
                    iconColor: cat.color,
                    title: cat.name,
                    subtitle: [
                      if (counts[cat.name] == 1)
                        '1 item'
                      else
                        '${counts[cat.name] ?? 0} items',
                      if (cat.isCustom) 'custom',
                    ].join(', '),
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
                      IconButton(
                        icon: const Icon(Icons.edit_outlined, size: 18),
                        tooltip: 'Edit Category',
                        onPressed: () =>
                            _onEditCategory(currentFile, kdbxBloc, cat),
                      ),
                      if (cat.isCustom &&
                          !KeyNestCategoryService.isTypeCategory(cat.name))
                        IconButton(
                          icon: const Icon(
                            Icons.delete_outline_rounded,
                            size: 18,
                          ),
                          tooltip: 'Delete Category',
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
      _showMessage('Category "${updated.name}" updated.');
    }
  }

  Future<void> _changeEntryCategory(KdbxEntry entry) async {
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
      _showMessage('Moved item to "$targetCategory".');
      setState(() {});
    }
  }

  Future<void> _removeFromCategory(KdbxEntry entry) async {
    final kdbxBloc = context.read<KdbxBloc>();
    entry.setString(KdbxKey('ItemCategory'), PlainValue('General'));
    await kdbxBloc.saveFile(widget.file);
    if (!mounted) {
      return;
    }
    _showMessage('Moved item to "General".');
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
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
      backgroundColor: isDark ? KeyNestPalette.bgDark : KeyNestPalette.bgLight,
      appBar: AppBar(
        title: Text(_category.name),
        elevation: 0,
        backgroundColor: Colors.transparent,
        actions: [
          if (!KeyNestCategoryService.isTypeCategory(_category.name))
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: 'Edit Category',
            onPressed: _editCategory,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addNewItem,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Item'),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(2, 0, 2, 12),
            child: Row(
              children: [
                Icon(_category.icon, color: color, size: 22),
                const SizedBox(width: 12),
                Text(
                  '${entries.length} credential${entries.length == 1 ? '' : 's'} assigned',
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
          ),
          if (entries.isEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 24),
              child: KeyNestPlaceholder(
                icon: Icons.folder_open_rounded,
                hue: KeyNestHue.teal,
                shape: KeyNestShape.arch,
                title: 'No items in this category',
                message:
                    'Add items to "${_category.name}" to organize your vault.',
                action: OutlinedButton.icon(
                  onPressed: _addNewItem,
                  icon: const Icon(Icons.add_rounded, size: 18),
                  label: const Text('Add First Item'),
                ),
              ),
            )
          else
            KeyNestFieldGroup(
              margin: EdgeInsets.zero,
              children: [
                for (final entry in entries)
                  _DataRow(
                    icon: Icons.vpn_key_outlined,
                    title: entry.label?.isNotEmpty == true
                        ? entry.label!
                        : 'Untitled',
                    subtitle:
                        entry.getString(KdbxKeyCommon.USER_NAME)?.getText() ??
                        '',
                    onTap: () => Navigator.of(context)
                        .push(EntryDetailsScreen.route(entry: entry))
                        .then((_) => setState(() {})),
                    actions: [
                      KeyNestPopupMenuButton<String>(
                        icon: const Icon(Icons.more_vert_rounded, size: 20),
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
                          const PopupMenuItem(
                            value: 'open',
                            child: Row(
                              children: [
                                Icon(Icons.open_in_new_rounded, size: 18),
                                SizedBox(width: 10),
                                Text('Open Details'),
                              ],
                            ),
                          ),
                          const PopupMenuItem(
                            value: 'move',
                            child: Row(
                              children: [
                                Icon(Icons.drive_file_move_outlined, size: 18),
                                SizedBox(width: 10),
                                Text('Move to Category'),
                              ],
                            ),
                          ),
                          const PopupMenuItem(
                            value: 'remove',
                            child: Row(
                              children: [
                                Icon(
                                  Icons.remove_circle_outline_rounded,
                                  size: 18,
                                ),
                                SizedBox(width: 10),
                                Text('Remove from Category'),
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
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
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
      backgroundColor: isDark ? KeyNestPalette.bgDark : KeyNestPalette.bgLight,
      appBar: AppBar(
        title: const Text('Recently Deleted'),
        elevation: 0,
        backgroundColor: Colors.transparent,
        actions: [
          if (trashEntries.isNotEmpty)
            TextButton.icon(
              onPressed: () async {
                final confirm = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text('Empty Trash?'),
                    content: Text(
                      'Permanently delete all ${trashEntries.length} items? This action cannot be undone.',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx, false),
                        child: const Text('Cancel'),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(ctx, true),
                        style: TextButton.styleFrom(
                          foregroundColor: Theme.of(context).colorScheme.error,
                        ),
                        child: const Text('Empty Trash'),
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
                        const SnackBar(
                          content: Text('Trash emptied permanently.'),
                          duration: Duration(milliseconds: 1800),
                        ),
                      );
                  }
                }
              },
              icon: Icon(
                Icons.delete_sweep_rounded,
                color: Theme.of(context).colorScheme.error,
                size: 20,
              ),
              label: Text(
                'Empty',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.error,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          if (KeyNestPlatform.isDesktopOrWeb)
            IconButton(
              icon: const Icon(Icons.close_rounded),
              tooltip: 'Close',
              onPressed: () => Navigator.of(context).pop(),
            ),
        ],
      ),
      body: trashEntries.isEmpty
          ? const KeyNestPlaceholder(
              icon: Icons.delete_outline_rounded,
              hue: KeyNestHue.neutral,
              shape: KeyNestShape.circle,
              title: 'Trash is Empty',
              message: 'Deleted items stay here until you remove them for good.',
            )
          : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              itemCount: trashEntries.length,
              itemBuilder: (context, index) {
                final e = trashEntries[index];
                final title =
                    e.getString(KdbxKeyCommon.TITLE)?.getText() ?? 'Untitled';
                final username =
                    e.getString(KdbxKeyCommon.USER_NAME)?.getText() ?? '';

                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: KeyNestFieldGroup(
                    margin: EdgeInsets.zero,
                    children: [
                      _DataRow(
                        icon: Icons.delete_outline_rounded,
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
                            if (e
                                    .getString(KdbxKey('ItemCategory'))
                                    ?.getText() ==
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
                                  const SnackBar(
                                    content: Text('Restored credential!'),
                                    duration: Duration(milliseconds: 1800),
                                  ),
                                );
                            }
                          },
                          child: const Text('Restore'),
                        ),
                        // Delete Permanently
                        IconButton(
                          tooltip: 'Delete Permanently',
                          icon: Icon(
                            Icons.delete_forever_rounded,
                            color: Theme.of(context).colorScheme.error,
                            size: 20,
                          ),
                          onPressed: () async {
                            final confirm = await showDialog<bool>(
                              context: context,
                              builder: (ctx) => AlertDialog(
                                title: const Text('Delete Permanently?'),
                                content: Text(
                                  'Permanently delete "$title"? This cannot be undone.',
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(ctx, false),
                                    child: const Text('Cancel'),
                                  ),
                                  TextButton(
                                    onPressed: () => Navigator.pop(ctx, true),
                                    style: TextButton.styleFrom(
                                      foregroundColor: Theme.of(context).colorScheme.error,
                                    ),
                                    child: const Text('Delete'),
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
                                  KeyNestVaultScope.instance
                                      .notifyScopeChanged();
                                } catch (_) {}
                              }
                              if (mounted) {
                                setState(() {});
                                ScaffoldMessenger.of(context)
                                  ..clearSnackBars()
                                  ..showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Item permanently deleted.',
                                      ),
                                      duration: Duration(milliseconds: 1800),
                                    ),
                                  );
                              }
                            }
                          },
                        ),
                        ],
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
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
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
      backgroundColor: isDark ? KeyNestPalette.bgDark : KeyNestPalette.bgLight,
      appBar: AppBar(
        title: const Text('Archived'),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: archivedEntries.isEmpty
          ? const KeyNestPlaceholder(
              icon: Icons.archive_outlined,
              hue: KeyNestHue.amber,
              shape: KeyNestShape.squircle,
              title: 'No Archived Items',
              message: 'Archive items you no longer use to keep your vault tidy.',
            )
          : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              itemCount: archivedEntries.length,
              itemBuilder: (context, index) {
                final e = archivedEntries[index];
                final title =
                    e.getString(KdbxKeyCommon.TITLE)?.getText() ?? 'Untitled';
                final vaultLabel = openedFiles.length > 1
                    ? KeyNestVaultScope.cleanVaultName(kdbxBloc, e.file)
                    : null;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: KeyNestFieldGroup(
                    margin: EdgeInsets.zero,
                    children: [
                      _DataRow(
                        icon: Icons.archive_outlined,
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
                                const SnackBar(
                                  content: Text('Unarchived credential!'),
                                  duration: Duration(milliseconds: 1800),
                                ),
                              );
                          },
                          child: const Text('Unarchive'),
                        ),
                        ],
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
    final trimmed = rawPayload.trim();
    if (trimmed.isEmpty) {
      setState(() {
        _errorMessage = 'Please scan a QR code or paste a share code first.';
      });
      return;
    }

    final kdbxBloc = context.read<KdbxBloc>();
    final targetFile =
        KeyNestVaultScope.instance.getSelectedVault(kdbxBloc) ??
        kdbxBloc.openedFilesKdbx.firstOrNull;
    if (targetFile == null) {
      setState(() {
        _errorMessage =
            'No unlocked vault is open. Please unlock a vault first.';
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
          throw const FormatException(
            'Invalid or unsupported otpauth:// URI (only time-based TOTP is supported).',
          );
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
        importedSummary = 'Imported 2FA item "$title".';
      } else if (lower.startsWith('keynest://share')) {
        final uri = Uri.tryParse(trimmed);
        if (uri == null) {
          throw const FormatException('Malformed keynest://share link.');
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
              res.message ?? 'Failed to import shared credential.',
            );
          }
          importedSummary = res.message ?? 'Shared credential imported.';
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
              res.message ?? 'Failed to import shared credential.',
            );
          }
          importedSummary = res.message ?? 'Shared credential imported.';
        } else {
          throw const FormatException(
            'keynest://share link does not contain any credential data.',
          );
        }
      } else if (trimmed.startsWith('{') || trimmed.startsWith('[')) {
        final decodedObj = jsonDecode(trimmed);
        final normalizedJson =
            (decodedObj is Map<String, dynamic> && !decodedObj.containsKey('items'))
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
            res.message ?? 'Failed to import shared credential.',
          );
        }
        importedSummary = res.message ?? 'Shared credential imported.';
      } else {
        throw const FormatException(
          'Unrecognized share payload. Supported formats: keynest://share/..., otpauth://totp/..., or JSON.',
        );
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
              : 'Failed to import shared item: $e';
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
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? KeyNestPalette.bgDark : KeyNestPalette.bgLight,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Receive Item',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                IconButton(
                  tooltip: 'Close',
                  icon: const Icon(Icons.close_rounded),
                  onPressed: _isImporting
                      ? null
                      : () => Navigator.of(context).pop(),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              'Scan a QR code from another KeyNest device or paste a shared credential payload.',
              style: TextStyle(fontSize: 13, color: Theme.of(context).colorScheme.onSurfaceVariant),
            ),
            if (_errorMessage != null) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.error.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(KeyNestTokens.radiusCompact),
                  border: Border.all(color: Theme.of(context).colorScheme.error.withValues(alpha: 0.4)),
                ),
                child: Text(
                  _errorMessage!,
                  style: TextStyle(
                    fontSize: 12.5,
                    color: Theme.of(context).colorScheme.error,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.qr_code_scanner_rounded),
              label: const Text(
                'Scan QR Code',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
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
              decoration: const InputDecoration(
                labelText: 'Or Paste Share Code',
                hintText: 'keynest://share/...',
                filled: true,
              ),
            ),
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: _isImporting
                  ? null
                  : () => _importSharedPayload(_codeController.text),
              child: _isImporting
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: KeyNestLoader(),
                    )
                  : const Text('Import Code'),
            ),
            const SizedBox(height: 12),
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
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 9, 8, 9),
        child: Row(
          children: [
            KeyNestCompactIconTile(
              icon: icon,
              tint: iconColor ?? secondary,
              containerColor: (iconColor ?? secondary).withValues(alpha: 0.14),
            ),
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
                    style: theme.textTheme.titleSmall,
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
                ],
              ),
            ),
            ...actions,
          ],
        ),
      ),
    );
  }
}
