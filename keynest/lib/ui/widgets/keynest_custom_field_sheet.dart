import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/barcodescan_screen.dart';
import 'package:keynest/ui/widgets/keynest_dispose_scope.dart';
import 'package:keynest/utils/dialog_utils.dart';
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

  static const List<CustomFieldTypeItem> fieldTypes = [
    CustomFieldTypeItem(
      kind: CustomFieldKind.text,
      title: 'Text',
      subtitle: 'e.g. account number, IFSC, notes',
      icon: Icons.text_fields_rounded,
    ),
    CustomFieldTypeItem(
      kind: CustomFieldKind.hidden,
      title: 'Hidden',
      subtitle: 'masked like a password',
      icon: Icons.lock_outline_rounded,
    ),
    CustomFieldTypeItem(
      kind: CustomFieldKind.pin,
      title: 'PIN',
      subtitle: 'digits only, masked',
      icon: Icons.pin_rounded,
    ),
    CustomFieldTypeItem(
      kind: CustomFieldKind.date,
      title: 'Date',
      subtitle: 'pick a calendar date',
      icon: Icons.calendar_today_rounded,
    ),
    CustomFieldTypeItem(
      kind: CustomFieldKind.yesNo,
      title: 'Switch / Boolean',
      subtitle: 'an on-off switch',
      icon: Icons.toggle_on_rounded,
    ),
    CustomFieldTypeItem(
      kind: CustomFieldKind.authenticator,
      title: 'Authenticator (2FA)',
      subtitle: 'TOTP secret key or token',
      icon: Icons.timer_outlined,
    ),
  ];

  static Future<CustomFieldKind?> show(BuildContext context) {
    if (KeyNestPlatform.isDesktopOrWeb) {
      return showDialog<CustomFieldKind>(
        context: context,
        barrierDismissible: true,
        builder: (context) => Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(KeyNestTokens.radiusCard),
          ),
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
      return Icons.shield_outlined;
    }
    if (kind == CustomFieldKind.pin) {
      return Icons.pin_rounded;
    }
    if (kind == CustomFieldKind.hidden) {
      return Icons.lock_outline_rounded;
    }
    if (kind == CustomFieldKind.date) {
      return Icons.calendar_today_rounded;
    }
    if (kind == CustomFieldKind.yesNo) {
      return Icons.toggle_on_rounded;
    }

    // 2. Name-based semantic recognition
    final lower = fieldName.trim().toLowerCase();

    // Authenticator / TOTP / 2FA
    if (lower.contains('otp') ||
        lower.contains('totp') ||
        lower.contains('2fa') ||
        lower.contains('mfa') ||
        lower.contains('authenticator')) {
      return Icons.shield_outlined;
    }

    // Email
    if (lower.contains('mail')) {
      return Icons.mail_outline_rounded;
    }

    // Username / account / login
    if (lower.contains('user') ||
        lower.contains('login') ||
        lower.contains('account') ||
        lower.contains('member') ||
        lower.contains('profile')) {
      return Icons.person_outline_rounded;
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
      return Icons.lock_outline_rounded;
    }
    if (lower.contains('key') ||
        lower.contains('token') ||
        lower.contains('cert')) {
      return Icons.key_rounded;
    }

    // URL / website / web
    if (lower.contains('url') ||
        lower.contains('web') ||
        lower.contains('link') ||
        lower.contains('site') ||
        lower.contains('domain') ||
        lower.contains('host')) {
      return Icons.language_rounded;
    }

    // Phone / mobile
    if (lower.contains('phone') ||
        lower.contains('mobile') ||
        lower.contains('tel') ||
        lower.contains('cell') ||
        lower.contains('fax') ||
        lower.contains('contact')) {
      return Icons.phone_outlined;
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
      return Icons.calendar_today_rounded;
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
      return Icons.place_outlined;
    }

    // Tags / labels
    if (lower.contains('tag') ||
        lower.contains('label') ||
        lower.contains('category') ||
        lower.contains('topic')) {
      return Icons.tag_rounded;
    }

    // Card / bank / financial / IBAN
    if (lower.contains('card') ||
        lower.contains('bank') ||
        lower.contains('iban') ||
        lower.contains('swift') ||
        lower.contains('bic') ||
        lower.contains('routing')) {
      return Icons.credit_card_rounded;
    }

    // Notes / comments / memo
    if (lower.contains('note') ||
        lower.contains('comment') ||
        lower.contains('memo') ||
        lower.contains('desc')) {
      return Icons.notes_rounded;
    }

    // Explicit text kind default
    if (kind == CustomFieldKind.text) {
      return Icons.text_fields_rounded;
    }

    // Sensible fallback
    return fallback ?? Icons.text_snippet_outlined;
  }

  /// Prompts user to select a field type (if not provided) and enters field name and value.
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
  static String? fieldNameProblem(
    String name, {
    String? currentName,
    Iterable<String> existingKeys = const [],
    Iterable<String> reservedKeys = const [],
  }) {
    final key = KdbxKey(name);
    if (name.isEmpty) {
      return 'Field name cannot be empty';
    }
    if (currentName != null && KdbxKey(currentName) == key) {
      return null;
    }
    if (reservedKeys.any((k) => KdbxKey(k) == key)) {
      return '"$name" is used by the item itself. Choose another name.';
    }
    if (existingKeys.any((k) => KdbxKey(k) == key)) {
      return 'Field "$name" already exists';
    }
    return null;
  }

  static Future<CustomFieldModel?> promptAddField(
    BuildContext context, {
    CustomFieldKind? initialKind,
    CustomFieldModel? existing,
    Set<String>? existingKeys,
    Set<String> reservedKeys = const {},
  }) async {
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
        hintName = 'e.g. Account Number, Billing Cycle, IBAN';
        break;
      case CustomFieldKind.hidden:
        hintName = 'e.g. Security Answer, Client Secret';
        break;
      case CustomFieldKind.pin:
        hintName = 'e.g. ATM PIN, Door Code';
        break;
      case CustomFieldKind.date:
        hintName = 'e.g. Issue Date, Renewal Date';
        break;
      case CustomFieldKind.yesNo:
        hintName = 'e.g. Contactless Enabled, Auto Pay';
        break;
      case CustomFieldKind.authenticator:
        hintName = 'Authenticator';
        break;
    }

    final typeItem = fieldTypes.firstWhere(
      (t) => t.kind == kind,
      orElse: () => fieldTypes.first,
    );

    final String titleText;
    if (kind == CustomFieldKind.authenticator) {
      titleText = existing != null
          ? 'Edit Authenticator (2FA)'
          : 'Add Authenticator (2FA)';
    } else {
      titleText = existing != null
          ? 'Edit ${typeItem.title} Field'
          : 'Add ${typeItem.title} Field';
    }

    return showDialog<CustomFieldModel>(
      context: context,
      builder: (ctx) {
        return KeyNestDisposeScope(
          disposables: [nameController, valueController],
          child: StatefulBuilder(
            builder: (ctx, setDialogState) {
              final isDark = Theme.of(ctx).brightness == Brightness.dark;

              return AlertDialog(
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(KeyNestTokens.radiusCard),
                ),
                insetPadding: KeyNestDialogDefaults.insetPadding,
                actionsOverflowDirection: VerticalDirection.down,
                actionsPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                title: KeyNestDialogTitle(
                  title: titleText,
                  icon: typeItem.icon,
                  iconColor: isDark
                      ? KeyNestPalette.primaryDark
                      : KeyNestPalette.primary,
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
                            labelText: 'Field Name',
                            hintText: hintName,
                            border: const OutlineInputBorder(),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 12,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],
                      if (kind == CustomFieldKind.yesNo) ...[
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: isDark
                                ? KeyNestPalette.surfaceDark
                                : KeyNestPalette.surfaceLight,
                            borderRadius: BorderRadius.circular(
                              KeyNestTokens.radiusCompact,
                            ),
                            border: Border.all(
                              color: isDark
                                  ? KeyNestPalette.cardBorderDark
                                  : KeyNestPalette.cardBorderLight,
                            ),
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: SwitchListTile(
                              contentPadding: EdgeInsets.zero,
                              title: Text(
                                isYesNoTrue ? 'State: On' : 'State: Off',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              subtitle: Text(
                                isYesNoTrue ? 'Enabled' : 'Disabled',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: isDark
                                      ? KeyNestPalette.textSecondaryDark
                                      : KeyNestPalette.textSecondaryLight,
                                ),
                              ),
                              value: isYesNoTrue,
                              activeThumbColor: isDark
                                  ? KeyNestPalette.primaryDark
                                  : KeyNestPalette.primary,
                              onChanged: (val) {
                                setDialogState(() {
                                  isYesNoTrue = val;
                                });
                              },
                            ),
                          ),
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
                            decoration: const InputDecoration(
                              labelText: 'Date Value',
                              border: OutlineInputBorder(),
                              suffixIcon: Icon(
                                Icons.calendar_today_rounded,
                                size: 20,
                              ),
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 12,
                              ),
                            ),
                            child: Text(
                              valueController.text.isNotEmpty
                                  ? valueController.text
                                  : 'Tap to pick date (YYYY-MM-DD)',
                              style: TextStyle(
                                color: valueController.text.isNotEmpty
                                    ? (isDark ? Colors.white : Colors.black87)
                                    : Theme.of(
                                        context,
                                      ).colorScheme.onSurfaceVariant,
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
                                ? 'Secret Key (TOTP)'
                                : 'Field Value',
                            hintText: kind == CustomFieldKind.pin
                                ? 'Digits only'
                                : (kind == CustomFieldKind.authenticator
                                      ? 'Base32 secret (e.g. JBSWY3DPEHPK3PXP)'
                                      : 'Value'),
                            border: const OutlineInputBorder(),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 12,
                            ),
                            suffixIcon:
                                (kind == CustomFieldKind.hidden ||
                                    kind == CustomFieldKind.pin)
                                ? IconButton(
                                    tooltip: obscureValue
                                        ? 'Show value'
                                        : 'Hide value',
                                    icon: Icon(
                                      obscureValue
                                          ? Icons.visibility_rounded
                                          : Icons.visibility_off_rounded,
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
                                            Icons.qr_code_scanner_rounded,
                                            size: 20,
                                          ),
                                          tooltip: 'Scan QR Code',
                                          onPressed: () async {
                                            final barcodeResult =
                                                await BarcodeScanHelper.scanBarcode(
                                                  ctx,
                                                  titleText:
                                                      'Scan TOTP QR Code',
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
                                                      return 'Not a valid TOTP QR code. Align a TOTP QR code within the frame.';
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
                    child: const Text('Cancel'),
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
                    child: Text(existing != null ? 'Update' : 'Add'),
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
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final bg = isDark
        ? KeyNestPalette.surfaceDark
        : KeyNestPalette.surfaceLight;

    return Container(
      decoration: BoxDecoration(
        color: bg,
        borderRadius: isDialog
            ? BorderRadius.circular(KeyNestTokens.radiusCard)
            : const BorderRadius.vertical(
                top: Radius.circular(KeyNestShapes.radiusSheet),
              ),
      ),
      padding: EdgeInsets.symmetric(vertical: isDialog ? 12 : 20),
      child: Material(
        type: MaterialType.transparency,
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (!isDialog) ...[
                  // Handle bar
                  Center(
                    child: Container(
                      width: 44,
                      height: 4,
                      decoration: BoxDecoration(
                        color: isDark
                            ? KeyNestPalette.cardBorderDark
                            : KeyNestPalette.dividerLight,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                ],
                if (isDialog) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 4,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Select Field Type',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              fontSize: 17,
                              color: isDark
                                  ? KeyNestPalette.textPrimaryDark
                                  : KeyNestPalette.textPrimaryLight,
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: 'Close',
                          icon: const Icon(Icons.close_rounded, size: 20),
                          splashRadius: 18,
                          onPressed: () => Navigator.pop(context),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
                // Field Types
                ...fieldTypes.map(
                  (item) => ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 4,
                    ),
                    onTap: () => Navigator.pop(context, item.kind),
                    leading: Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: isDark
                            ? KeyNestPalette.primaryContainerDark
                            : KeyNestPalette.primaryContainerLight,
                        borderRadius: BorderRadius.circular(
                          KeyNestTokens.radiusCompact,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Icon(
                        item.icon,
                        size: 22,
                        color: isDark
                            ? KeyNestPalette.primaryDark
                            : KeyNestPalette.primary,
                      ),
                    ),
                    title: Text(
                      item.title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: isDark
                            ? KeyNestPalette.textPrimaryDark
                            : KeyNestPalette.textPrimaryLight,
                      ),
                    ),
                    subtitle: Text(
                      item.subtitle,
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontSize: 13,
                        color: isDark
                            ? KeyNestPalette.textSecondaryDark
                            : KeyNestPalette.textSecondaryLight,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
