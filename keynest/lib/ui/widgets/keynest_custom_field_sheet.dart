import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/barcodescan_screen.dart';
import 'package:keynest/ui/widgets/keynest_dispose_scope.dart';
import 'package:keynest/ui/widgets/keynest_sheet_frame.dart';
import 'package:keynest/utils/dialog_utils.dart';
import 'package:keynest/utils/loc.dart';
import 'package:keynest/utils/platform.dart';
import 'package:keynest/utils/totp_parser.dart';

enum CustomFieldKind {
  text,
  hidden,
  pin,
  date,
  yesNo,
  authenticator,
}

class CustomFieldTypeItem {
  const CustomFieldTypeItem({
    required this.kind,
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final CustomFieldKind kind;
  final String title;
  final String subtitle;
  final IconData icon;
}

class CustomFieldModel {
  CustomFieldModel({
    required this.key,
    required this.value,
    required this.kind,
  });

  String key;
  String value;
  CustomFieldKind kind;
}

class KeyNestCustomFieldSheet extends StatelessWidget {
  const KeyNestCustomFieldSheet({super.key, this.isDialog = false});

  final bool isDialog;

  static List<CustomFieldTypeItem> fieldTypes(AppLocalizations loc) => [
    CustomFieldTypeItem(
      kind: CustomFieldKind.text,
      title: loc.customFieldTextTitle,
      subtitle: loc.customFieldTextSubtitle,
      icon: KeyNestSymbols.textFields,
    ),
    CustomFieldTypeItem(
      kind: CustomFieldKind.hidden,
      title: loc.customFieldHiddenTitle,
      subtitle: loc.customFieldHiddenSubtitle,
      icon: KeyNestSymbols.lock,
    ),
    CustomFieldTypeItem(
      kind: CustomFieldKind.pin,
      title: loc.customFieldPinTitle,
      subtitle: loc.customFieldPinSubtitle,
      icon: KeyNestSymbols.pin,
    ),
    CustomFieldTypeItem(
      kind: CustomFieldKind.date,
      title: loc.customFieldDateTitle,
      subtitle: loc.customFieldDateSubtitle,
      icon: KeyNestSymbols.calendarToday,
    ),
    CustomFieldTypeItem(
      kind: CustomFieldKind.yesNo,
      title: loc.addFieldSwitchTitle,
      subtitle: loc.customFieldSwitchSubtitle,
      icon: KeyNestSymbols.toggleOn,
    ),
    CustomFieldTypeItem(
      kind: CustomFieldKind.authenticator,
      title: loc.customFieldAuthenticatorTitle,
      subtitle: loc.customFieldAuthenticatorSubtitle,
      icon: KeyNestSymbols.timer,
    ),
  ];

  static Future<CustomFieldKind?> show(BuildContext context) {
    if (KeyNestPlatform.isDesktopOrWeb) {
      return showDialog<CustomFieldKind>(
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
              maxWidth: 440,
              maxHeight: 560,
            ),
            child: const KeyNestCustomFieldSheet(isDialog: true),
          ),
        ),
      );
    }
    return showModalBottomSheet<CustomFieldKind>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => const KeyNestCustomFieldSheet(),
    );
  }

  /// Returns whether [value] represents a boolean true state.
  static bool isTruthy(String? value) {
    if (value == null) {
      return false;
    }
    final lower = value.trim().toLowerCase();
    return lower == 'yes' || lower == 'true' || lower == '1' || lower == 'on';
  }

  /// Converts a boolean [val] to string, preserving original format if available.
  static String boolToString(bool val, {String? originalValue}) {
    if (originalValue != null) {
      final lower = originalValue.trim().toLowerCase();
      if (lower == 'true' || lower == 'false') {
        return val ? 'true' : 'false';
      }
      if (lower == '1' || lower == '0') {
        return val ? '1' : '0';
      }
    }
    return val ? 'Yes' : 'No';
  }

  /// Resolves the authentic [CustomFieldKind] for a given KDBX string entry.
  ///
  /// A field is classified as a boolean switch ONLY if it is explicitly marked
  /// with a supported type marker (e.g. `entry.customData['FieldType_$fieldKey']`).
  /// Standard common fields (Notes, Title, UserName, Password, URL) and ordinary
  /// text fields containing "Yes", "No", "True", or "False" are never converted
  /// into switches.
  static CustomFieldKind resolveFieldKind(
    KdbxEntry entry,
    String fieldKey, {
    String? value,
    bool isProtected = false,
  }) {
    // 1. Built-in standard keys must never be custom switches
    if (fieldKey == 'Notes' ||
        fieldKey == 'Title' ||
        fieldKey == 'UserName' ||
        fieldKey == 'Password' ||
        fieldKey == 'URL') {
      return isProtected ? CustomFieldKind.hidden : CustomFieldKind.text;
    }

    // 2. Explicit field type metadata from customData
    final customDataKind = entry.customData['FieldType_$fieldKey'];
    if (customDataKind != null && customDataKind.isNotEmpty) {
      final cdLower = customDataKind.toLowerCase();
      if (cdLower == 'yesno' ||
          cdLower == 'boolean' ||
          cdLower == 'switch' ||
          cdLower == 'bool') {
        return CustomFieldKind.yesNo;
      }
      for (final k in CustomFieldKind.values) {
        if (k.name.toLowerCase() == cdLower) {
          return k;
        }
      }
    }

    // 3. Fallback for non-switch specialized types (PIN, Date, Authenticator, Hidden)
    // Never infer a switch from text value!
    final lowerKey = fieldKey.toLowerCase();
    if (lowerKey.contains('pin')) {
      return CustomFieldKind.pin;
    }
    if (lowerKey.contains('date') ||
        lowerKey.contains('dob') ||
        lowerKey.contains('expiry') ||
        lowerKey.contains('valid')) {
      return CustomFieldKind.date;
    }
    if (lowerKey.contains('otp') ||
        lowerKey.contains('2fa') ||
        lowerKey.contains('totp') ||
        lowerKey.contains('authenticator')) {
      return CustomFieldKind.authenticator;
    }
    if (isProtected ||
        lowerKey.contains('secret') ||
        lowerKey.contains('pass') ||
        lowerKey.contains('security') ||
        lowerKey.contains('answer')) {
      return CustomFieldKind.hidden;
    }
    return CustomFieldKind.text;
  }

  /// Returns a meaningful icon based on field [kind] or [fieldName] keywords.
  static IconData getIconForField(
    String fieldName, {
    CustomFieldKind? kind,
    IconData? fallback,
  }) {
    // 1. Explicit kind check
    if (kind == CustomFieldKind.authenticator) {
      return KeyNestSymbols.shield;
    }
    if (kind == CustomFieldKind.pin) {
      return KeyNestSymbols.pin;
    }
    if (kind == CustomFieldKind.hidden) {
      return KeyNestSymbols.lock;
    }
    if (kind == CustomFieldKind.date) {
      return KeyNestSymbols.calendarToday;
    }
    if (kind == CustomFieldKind.yesNo) {
      return KeyNestSymbols.toggleOn;
    }

    // 2. Name-based semantic recognition
    final lower = fieldName.trim().toLowerCase();

    // Authenticator / TOTP / 2FA
    if (lower.contains('otp') ||
        lower.contains('totp') ||
        lower.contains('2fa') ||
        lower.contains('mfa') ||
        lower.contains('authenticator')) {
      return KeyNestSymbols.shield;
    }

    // Email
    if (lower.contains('mail')) {
      return KeyNestSymbols.mail;
    }

    // Username / account / login
    if (lower.contains('user') ||
        lower.contains('login') ||
        lower.contains('account') ||
        lower.contains('member') ||
        lower.contains('profile')) {
      return KeyNestSymbols.person;
    }

    // Password / secret / keys
    if (lower.contains('pass') ||
        lower.contains('pin') ||
        lower.contains('secret') ||
        lower.contains('seed') ||
        lower.contains('phrase') ||
        lower.contains('cvv') ||
        lower.contains('cvc') ||
        lower.contains('security')) {
      return KeyNestSymbols.lock;
    }
    if (lower.contains('key') ||
        lower.contains('token') ||
        lower.contains('cert')) {
      return KeyNestSymbols.key;
    }

    // URL / website / web
    if (lower.contains('url') ||
        lower.contains('web') ||
        lower.contains('link') ||
        lower.contains('site') ||
        lower.contains('domain') ||
        lower.contains('host')) {
      return KeyNestSymbols.language;
    }

    // Phone / mobile
    if (lower.contains('phone') ||
        lower.contains('mobile') ||
        lower.contains('tel') ||
        lower.contains('cell') ||
        lower.contains('fax') ||
        lower.contains('contact')) {
      return KeyNestSymbols.phone;
    }

    // Date / expiration / time
    if (lower.contains('date') ||
        lower.contains('expiry') ||
        lower.contains('expire') ||
        lower.contains('dob') ||
        lower.contains('born') ||
        lower.contains('valid') ||
        lower.contains('time') ||
        lower.contains('year')) {
      return KeyNestSymbols.calendarToday;
    }

    // Address / location
    if (lower.contains('address') ||
        lower.contains('city') ||
        lower.contains('country') ||
        lower.contains('state') ||
        lower.contains('zip') ||
        lower.contains('postal') ||
        lower.contains('street') ||
        lower.contains('location') ||
        lower.contains('residence')) {
      return KeyNestSymbols.place;
    }

    // Tags / labels
    if (lower.contains('tag') ||
        lower.contains('label') ||
        lower.contains('category') ||
        lower.contains('topic')) {
      return KeyNestSymbols.tag;
    }

    // Card / bank / financial / IBAN
    if (lower.contains('card') ||
        lower.contains('bank') ||
        lower.contains('iban') ||
        lower.contains('swift') ||
        lower.contains('bic') ||
        lower.contains('routing')) {
      return KeyNestSymbols.creditCard;
    }

    // Notes / comments / memo
    if (lower.contains('note') ||
        lower.contains('comment') ||
        lower.contains('memo') ||
        lower.contains('desc')) {
      return KeyNestSymbols.notes;
    }

    // Explicit text kind default
    if (kind == CustomFieldKind.text) {
      return KeyNestSymbols.textFields;
    }

    // Sensible fallback
    return fallback ?? KeyNestSymbols.textSnippet;
  }

  /// A plain secret where the defaults apply, otherwise the full URI: digits,
  /// period and algorithm are part of the code.
  static String _storedTotp(TotpQrData? parsed, String raw) {
    if (parsed == null) {
      return raw;
    }
    final hasDefaults =
        parsed.digits == 6 &&
        parsed.period == 30 &&
        parsed.algorithm.toUpperCase() == 'SHA1';
    return hasDefaults ? parsed.secret : parsed.toOtpAuthUri();
  }

  /// Why [name] cannot be used for a field, or null when it can.
  ///
  /// KDBX field names ignore case, so "password" would replace "Password".
  /// The reason is in English without [loc].
  static String? fieldNameProblem(
    String name, {
    String? currentName,
    Iterable<String> existingKeys = const [],
    Iterable<String> reservedKeys = const [],
    AppLocalizations? loc,
  }) {
    loc ??= lookupAppLocalizations(const Locale('en'));
    final key = KdbxKey(name);
    if (name.isEmpty) {
      return loc.customFieldNameEmpty;
    }
    if (currentName != null && KdbxKey(currentName) == key) {
      return null;
    }
    if (reservedKeys.any((k) => KdbxKey(k) == key)) {
      return loc.customFieldNameReserved(name);
    }
    if (existingKeys.any((k) => KdbxKey(k) == key)) {
      return loc.customFieldNameTaken(name);
    }
    return null;
  }

  /// Prompts user to select a field type (if not provided) and enters field name and value.
  static Future<CustomFieldModel?> promptAddField(
    BuildContext context, {
    CustomFieldKind? initialKind,
    CustomFieldModel? existing,
    Set<String>? existingKeys,
    Set<String> reservedKeys = const {},
  }) async {
    final loc = context.loc;
    CustomFieldKind? kind = initialKind ?? existing?.kind;
    if (kind == null) {
      kind = await KeyNestCustomFieldSheet.show(context);
      if (kind == null || !context.mounted) {
        return null;
      }
    }

    final isAuth = kind == CustomFieldKind.authenticator;
    final defaultKey = isAuth
        ? (existing?.key.isNotEmpty == true ? existing!.key : 'Authenticator')
        : (existing?.key ?? '');
    final nameController = TextEditingController(text: defaultKey);
    final valueController = TextEditingController(text: existing?.value ?? '');
    bool isYesNoTrue = existing != null && isTruthy(existing.value);
    bool obscureValue =
        kind == CustomFieldKind.hidden || kind == CustomFieldKind.pin;
    // Secret-bearing kinds must never feed the keyboard's learning dictionary,
    // even while the value is revealed.
    final isSecretValue =
        kind == CustomFieldKind.hidden || kind == CustomFieldKind.pin || isAuth;

    DateTime? selectedDate;
    if (kind == CustomFieldKind.date &&
        existing != null &&
        existing.value.isNotEmpty) {
      selectedDate = DateTime.tryParse(existing.value.trim());
    }

    String hintName;
    switch (kind) {
      case CustomFieldKind.text:
        hintName = loc.customFieldTextNameHint;
        break;
      case CustomFieldKind.hidden:
        hintName = loc.customFieldHiddenNameHint;
        break;
      case CustomFieldKind.pin:
        hintName = loc.customFieldPinNameHint;
        break;
      case CustomFieldKind.date:
        hintName = loc.customFieldDateNameHint;
        break;
      case CustomFieldKind.yesNo:
        hintName = loc.customFieldSwitchNameHint;
        break;
      case CustomFieldKind.authenticator:
        hintName = 'Authenticator';
        break;
    }

    final types = fieldTypes(loc);
    final typeItem = types.firstWhere(
      (t) => t.kind == kind,
      orElse: () => types.first,
    );
    // `date` is a reserved word in the message format.
    final kindName = kind == CustomFieldKind.date ? 'day' : kind.name;

    final titleText = existing != null
        ? loc.customFieldEditTitle(kindName)
        : loc.customFieldAddTitle(kindName);

    return showDialog<CustomFieldModel>(
      context: context,
      builder: (ctx) {
        return KeyNestDisposeScope(
          disposables: [nameController, valueController],
          child: StatefulBuilder(
            builder: (ctx, setDialogState) {
              final isDark = Theme.of(ctx).brightness == Brightness.dark;

              return AlertDialog(
                insetPadding: KeyNestDialogDefaults.insetPadding,
                actionsOverflowDirection: VerticalDirection.down,
                title: KeyNestDialogTitle(
                  title: titleText,
                  icon: typeItem.icon,
                ),
                content: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (!isAuth) ...[
                        TextField(
                          controller: nameController,
                          autofocus: existing == null,
                          decoration: InputDecoration(
                            labelText: loc.addFieldNamePrompt,
                            hintText: hintName,
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],
                      if (kind == CustomFieldKind.yesNo) ...[
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            isYesNoTrue
                                ? loc.customFieldSwitchStateOn
                                : loc.customFieldSwitchStateOff,
                          ),
                          subtitle: Text(
                            isYesNoTrue
                                ? loc.customFieldSwitchEnabled
                                : loc.customFieldSwitchDisabled,
                          ),
                          value: isYesNoTrue,
                          onChanged: (val) =>
                              setDialogState(() => isYesNoTrue = val),
                        ),
                      ] else if (kind == CustomFieldKind.date) ...[
                        InkWell(
                          onTap: () async {
                            final now = DateTime.now();
                            final picked = await showDatePicker(
                              context: ctx,
                              initialDate: selectedDate ?? now,
                              firstDate: DateTime(1900),
                              lastDate: DateTime(2100),
                            );
                            if (picked != null) {
                              setDialogState(() {
                                selectedDate = picked;
                                final formatted =
                                    '${picked.year.toString().padLeft(4, '0')}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
                                valueController.text = formatted;
                              });
                            }
                          },
                          borderRadius: BorderRadius.circular(
                            KeyNestTokens.radiusCompact,
                          ),
                          child: InputDecorator(
                            decoration: InputDecoration(
                              labelText: loc.customFieldDateValueLabel,
                              suffixIcon: const Icon(
                                KeyNestSymbols.calendarToday,
                                size: 20,
                              ),
                            ),
                            child: Text(
                              valueController.text.isNotEmpty
                                  ? valueController.text
                                  : loc.customFieldDateValueHint,
                              style: Theme.of(ctx).textTheme.bodyLarge
                                  ?.copyWith(
                                    color: valueController.text.isNotEmpty
                                        ? null
                                        : KeyNestTokens.textTertiaryFor(isDark),
                                  ),
                            ),
                          ),
                        ),
                      ] else ...[
                        TextField(
                          controller: valueController,
                          autofocus: isAuth && existing == null,
                          obscureText: obscureValue,
                          enableSuggestions: !isSecretValue,
                          autocorrect: !isSecretValue,
                          keyboardType: kind == CustomFieldKind.pin
                              ? TextInputType.number
                              : TextInputType.text,
                          inputFormatters: kind == CustomFieldKind.pin
                              ? [FilteringTextInputFormatter.digitsOnly]
                              : null,
                          decoration: InputDecoration(
                            labelText: isAuth
                                ? loc.customFieldTotpValueLabel
                                : loc.customFieldValueLabel,
                            hintText: kind == CustomFieldKind.pin
                                ? loc.customFieldPinValueHint
                                : (kind == CustomFieldKind.authenticator
                                      ? loc.customFieldTotpValueHint
                                      : loc.customFieldValueHint),
                            suffixIcon:
                                (kind == CustomFieldKind.hidden ||
                                    kind == CustomFieldKind.pin)
                                ? IconButton(
                                    tooltip: obscureValue
                                        ? loc.customFieldShowValue
                                        : loc.customFieldHideValue,
                                    icon: Icon(
                                      obscureValue
                                          ? KeyNestSymbols.visibility
                                          : KeyNestSymbols.visibilityOff,
                                      size: 20,
                                    ),
                                    onPressed: () {
                                      setDialogState(() {
                                        obscureValue = !obscureValue;
                                      });
                                    },
                                  )
                                : (isAuth
                                      ? IconButton(
                                          icon: const Icon(
                                            KeyNestSymbols.qrCodeScanner,
                                            size: 20,
                                          ),
                                          tooltip: loc.shareCodeInputDialogScan,
                                          onPressed: () async {
                                            final barcodeResult =
                                                await BarcodeScanHelper.scanBarcode(
                                                  ctx,
                                                  titleText:
                                                      loc.customFieldScanTotpTitle,
                                                  formats: const [
                                                    BarcodeFormat.qrCode,
                                                    BarcodeFormat.microQRCode,
                                                  ],
                                                  validator: (rawText) {
                                                    final parsed =
                                                        TotpQrData.parse(
                                                          rawText.trim(),
                                                        );
                                                    if (parsed == null) {
                                                      return loc.customFieldScanTotpInvalid;
                                                    }
                                                    return null;
                                                  },
                                                );
                                            if (barcodeResult
                                                case ScanResultValid(
                                                  barcode: final barcode,
                                                )) {
                                              final raw = barcode.text.trim();
                                              final parsed = TotpQrData.parse(
                                                raw,
                                              );
                                              setDialogState(() {
                                                valueController.text =
                                                    _storedTotp(parsed, raw);
                                              });
                                            }
                                          },
                                        )
                                      : null),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(ctx).pop(null),
                    child: Text(loc.cancel),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      final rawKeyName = nameController.text.trim();
                      final keyName = isAuth
                          ? (rawKeyName.isNotEmpty
                                ? rawKeyName
                                : (existing?.key.isNotEmpty == true
                                      ? existing!.key
                                      : 'Authenticator'))
                          : rawKeyName;
                      final problem = fieldNameProblem(
                        keyName,
                        currentName: existing?.key,
                        existingKeys: existingKeys ?? const {},
                        reservedKeys: reservedKeys,
                        loc: loc,
                      );
                      if (problem != null) {
                        ScaffoldMessenger.of(ctx).showSnackBar(
                          SnackBar(
                            content: Text(problem),
                            duration: const Duration(milliseconds: 2500),
                          ),
                        );
                        return;
                      }

                      String val;
                      if (kind == CustomFieldKind.yesNo) {
                        val = boolToString(
                          isYesNoTrue,
                          originalValue: existing?.value,
                        );
                      } else if (kind == CustomFieldKind.date) {
                        val = valueController.text.trim();
                        if (val.isEmpty && selectedDate != null) {
                          val =
                              '${selectedDate!.year.toString().padLeft(4, '0')}-${selectedDate!.month.toString().padLeft(2, '0')}-${selectedDate!.day.toString().padLeft(2, '0')}';
                        }
                      } else {
                        val = valueController.text.trim();
                      }

                      Navigator.of(ctx).pop(
                        CustomFieldModel(
                          key: keyName,
                          value: val,
                          kind: kind!,
                        ),
                      );
                    },
                    child: Text(
                      existing != null
                          ? loc.customFieldUpdate
                          : loc.commonAdd,
                    ),
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) => KeyNestSheetFrame(
    title: context.loc.customFieldTypeSheetTitle,
    isDialog: isDialog,
    children: [
      for (final item in fieldTypes(context.loc))
        KeyNestChoiceRow(
          leading: KeyNestItemAvatar(size: 40, icon: item.icon),
          title: item.title,
          subtitle: item.subtitle,
          onTap: () => Navigator.pop(context, item.kind),
        ),
    ],
  );
}
