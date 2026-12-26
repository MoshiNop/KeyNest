import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/add_record_catalog.dart';
import 'package:keynest/ui/widgets/keynest_sheet_frame.dart';
import 'package:keynest/utils/dialog_utils.dart';
import 'package:keynest/utils/item_type_helper.dart';
import 'package:keynest/utils/loc.dart';
import 'package:keynest/utils/platform.dart';
import 'package:keynest/utils/stored_names.dart';
import 'package:provider/provider.dart';

/// Representation of a category in KeyNest.
class KeyNestCategoryItem {
  const KeyNestCategoryItem({
    required this.name,
    required this.icon,
    this.color,
    this.isDefault = false,
    this.isCustom = false,
  });

  factory KeyNestCategoryItem.fromJson(Map<String, dynamic> json) {
    return KeyNestCategoryItem(
      name: json['name'] as String? ?? 'Custom',
      icon: KeyNestCategories.getIconFromCode(json['iconCode'] as int?),
      color: json['color'] != null ? Color(json['color'] as int) : null,
      isDefault: json['isDefault'] as bool? ?? false,
      isCustom: json['isCustom'] as bool? ?? true,
    );
  }

  final String name;
  final IconData icon;
  final Color? color;
  final bool isDefault;
  final bool isCustom;

  Map<String, dynamic> toJson() => {
    'name': name,
    'iconCode': icon.codePoint,
    'iconFontFamily': icon.fontFamily,
    'iconFontPackage': icon.fontPackage,
    'color': color?.toARGB32(),
    'isDefault': isDefault,
    'isCustom': isCustom,
  };

  KeyNestCategoryItem copyWith({
    String? name,
    IconData? icon,
    Color? color,
    bool? isDefault,
    bool? isCustom,
  }) {
    return KeyNestCategoryItem(
      name: name ?? this.name,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      isDefault: isDefault ?? this.isDefault,
      isCustom: isCustom ?? this.isCustom,
    );
  }
}

/// Central catalog of categories, icons, and colors.
class KeyNestCategories {
  static const List<KeyNestCategoryItem> defaultCategories = [
    KeyNestCategoryItem(
      name: 'General',
      icon: KeyNestSymbols.key,
      color: Color(0xFF6C5CE7),
      isDefault: true,
    ),
    KeyNestCategoryItem(
      name: 'Social Media',
      icon: KeyNestSymbols.group,
      color: Color(0xFF0984E3),
      isDefault: true,
    ),
    KeyNestCategoryItem(
      name: 'Email',
      icon: KeyNestSymbols.mail,
      color: Color(0xFF00CEC9),
      isDefault: true,
    ),
    KeyNestCategoryItem(
      name: 'Banking',
      icon: KeyNestSymbols.accountBalance,
      color: Color(0xFF00B894),
      isDefault: true,
    ),
    KeyNestCategoryItem(
      name: 'Mobile Banking',
      icon: KeyNestSymbols.smartphone,
      color: Color(0xFF20BF6B),
      isDefault: true,
    ),
    KeyNestCategoryItem(
      name: 'Shopping',
      icon: KeyNestSymbols.shoppingBag,
      color: Color(0xFFE17055),
      isDefault: true,
    ),
    KeyNestCategoryItem(
      name: 'Entertainment',
      icon: KeyNestSymbols.movie,
      color: Color(0xFFFD79A8),
      isDefault: true,
    ),
    KeyNestCategoryItem(
      name: 'Work',
      icon: KeyNestSymbols.work,
      color: Color(0xFF636E72),
      isDefault: true,
    ),
    KeyNestCategoryItem(
      name: 'Gaming',
      icon: KeyNestSymbols.sportsEsports,
      color: Color(0xFFE84393),
      isDefault: true,
    ),
    KeyNestCategoryItem(
      name: 'Crypto',
      icon: KeyNestSymbols.currencyBitcoin,
      color: Color(0xFFF39C12),
      isDefault: true,
    ),
    KeyNestCategoryItem(
      name: 'Personal',
      icon: KeyNestSymbols.favorite,
      color: Color(0xFFE056FD),
      isDefault: true,
    ),
    KeyNestCategoryItem(
      name: 'Other',
      icon: KeyNestSymbols.category,
      color: Color(0xFF7F8C8D),
      isDefault: true,
    ),
  ];

  static List<KeyNestCategoryItem> get allCategories => defaultCategories;

  static const List<Color> availableColors = [
    Color(0xFF6C5CE7), // KeyNest Violet
    Color(0xFF4834D4), // Deep Purple
    Color(0xFF0984E3), // Electric Blue
    Color(0xFF00CEC9), // Cyan
    Color(0xFF00B894), // Mint Green
    Color(0xFF20BF6B), // Emerald
    Color(0xFFF39C12), // Amber
    Color(0xFFE17055), // Coral
    Color(0xFFD63031), // Crimson Red
    Color(0xFFFD79A8), // Pastel Pink
    Color(0xFFE84393), // Fuchsia
    Color(0xFF636E72), // Slate Grey
  ];

  static const List<IconData> availableIcons = [
    KeyNestSymbols.key,
    KeyNestSymbols.lock,
    KeyNestSymbols.shield,
    KeyNestSymbols.person,
    KeyNestSymbols.group,
    KeyNestSymbols.mail,
    KeyNestSymbols.accountBalance,
    KeyNestSymbols.creditCard,
    KeyNestSymbols.accountBalanceWallet,
    KeyNestSymbols.smartphone,
    KeyNestSymbols.shoppingBag,
    KeyNestSymbols.shoppingCart,
    KeyNestSymbols.movie,
    KeyNestSymbols.musicNote,
    KeyNestSymbols.sportsEsports,
    KeyNestSymbols.work,
    KeyNestSymbols.businessCenter,
    KeyNestSymbols.code,
    KeyNestSymbols.terminal,
    KeyNestSymbols.dns,
    KeyNestSymbols.cloud,
    KeyNestSymbols.folder,
    KeyNestSymbols.description,
    KeyNestSymbols.bookmark,
    KeyNestSymbols.star,
    KeyNestSymbols.favorite,
    KeyNestSymbols.home,
    KeyNestSymbols.directionsCar,
    KeyNestSymbols.flightTakeoff,
    KeyNestSymbols.localCafe,
    KeyNestSymbols.medicalServices,
    KeyNestSymbols.school,
    KeyNestSymbols.currencyBitcoin,
    KeyNestSymbols.wifi,
    KeyNestSymbols.label,
    KeyNestSymbols.category,
  ];

  /// Quiet background and readable icon color made from a stored [color].
  static ({Color container, Color content}) tones(Color color, bool isDark) {
    final hsl = HSLColor.fromColor(color);
    final saturation = hsl.saturation;
    return (
      container: hsl
          .withSaturation(saturation * (isDark ? 0.35 : 0.6))
          .withLightness(isDark ? 0.19 : 0.94)
          .toColor(),
      content: hsl
          .withSaturation(saturation * 0.6)
          .withLightness(isDark ? 0.78 : 0.28)
          .toColor(),
    );
  }

  static IconData getIconFromCode(int? codePoint) {
    if (codePoint == null) {
      return KeyNestSymbols.folder;
    }
    for (final icon in availableIcons) {
      if (icon.codePoint == codePoint) {
        return icon;
      }
    }
    return KeyNestSymbols.folder;
  }

  static Future<String?> showCategoryBottomSheet({
    required BuildContext context,
    String? selectedCategory,
    bool showAllOption = true,
    KdbxFile? file,
  }) {
    if (KeyNestPlatform.isDesktopOrWeb) {
      return showAnchoredPopover<String>(
        anchorContext: context,
        width: 340,
        maxHeight: 480,
        builder: (ctx) => _CategoryBottomSheet(
          selectedCategory: selectedCategory,
          showAllOption: showAllOption,
          file: file,
          isDialog: true,
        ),
      );
    }
    return showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _CategoryBottomSheet(
        selectedCategory: selectedCategory,
        showAllOption: showAllOption,
        file: file,
      ),
    );
  }

  static Future<KeyNestCategoryItem?> showCategoryEditorDialog(
    BuildContext context, {
    KeyNestCategoryItem? existing,
    Set<String> takenNames = const {},
  }) {
    return showDialog<KeyNestCategoryItem>(
      context: context,
      builder: (ctx) => _CategoryEditorDialog(
        existing: existing,
        takenNames: {
          // The filter uses this name for "no category chosen".
          'all',
          for (final name in takenNames)
            if (name.toLowerCase() != existing?.name.toLowerCase())
              name.toLowerCase(),
        },
      ),
    );
  }
}

/// Service that persists and manages custom categories within the active KDBX vault.
class KeyNestCategoryService {
  static const String customDataKey = 'keynest.custom_categories';

  /// Categories of several vaults, each name once.
  static List<KeyNestCategoryItem> categoriesOf(Iterable<KdbxFile> files) {
    if (files.isEmpty) {
      return getAllCategories(null);
    }
    final byName = <String, KeyNestCategoryItem>{};
    for (final file in files) {
      for (final category in getAllCategories(file)) {
        byName.putIfAbsent(category.name.toLowerCase(), () => category);
      }
    }
    return byName.values.toList();
  }

  /// Whether [name] follows from what kind of item an entry is, such as
  /// "Passport" or "Secure Note". There is nothing to rename or delete then.
  static bool isTypeCategory(String name) =>
      RecordTypeHelper.findType(name) != null ||
      const {
        'payment card',
        'secure note',
        '2fa authenticator',
        'record',
      }.contains(name.toLowerCase());

  /// Returns all available categories for the given KdbxFile,
  /// including default categories, custom categories stored in file metadata,
  /// and any discovered categories present on vault entries.
  static List<KeyNestCategoryItem> getAllCategories(KdbxFile? file) {
    final Map<String, KeyNestCategoryItem> map = {};

    for (final def in KeyNestCategories.defaultCategories) {
      map[def.name.toLowerCase()] = def;
    }

    if (file != null) {
      final jsonStr = file.body.meta.customData[customDataKey];
      if (jsonStr != null && jsonStr.isNotEmpty) {
        try {
          final list = jsonDecode(jsonStr) as List<dynamic>;
          for (final item in list) {
            final cat = KeyNestCategoryItem.fromJson(
              item as Map<String, dynamic>,
            );
            map[cat.name.toLowerCase()] = cat;
          }
        } catch (_) {}
      }

      // Discover any categories already assigned to entries
      for (final entry in file.body.rootGroup.getAllEntries()) {
        final catName = KeyNestItemTypeHelper.getCategory(entry);
        if (catName != 'General' && !map.containsKey(catName.toLowerCase())) {
          final recordItem = RecordTypeHelper.findType(catName);
          map[catName.toLowerCase()] = KeyNestCategoryItem(
            name: catName,
            icon: recordItem?.icon ?? KeyNestSymbols.label,
            color: const Color(0xFF6C5CE7),
            isCustom: true,
          );
        }
      }
    }

    return map.values.toList();
  }

  static List<KeyNestCategoryItem> getCustomCategories(KdbxFile file) {
    final jsonStr = file.body.meta.customData[customDataKey];
    if (jsonStr == null || jsonStr.isEmpty) {
      return [];
    }
    try {
      final list = jsonDecode(jsonStr) as List<dynamic>;
      return list
          .map(
            (item) =>
                KeyNestCategoryItem.fromJson(item as Map<String, dynamic>),
          )
          .toList();
    } catch (_) {
      return [];
    }
  }

  static Map<String, int> getCategoryCounts(KdbxFile? file) {
    final counts = <String, int>{};
    if (file == null) {
      return counts;
    }

    for (final entry in file.body.rootGroup.getAllEntries()) {
      if (entry.parent?.isInRecycleBin() == true ||
          entry.parent == file.recycleBin) {
        continue;
      }
      final cat = KeyNestItemTypeHelper.getCategory(entry);
      counts[cat] = (counts[cat] ?? 0) + 1;
    }
    return counts;
  }

  static List<KdbxEntry> getEntriesForCategory(
    KdbxFile? file,
    String categoryName,
  ) {
    if (file == null) {
      return [];
    }
    return file.body.rootGroup.getAllEntries().where((entry) {
      if (entry.parent?.isInRecycleBin() == true ||
          entry.parent == file.recycleBin) {
        return false;
      }
      final cat = KeyNestItemTypeHelper.getCategory(entry);
      if (categoryName.toLowerCase() == 'general') {
        return cat.toLowerCase() == 'general';
      }
      return cat.toLowerCase() == categoryName.toLowerCase();
    }).toList();
  }

  static Future<void> saveCustomCategories(
    KdbxFile file,
    KdbxBloc kdbxBloc,
    List<KeyNestCategoryItem> customCategories,
  ) async {
    final jsonList = customCategories.map((c) => c.toJson()).toList();
    file.body.meta.customData[customDataKey] = jsonEncode(jsonList);
    await kdbxBloc.saveFile(file);
  }

  static Future<void> addCategory({
    required KdbxFile file,
    required KdbxBloc kdbxBloc,
    required KeyNestCategoryItem category,
  }) async {
    final list = getCustomCategories(file);
    list.removeWhere(
      (c) => c.name.toLowerCase() == category.name.toLowerCase(),
    );
    list.add(category);
    await saveCustomCategories(file, kdbxBloc, list);
  }

  static Future<void> updateCategory({
    required KdbxFile file,
    required KdbxBloc kdbxBloc,
    required String oldName,
    required KeyNestCategoryItem updated,
  }) async {
    final list = getCustomCategories(file);
    final idx = list.indexWhere(
      (c) => c.name.toLowerCase() == oldName.toLowerCase(),
    );
    if (idx != -1) {
      list[idx] = updated;
    } else {
      list.add(updated);
    }

    if (oldName.toLowerCase() != updated.name.toLowerCase()) {
      for (final entry in file.body.rootGroup.getAllEntries()) {
        final cat = KeyNestItemTypeHelper.getCategory(entry);
        if (cat.toLowerCase() == oldName.toLowerCase()) {
          KeyNestItemTypeHelper.setCategory(entry, updated.name);
        }
      }
    }

    await saveCustomCategories(file, kdbxBloc, list);
  }

  static Future<void> deleteCategory({
    required KdbxFile file,
    required KdbxBloc kdbxBloc,
    required String categoryName,
    String? reassignTo = 'General',
  }) async {
    final list = getCustomCategories(file);
    list.removeWhere((c) => c.name.toLowerCase() == categoryName.toLowerCase());

    for (final entry in file.body.rootGroup.getAllEntries()) {
      final cat = KeyNestItemTypeHelper.getCategory(entry);
      if (cat.toLowerCase() == categoryName.toLowerCase()) {
        if (reassignTo != null && reassignTo.isNotEmpty) {
          KeyNestItemTypeHelper.setCategory(entry, reassignTo);
        } else {
          entry.removeString(KdbxKey('ItemCategory'));
        }
      }
    }

    await saveCustomCategories(file, kdbxBloc, list);
  }
}

/// Interactive modal bottom sheet or dialog for picking a category.
class _CategoryBottomSheet extends StatefulWidget {
  const _CategoryBottomSheet({
    required this.selectedCategory,
    required this.showAllOption,
    this.file,
    this.isDialog = false,
  });

  /// Vault whose categories are offered. Without one, those of the vault being
  /// shown, or of all open vaults.
  final KdbxFile? file;

  final String? selectedCategory;
  final bool showAllOption;
  final bool isDialog;

  @override
  State<_CategoryBottomSheet> createState() => _CategoryBottomSheetState();
}

class _CategoryBottomSheetState extends State<_CategoryBottomSheet> {
  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final kdbxBloc = context.watch<KdbxBloc>();
    final shownFile =
        widget.file ?? KeyNestVaultScope.instance.getSelectedVault(kdbxBloc);
    final files = shownFile != null ? [shownFile] : kdbxBloc.openedFilesKdbx;
    final currentFile = files.firstOrNull;
    final categories = KeyNestCategoryService.categoriesOf(files);

    return KeyNestSheetFrame(
      title: widget.showAllOption
          ? loc.categoryPickerFilterTitle
          : loc.categoryPickerChooseTitle,
      isDialog: widget.isDialog,
      children: [
        KeyNestChoiceRow(
          leading: _CategoryTile(
            icon: KeyNestSymbols.add,
            background: Colors.transparent,
            foreground: theme.colorScheme.primary,
          ),
          title: loc.manageCategoriesNewCategory,
          color: theme.colorScheme.primary,
          onTap: () async {
            final navigator = Navigator.of(context);
            final newCat = await KeyNestCategories.showCategoryEditorDialog(
              context,
              takenNames: {for (final c in categories) c.name},
            );
            if (newCat != null && newCat.name.isNotEmpty) {
              if (currentFile != null) {
                await KeyNestCategoryService.addCategory(
                  file: currentFile,
                  kdbxBloc: kdbxBloc,
                  category: newCat,
                );
              }
              navigator.pop(newCat.name);
            }
          },
        ),
        if (widget.showAllOption)
          KeyNestChoiceRow(
            leading: _CategoryTile(
              icon: KeyNestSymbols.allInclusive,
              background: KeyNestHue.neutral.container(isDark),
              foreground: KeyNestHue.neutral.content(isDark),
            ),
            title: loc.categoryPickerAll,
            isSelected:
                widget.selectedCategory == null ||
                widget.selectedCategory == 'All',
            onTap: () => Navigator.pop(context, 'All'),
          ),
        for (final category in categories)
          KeyNestChoiceRow(
            leading: _CategoryTile.of(
              category.icon,
              category.color ?? theme.colorScheme.primary,
              isDark,
            ),
            title: storedNameLabel(loc, category.name),
            isSelected: widget.selectedCategory == category.name,
            onTap: () => Navigator.pop(context, category.name),
          ),
      ],
    );
  }
}

/// Icon of a category on a soft tint of its color.
class _CategoryTile extends StatelessWidget {
  const _CategoryTile({
    required this.icon,
    required this.background,
    required this.foreground,
    this.size = 36,
  });

  factory _CategoryTile.of(
    IconData icon,
    Color color,
    bool isDark, {
    double size = 36,
  }) {
    final tones = KeyNestCategories.tones(color, isDark);
    return _CategoryTile(
      icon: icon,
      background: tones.container,
      foreground: tones.content,
      size: size,
    );
  }

  final IconData icon;
  final Color background;
  final Color foreground;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: background,
      borderRadius: BorderRadius.circular(size * 0.32),
    ),
    child: Icon(icon, size: size * 0.55, color: foreground),
  );
}

/// Dialog for creating or editing a category.
class _CategoryEditorDialog extends StatefulWidget {
  const _CategoryEditorDialog({this.existing, required this.takenNames});

  final KeyNestCategoryItem? existing;

  /// Lower-case names of the other categories. Reusing one would merge them.
  final Set<String> takenNames;

  @override
  State<_CategoryEditorDialog> createState() => _CategoryEditorDialogState();
}

class _CategoryEditorDialogState extends State<_CategoryEditorDialog> {
  late final TextEditingController _nameController;
  String? _nameError;

  bool get _isBuiltIn => KeyNestCategories.defaultCategories.any(
    (c) => c.name.toLowerCase() == widget.existing?.name.toLowerCase(),
  );
  late Color _selectedColor;
  late IconData _selectedIcon;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.existing?.name ?? '');
    _selectedColor =
        widget.existing?.color ?? KeyNestCategories.availableColors.first;
    _selectedIcon = widget.existing?.icon ?? KeyNestSymbols.folder;
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isEditing = widget.existing != null;

    final chosen = KeyNestCategories.tones(_selectedColor, isDark);

    return AlertDialog(
      insetPadding: KeyNestDialogDefaults.insetPadding,
      title: KeyNestDialogTitle(
        title: isEditing
            ? loc.manageCategoriesEditCategory
            : loc.categoryEditorNewTitle,
        icon: isEditing ? KeyNestSymbols.edit : KeyNestSymbols.add,
      ),
      content: SizedBox(
        width: 400,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  _CategoryTile.of(
                    _selectedIcon,
                    _selectedColor,
                    isDark,
                    size: 48,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ValueListenableBuilder<TextEditingValue>(
                          valueListenable: _nameController,
                          builder: (context, value, _) {
                            final text = value.text.trim();
                            return Text(
                              text.isEmpty ? loc.categoryEditorName : text,
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: text.isEmpty
                                    ? KeyNestTokens.textSecondaryFor(isDark)
                                    : KeyNestTokens.textPrimaryFor(isDark),
                              ),
                            );
                          },
                        ),
                        Text(
                          isEditing
                              ? loc.categoryEditorEditing
                              : loc.categoryEditorPreview,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: KeyNestTokens.textSecondaryFor(isDark),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _nameController,
                // A built-in name would come back next to the new one.
                readOnly: _isBuiltIn,
                autofocus: !isEditing,
                onChanged: (_) {
                  if (_nameError != null) {
                    setState(() => _nameError = null);
                  }
                },
                textCapitalization: TextCapitalization.words,
                decoration: InputDecoration(
                  labelText: loc.categoryEditorName,
                  errorText: _nameError,
                  helperText: _isBuiltIn ? loc.categoryEditorBuiltInHelp : null,
                  hintText: loc.categoryEditorNameHint,
                  prefixIcon: const Icon(KeyNestSymbols.label, size: 20),
                ),
              ),
              const SizedBox(height: 20),
              KeyNestSectionLabel(loc.categoryEditorColor),
              Wrap(
                children: [
                  for (final color in KeyNestCategories.availableColors)
                    KeyNestSwatch(
                      color: color,
                      isSelected: _selectedColor.toARGB32() == color.toARGB32(),
                      onTap: () => setState(() => _selectedColor = color),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              KeyNestSectionLabel(loc.categoryEditorIcon),
              Wrap(
                spacing: 4,
                runSpacing: 4,
                children: [
                  for (final icon in KeyNestCategories.availableIcons)
                    _IconChoice(
                      icon: icon,
                      isSelected: _selectedIcon.codePoint == icon.codePoint,
                      background: chosen.container,
                      foreground: chosen.content,
                      onTap: () => setState(() => _selectedIcon = icon),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(loc.cancel),
        ),
        FilledButton(
          onPressed: () {
            final name = _nameController.text.trim();
            if (name.isEmpty ||
                widget.takenNames.contains(name.toLowerCase())) {
              setState(
                () => _nameError = name.isEmpty
                    ? loc.categoryEditorNameMissing
                    : loc.categoryEditorNameTaken,
              );
              return;
            }
            Navigator.of(context).pop(
              KeyNestCategoryItem(
                name: name,
                icon: _selectedIcon,
                color: _selectedColor,
                isCustom: true,
              ),
            );
          },
          child: Text(
            isEditing
                ? loc.categoryEditorSaveChanges
                : loc.categoryEditorCreate,
          ),
        ),
      ],
    );
  }
}

class _IconChoice extends StatelessWidget {
  const _IconChoice({
    required this.icon,
    required this.isSelected,
    required this.background,
    required this.foreground,
    required this.onTap,
  });

  final IconData icon;
  final bool isSelected;
  final Color background;
  final Color foreground;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final radius = BorderRadius.circular(KeyNestTokens.radiusCompact);
    return Semantics(
      button: true,
      selected: isSelected,
      child: Material(
        color: isSelected ? background : Colors.transparent,
        borderRadius: radius,
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: SizedBox.square(
            dimension: 44,
            child: Icon(
              icon,
              size: 22,
              color: isSelected
                  ? foreground
                  : KeyNestTokens.textSecondaryFor(isDark),
            ),
          ),
        ),
      ),
    );
  }
}

class KeyNestCategoryPicker {
  static Future<String?> show(
    BuildContext context, {
    String? selectedCategory,
    bool showAllOption = true,
    KdbxFile? file,
  }) {
    return KeyNestCategories.showCategoryBottomSheet(
      context: context,
      selectedCategory: selectedCategory,
      showAllOption: showAllOption,
      file: file,
    );
  }
}
