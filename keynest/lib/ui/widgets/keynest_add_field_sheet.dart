import 'package:flutter/material.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/widgets/keynest_custom_field_sheet.dart';
import 'package:keynest/ui/widgets/keynest_dispose_scope.dart';
import 'package:keynest/ui/widgets/keynest_sheet_frame.dart';
import 'package:keynest/utils/dialog_utils.dart';
import 'package:keynest/utils/loc.dart';
import 'package:keynest/utils/platform.dart';

class KeyNestAddFieldResult {
  const KeyNestAddFieldResult({
    required this.key,
    this.isProtected = false,
    this.customKind,
    this.initialValue,
  });

  final KdbxKey key;
  final bool isProtected;
  final CustomFieldKind? customKind;
  final String? initialValue;
}

class KeyNestFieldOption {
  const KeyNestFieldOption({
    required this.title,
    required this.subtitle,
    required this.icon,
    this.fixedKey,
    this.promptLabel,
    this.defaultName,
    this.isProtected = false,
    this.customKind,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final KdbxKey? fixedKey;
  final String? promptLabel;
  final String? defaultName;
  final bool isProtected;
  final CustomFieldKind? customKind;
}

class KeyNestAddFieldSheet extends StatelessWidget {
  const KeyNestAddFieldSheet({super.key, this.isDialog = false});

  final bool isDialog;

  /// The options with their English texts.
  static List<KeyNestFieldOption> get fieldOptions =>
      _optionsFor(lookupAppLocalizations(const Locale('en')));

  static Future<KeyNestAddFieldResult?> show(BuildContext context) async {
    final loc = context.loc;
    final KeyNestFieldOption? option;
    if (KeyNestPlatform.isDesktopOrWeb) {
      option = await showDialog<KeyNestFieldOption>(
        context: context,
        barrierDismissible: true,
        builder: (context) => Dialog(
          clipBehavior: Clip.antiAlias,
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 24,
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 460,
              maxHeight: 600,
            ),
            child: const KeyNestAddFieldSheet(isDialog: true),
          ),
        ),
      );
    } else {
      option = await showModalBottomSheet<KeyNestFieldOption>(
        context: context,
        backgroundColor: Colors.transparent,
        isScrollControlled: true,
        builder: (context) => const KeyNestAddFieldSheet(),
      );
    }
    if (option == null || !context.mounted) {
      return null;
    }
    if (option.fixedKey != null) {
      return KeyNestAddFieldResult(
        key: option.fixedKey!,
        isProtected: option.isProtected,
        customKind: option.customKind,
      );
    }
    if (option.customKind == CustomFieldKind.yesNo) {
      final res = await _promptSwitchField(
        context,
        label: option.promptLabel ?? loc.addFieldSwitchLabelPrompt,
        initial: option.defaultName ?? '',
      );
      if (res == null || res.$1.trim().isEmpty) {
        return null;
      }
      return KeyNestAddFieldResult(
        key: KdbxKey(res.$1.trim()),
        isProtected: false,
        customKind: CustomFieldKind.yesNo,
        initialValue: res.$2 ? 'Yes' : 'No',
      );
    }
    if (option.customKind == CustomFieldKind.date) {
      final res = await _promptDateField(
        context,
        label: option.promptLabel ?? loc.addFieldDateLabelPrompt,
        initial: option.defaultName ?? 'Expires',
      );
      if (res == null || res.$1.trim().isEmpty) {
        return null;
      }
      return KeyNestAddFieldResult(
        key: KdbxKey(res.$1.trim()),
        isProtected: false,
        customKind: CustomFieldKind.date,
        initialValue: res.$2,
      );
    }
    final name = await _promptFieldName(
      context,
      label: option.promptLabel ?? loc.addFieldNamePrompt,
      initial: option.defaultName ?? '',
    );
    if (name == null || name.trim().isEmpty) {
      return null;
    }
    return KeyNestAddFieldResult(
      key: KdbxKey(name.trim()),
      isProtected: option.isProtected,
      customKind: option.customKind,
    );
  }

  static List<KeyNestFieldOption> _optionsFor(AppLocalizations loc) => [
    KeyNestFieldOption(
      title: loc.addFieldAuthenticatorTitle,
      subtitle: loc.addFieldAuthenticatorSubtitle,
      icon: KeyNestSymbols.timer,
      fixedKey: KdbxKeyCommon.OTP,
      isProtected: true,
      customKind: CustomFieldKind.authenticator,
    ),
    KeyNestFieldOption(
      title: loc.addFieldSecretTitle,
      subtitle: loc.addFieldSecretSubtitle,
      icon: KeyNestSymbols.lock,
      promptLabel: loc.addFieldSecretLabelPrompt,
      defaultName: 'Secret',
      isProtected: true,
      customKind: CustomFieldKind.hidden,
    ),
    KeyNestFieldOption(
      title: loc.addFieldPinTitle,
      subtitle: loc.addFieldPinSubtitle,
      icon: KeyNestSymbols.pin,
      fixedKey: KdbxKey('PIN'),
      isProtected: true,
      customKind: CustomFieldKind.pin,
    ),
    KeyNestFieldOption(
      title: loc.addFieldTextTitle,
      subtitle: loc.addFieldTextSubtitle,
      icon: KeyNestSymbols.textFields,
      promptLabel: loc.addFieldTextLabelPrompt,
      defaultName: 'Custom Field',
      isProtected: false,
      customKind: CustomFieldKind.text,
    ),
    KeyNestFieldOption(
      title: loc.commonNotes,
      subtitle: loc.addFieldNotesSubtitle,
      icon: KeyNestSymbols.notes,
      fixedKey: KdbxKey('Notes'),
      isProtected: false,
    ),
    KeyNestFieldOption(
      title: loc.addFieldUrlTitle,
      subtitle: loc.addFieldUrlSubtitle,
      icon: KeyNestSymbols.link,
      fixedKey: KdbxKey('URL 2'),
      isProtected: false,
    ),
    KeyNestFieldOption(
      title: loc.addFieldDateTitle,
      subtitle: loc.addFieldDateSubtitle,
      icon: KeyNestSymbols.calendarToday,
      promptLabel: loc.addFieldDateExampleLabelPrompt,
      defaultName: 'Expires',
      isProtected: false,
      customKind: CustomFieldKind.date,
    ),
    KeyNestFieldOption(
      title: loc.addFieldSwitchTitle,
      subtitle: loc.addFieldSwitchSubtitle,
      icon: KeyNestSymbols.toggleOn,
      promptLabel: loc.addFieldSwitchExampleLabelPrompt,
      defaultName: '',
      isProtected: false,
      customKind: CustomFieldKind.yesNo,
    ),
    KeyNestFieldOption(
      title: loc.addFieldTagsTitle,
      subtitle: loc.addFieldTagsSubtitle,
      icon: KeyNestSymbols.tag,
      fixedKey: KdbxKey('Tags'),
      isProtected: false,
    ),
  ];

  @override
  Widget build(BuildContext context) => KeyNestSheetFrame(
    title: context.loc.addFieldSheetTitle,
    subtitle: context.loc.addFieldSheetSubtitle,
    isDialog: isDialog,
    children: [
      for (final option in _optionsFor(context.loc))
        KeyNestChoiceRow(
          leading: KeyNestItemAvatar(size: 40, icon: option.icon),
          title: option.title,
          subtitle: option.subtitle,
          onTap: () => Navigator.of(context).pop(option),
        ),
    ],
  );

  static Future<String?> _promptFieldName(
    BuildContext context, {
    required String label,
    required String initial,
  }) async {
    final controller = TextEditingController(text: initial);
    if (initial.isNotEmpty) {
      controller.selection = TextSelection(
        baseOffset: 0,
        extentOffset: initial.length,
      );
    }

    return showDialog<String>(
      context: context,
      builder: (dialogCtx) {
        return KeyNestDisposeScope(
          disposables: [controller],
          child: StatefulBuilder(
            builder: (context, setDialogState) {
              final loc = context.loc;
              final isValid = controller.text.trim().isNotEmpty;
              return AlertDialog(
                insetPadding: KeyNestDialogDefaults.insetPadding,
                actionsOverflowDirection: VerticalDirection.down,
                title: KeyNestDialogTitle(
                  title: label,
                ),
                content: SingleChildScrollView(
                  child: TextField(
                    controller: controller,
                    autofocus: true,
                    textCapitalization: TextCapitalization.words,
                    decoration: InputDecoration(
                      hintText: loc.addFieldNameHint,
                    ),
                    onChanged: (_) => setDialogState(() {}),
                    onSubmitted: (val) {
                      final trimmed = val.trim();
                      if (trimmed.isNotEmpty) {
                        Navigator.of(dialogCtx).pop(trimmed);
                      }
                    },
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(dialogCtx).pop(null),
                    child: Text(loc.cancel),
                  ),
                  ElevatedButton(
                    onPressed: isValid
                        ? () => Navigator.of(
                            dialogCtx,
                          ).pop(controller.text.trim())
                        : null,
                    child: Text(loc.entryAddField),
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }

  static Future<(String, bool)?> _promptSwitchField(
    BuildContext context, {
    required String label,
    required String initial,
  }) async {
    final controller = TextEditingController(text: initial);
    bool isTrue = false;

    return showDialog<(String, bool)>(
      context: context,
      builder: (dialogCtx) {
        return KeyNestDisposeScope(
          disposables: [controller],
          child: StatefulBuilder(
            builder: (context, setDialogState) {
              final loc = context.loc;
              final isValid = controller.text.trim().isNotEmpty;
              return AlertDialog(
                insetPadding: KeyNestDialogDefaults.insetPadding,
                actionsOverflowDirection: VerticalDirection.down,
                title: KeyNestDialogTitle(
                  title: loc.addFieldSwitchDialogTitle,
                  icon: KeyNestSymbols.toggleOn,
                ),
                content: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextField(
                        controller: controller,
                        autofocus: true,
                        textCapitalization: TextCapitalization.words,
                        decoration: InputDecoration(
                          labelText: label,
                          hintText: loc.addFieldSwitchHint,
                        ),
                        onChanged: (_) => setDialogState(() {}),
                      ),
                      const SizedBox(height: 16),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          isTrue
                              ? loc.customFieldSwitchStateOn
                              : loc.customFieldSwitchStateOff,
                        ),
                        subtitle: Text(
                          isTrue
                              ? loc.customFieldSwitchEnabled
                              : loc.customFieldSwitchDisabled,
                        ),
                        value: isTrue,
                        onChanged: (val) => setDialogState(() => isTrue = val),
                      ),
                    ],
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(dialogCtx).pop(null),
                    child: Text(loc.cancel),
                  ),
                  ElevatedButton(
                    onPressed: isValid
                        ? () => Navigator.of(dialogCtx).pop(
                            (controller.text.trim(), isTrue),
                          )
                        : null,
                    child: Text(loc.entryAddField),
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }

  static Future<(String, String)?> _promptDateField(
    BuildContext context, {
    required String label,
    required String initial,
  }) async {
    final controller = TextEditingController(text: initial);
    DateTime? selectedDate = DateTime.now();
    String formattedDate =
        '${selectedDate.year.toString().padLeft(4, '0')}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.day.toString().padLeft(2, '0')}';
    final dateController = TextEditingController(text: formattedDate);

    return showDialog<(String, String)>(
      context: context,
      builder: (dialogCtx) {
        return KeyNestDisposeScope(
          disposables: [controller, dateController],
          child: StatefulBuilder(
            builder: (context, setDialogState) {
              final loc = context.loc;
              final isValid = controller.text.trim().isNotEmpty;
              return AlertDialog(
                insetPadding: KeyNestDialogDefaults.insetPadding,
                actionsOverflowDirection: VerticalDirection.down,
                title: KeyNestDialogTitle(
                  title: loc.addFieldDateDialogTitle,
                  icon: KeyNestSymbols.calendarToday,
                ),
                content: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextField(
                        controller: controller,
                        autofocus: true,
                        textCapitalization: TextCapitalization.words,
                        decoration: InputDecoration(
                          labelText: label,
                          hintText: loc.addFieldDateHint,
                        ),
                        onChanged: (_) => setDialogState(() {}),
                      ),
                      const SizedBox(height: 16),
                      InkWell(
                        onTap: () async {
                          final picked = await showDatePicker(
                            context: dialogCtx,
                            initialDate: selectedDate ?? DateTime.now(),
                            firstDate: DateTime(1900),
                            lastDate: DateTime(2100),
                          );
                          if (picked != null) {
                            setDialogState(() {
                              selectedDate = picked;
                              formattedDate =
                                  '${picked.year.toString().padLeft(4, '0')}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
                              dateController.text = formattedDate;
                            });
                          }
                        },
                        borderRadius: BorderRadius.circular(
                          KeyNestTokens.radiusCompact,
                        ),
                        child: InputDecorator(
                          decoration: InputDecoration(
                            labelText: loc.addFieldDateValueLabel,
                            suffixIcon: const Icon(
                              KeyNestSymbols.calendarToday,
                              size: 20,
                            ),
                          ),
                          child: Text(
                            dateController.text.isNotEmpty
                                ? dateController.text
                                : loc.addFieldDateValueHint,
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(dialogCtx).pop(null),
                    child: Text(loc.cancel),
                  ),
                  ElevatedButton(
                    onPressed: isValid
                        ? () => Navigator.of(dialogCtx).pop(
                            (
                              controller.text.trim(),
                              dateController.text.trim(),
                            ),
                          )
                        : null,
                    child: Text(loc.entryAddField),
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }
}
