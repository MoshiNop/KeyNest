import 'package:flutter/material.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/widgets/keynest_custom_field_sheet.dart';
import 'package:keynest/ui/widgets/keynest_dispose_scope.dart';
import 'package:keynest/ui/widgets/keynest_sheet_frame.dart';
import 'package:keynest/utils/dialog_utils.dart';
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

  static List<KeyNestFieldOption> get fieldOptions => _options;

  static Future<KeyNestAddFieldResult?> show(BuildContext context) async {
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
        label: option.promptLabel ?? 'Switch Field Label',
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
        label: option.promptLabel ?? 'Date Field Label',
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
      label: option.promptLabel ?? 'Field Name',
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

  static final List<KeyNestFieldOption> _options = [
    const KeyNestFieldOption(
      title: 'Authenticator (2FA / TOTP)',
      subtitle: 'Live 6-digit verification code token',
      icon: KeyNestSymbols.timer,
      fixedKey: KdbxKeyCommon.OTP,
      isProtected: true,
      customKind: CustomFieldKind.authenticator,
    ),
    const KeyNestFieldOption(
      title: 'Secret / Hidden Field',
      subtitle: 'Masked value for API keys, recovery phrases',
      icon: KeyNestSymbols.lock,
      promptLabel: 'Field Label (e.g. API Secret, Security Key)',
      defaultName: 'Secret',
      isProtected: true,
      customKind: CustomFieldKind.hidden,
    ),
    KeyNestFieldOption(
      title: 'PIN Code',
      subtitle: 'Numeric security PIN or pass-code',
      icon: KeyNestSymbols.pin,
      fixedKey: KdbxKey('PIN'),
      isProtected: true,
      customKind: CustomFieldKind.pin,
    ),
    const KeyNestFieldOption(
      title: 'Text Field',
      subtitle: 'Custom single-line text (e.g. Account Number)',
      icon: KeyNestSymbols.textFields,
      promptLabel: 'Field Label (e.g. Account No, Member ID)',
      defaultName: 'Custom Field',
      isProtected: false,
      customKind: CustomFieldKind.text,
    ),
    KeyNestFieldOption(
      title: 'Notes',
      subtitle: 'Additional notes or remarks',
      icon: KeyNestSymbols.notes,
      fixedKey: KdbxKey('Notes'),
      isProtected: false,
    ),
    KeyNestFieldOption(
      title: 'Secondary URL / Website',
      subtitle: 'Alternative login or portal address',
      icon: KeyNestSymbols.link,
      fixedKey: KdbxKey('URL 2'),
      isProtected: false,
    ),
    const KeyNestFieldOption(
      title: 'Date / Expiration',
      subtitle: 'Renewal date or milestone calendar timestamp',
      icon: KeyNestSymbols.calendarToday,
      promptLabel: 'Date Field Label (e.g. Expires, Renew Date)',
      defaultName: 'Expires',
      isProtected: false,
      customKind: CustomFieldKind.date,
    ),
    const KeyNestFieldOption(
      title: 'Switch / Boolean',
      subtitle: 'On / off toggle switch for boolean settings',
      icon: KeyNestSymbols.toggleOn,
      promptLabel: 'Field Label (e.g. 2FA Enabled, Auto-Pay)',
      defaultName: '',
      isProtected: false,
      customKind: CustomFieldKind.yesNo,
    ),
    KeyNestFieldOption(
      title: 'Tags / Labels',
      subtitle: 'Semicolon-separated tags (e.g. Personal; Finance)',
      icon: KeyNestSymbols.tag,
      fixedKey: KdbxKey('Tags'),
      isProtected: false,
    ),
  ];

  @override
  Widget build(BuildContext context) => KeyNestSheetFrame(
    title: 'Add Custom Field',
    subtitle: 'Choose a specialized field type or custom attribute',
    isDialog: isDialog,
    children: [
      for (final option in _options)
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
                      hintText: 'Enter name',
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
                    child: const Text('Cancel'),
                  ),
                  ElevatedButton(
                    onPressed: isValid
                        ? () => Navigator.of(
                            dialogCtx,
                          ).pop(controller.text.trim())
                        : null,
                    child: const Text('Add Field'),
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
              final isValid = controller.text.trim().isNotEmpty;
              return AlertDialog(
                insetPadding: KeyNestDialogDefaults.insetPadding,
                actionsOverflowDirection: VerticalDirection.down,
                title: KeyNestDialogTitle(
                  title: 'Add Switch Field',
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
                          hintText: 'e.g. 2FA Enabled, Auto-Pay',
                        ),
                        onChanged: (_) => setDialogState(() {}),
                      ),
                      const SizedBox(height: 16),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(isTrue ? 'State: On' : 'State: Off'),
                        subtitle: Text(isTrue ? 'Enabled' : 'Disabled'),
                        value: isTrue,
                        onChanged: (val) => setDialogState(() => isTrue = val),
                      ),
                    ],
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(dialogCtx).pop(null),
                    child: const Text('Cancel'),
                  ),
                  ElevatedButton(
                    onPressed: isValid
                        ? () => Navigator.of(dialogCtx).pop(
                            (controller.text.trim(), isTrue),
                          )
                        : null,
                    child: const Text('Add Field'),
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
              final isValid = controller.text.trim().isNotEmpty;
              return AlertDialog(
                insetPadding: KeyNestDialogDefaults.insetPadding,
                actionsOverflowDirection: VerticalDirection.down,
                title: KeyNestDialogTitle(
                  title: 'Add Date / Expiration',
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
                          hintText: 'e.g. Expires, Renew Date',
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
                            labelText: 'Select Date',
                            suffixIcon: const Icon(
                              KeyNestSymbols.calendarToday,
                              size: 20,
                            ),
                          ),
                          child: Text(
                            dateController.text.isNotEmpty
                                ? dateController.text
                                : 'Tap to select date',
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
                    child: const Text('Cancel'),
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
                    child: const Text('Add Field'),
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
