import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/widgets/keynest_custom_field_sheet.dart';
import 'package:keynest/ui/widgets/keynest_custom_fields_editor.dart';
import 'package:keynest/ui/widgets/keynest_destination_picker.dart';
import 'package:keynest/ui/widgets/keynest_payment_card.dart';
import 'package:keynest/utils/dialog_utils.dart';
import 'package:keynest/utils/item_type_helper.dart';
import 'package:keynest/utils/kdbx_history.dart';
import 'package:keynest/utils/loc.dart';
import 'package:keynest/utils/platform.dart';
import 'package:keynest/utils/stored_names.dart';
import 'package:provider/provider.dart';

class AddPaymentCardScreen extends StatefulWidget {
  const AddPaymentCardScreen({
    super.key,
    this.existingEntry,
    this.initialFile,
    this.initialGroup,
    this.onSaved,
  });

  final KdbxEntry? existingEntry;
  final KdbxFile? initialFile;
  final KdbxGroup? initialGroup;
  final ValueChanged<KdbxEntry>? onSaved;

  /// Completes with the saved card. That is a new entry when the card was moved
  /// to another vault.
  static Route<KdbxEntry> route({
    KdbxEntry? existingEntry,
    KdbxFile? initialFile,
    KdbxGroup? initialGroup,
    ValueChanged<KdbxEntry>? onSaved,
  }) => KeyNestPushPageRoute<KdbxEntry>(
    settings: const RouteSettings(name: '/addCard'),
    builder: (context) => AddPaymentCardScreen(
      key: existingEntry != null ? ValueKey(existingEntry.uuid) : null,
      existingEntry: existingEntry,
      initialFile: initialFile,
      initialGroup: initialGroup,
      onSaved: onSaved,
    ),
  );

  static bool isCardSystemKey(String key) => systemKeys.contains(key);

  /// Fields with a meaning of their own on a card.
  static const systemKeys = {
    'Title',
    'Cardholder',
    'Password',
    'CardNumber',
    'Expiry',
    'CVV',
    'PIN',
    'Network',
    'CardType',
    'CardColorHex',
    'CardSecondaryColorHex',
    'CardFinish',
    'CardOrientation',
    'CardGradient',
    'CardNamePos',
    'ItemCategory',
    'KeyNest_Category',
    'RecordType',
    'IsDeleted',
    'ItemType',
    'KeyNest_ItemType',
    'KeyNest.ItemType',
    'Tags',
    'is_favorite',
    'IsFavorite',
    'UserName',
    'URL',
    'Notes',
  };

  @override
  State<AddPaymentCardScreen> createState() => _AddPaymentCardScreenState();
}

class _AddPaymentCardScreenState extends State<AddPaymentCardScreen>
    implements KeyNestDetailPaneGuard {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _numberController = TextEditingController();
  final TextEditingController _expiryController = TextEditingController();
  final TextEditingController _cvvController = TextEditingController();
  final TextEditingController _pinController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  String _initialHolder = '';
  bool _notesWasProtected = false;
  final Set<String> _protectedCustomKeys = <String>{};
  bool _isDirty = false;
  bool _didCompleteSave = false;

  bool _isCvvMasked = true;
  bool _isPinMasked = true;
  bool _isNumberMasked = false;

  String _selectedNetwork = 'Auto';

  /// Credit, Debit, whatever an import brought along, or empty.
  String _cardType = '';
  static const _cardTypes = ['Credit', 'Debit'];
  Color _selectedColor = const Color(0xFF1E293B);
  Color _secondaryColor = const Color(0xFF0F172A);
  GradientDirection _gradientDirection = GradientDirection.diagonal;
  CardFinish _finish = CardFinish.matte;
  CardOrientation _orientation = CardOrientation.landscape;
  NamePosition _namePosition = NamePosition.left;

  bool _isSaving = false;
  KdbxEntry? _createdEntry;

  final List<CustomFieldModel> _customFields = [];

  static const List<Color> colorPresets = [
    Color(0xFF1E293B), // Charcoal
    Color(0xFF6E56CF), // Purple
    Color(0xFFEF4444), // Coral Red
    Color(0xFF0EA5E9), // Ocean Blue
    Color(0xFF10B981), // Emerald
    Color(0xFFF59E0B), // Amber
    Color(0xFF0284C7), // Deep Blue
    Color(0xFF111827), // Jet Black
  ];

  static const List<String> cardNetworks = [
    'Auto',
    'Visa',
    'Mastercard',
    'American Express',
    'Discover',
    'RuPay',
    'JCB',
    'Diners Club',
  ];

  @override
  void initState() {
    super.initState();
    _selectedFile = widget.existingEntry?.file ?? widget.initialFile;
    _selectedGroup = widget.existingEntry?.parent ?? widget.initialGroup;

    if (widget.existingEntry != null) {
      final e = widget.existingEntry!;
      _titleController.text = e.getString(KdbxKeyCommon.TITLE)?.getText() ?? '';
      _nameController.text =
          e.getString(KdbxKey('Cardholder'))?.getText() ?? '';
      _initialHolder = _nameController.text.trim();
      final pwNum = e.getString(KdbxKeyCommon.PASSWORD)?.getText() ?? '';
      _numberController.text = pwNum.isNotEmpty
          ? pwNum
          : (e.getString(KdbxKey('CardNumber'))?.getText() ?? '');
      _expiryController.text = e.getString(KdbxKey('Expiry'))?.getText() ?? '';
      _cvvController.text = e.getString(KdbxKey('CVV'))?.getText() ?? '';
      _pinController.text = e.getString(KdbxKey('PIN'))?.getText() ?? '';
      final notesVal = e.getString(KdbxKey('Notes'));
      _notesWasProtected = notesVal is ProtectedValue;
      _notesController.text = notesVal?.getText() ?? '';
      _selectedNetwork = e.getString(KdbxKey('Network'))?.getText() ?? 'Auto';
      final type = e.getString(KdbxKey('CardType'))?.getText()?.trim() ?? '';
      _cardType = _cardTypes.firstWhere(
        (t) => t.toLowerCase() == type.toLowerCase(),
        orElse: () => type,
      );

      final colorHex = e.getString(KdbxKey('CardColorHex'))?.getText();
      if (colorHex != null && colorHex.isNotEmpty) {
        _selectedColor = KeyNestPaymentCardView.parseCardColor(
          colorHex,
          _selectedColor,
        );
      }

      final secColorHex = e
          .getString(KdbxKey('CardSecondaryColorHex'))
          ?.getText();
      final defaultSec =
          Color.lerp(_selectedColor, Colors.black, 0.3) ?? _selectedColor;
      if (secColorHex != null && secColorHex.isNotEmpty) {
        _secondaryColor = KeyNestPaymentCardView.parseCardColor(
          secColorHex,
          defaultSec,
        );
      } else {
        _secondaryColor = defaultSec;
      }

      final finishStr = e.getString(KdbxKey('CardFinish'))?.getText();
      if (finishStr != null && finishStr.isNotEmpty) {
        _finish = CardFinish.values.firstWhere(
          (f) => f.name == finishStr,
          orElse: () => CardFinish.matte,
        );
      }

      final gradStr = e.getString(KdbxKey('CardGradient'))?.getText();
      if (gradStr != null && gradStr.isNotEmpty) {
        _gradientDirection = GradientDirection.values.firstWhere(
          (g) => g.name == gradStr,
          orElse: () => GradientDirection.diagonal,
        );
      }

      final orientStr = e.getString(KdbxKey('CardOrientation'))?.getText();
      if (orientStr != null && orientStr.isNotEmpty) {
        _orientation = CardOrientation.values.firstWhere(
          (o) => o.name == orientStr,
          orElse: () => CardOrientation.landscape,
        );
      }

      final namePosStr = e.getString(KdbxKey('CardNamePos'))?.getText();
      if (namePosStr != null && namePosStr.isNotEmpty) {
        _namePosition = NamePosition.values.firstWhere(
          (p) => p.name == namePosStr,
          orElse: () => NamePosition.left,
        );
      }

      for (final s in e.stringEntries) {
        final k = s.key.key;
        if (!AddPaymentCardScreen.isCardSystemKey(k) && s.value != null) {
          final val = s.value!.getText() ?? '';
          final wasProtected = s.value is ProtectedValue;
          if (wasProtected) {
            _protectedCustomKeys.add(k);
          }
          final kind = KeyNestCustomFieldSheet.resolveFieldKind(
            e,
            k,
            value: val,
            isProtected: wasProtected,
          );
          _customFields.add(CustomFieldModel(key: k, value: val, kind: kind));
        }
      }
    }

    for (final ctrl in [
      _titleController,
      _nameController,
      _numberController,
      _expiryController,
      _cvvController,
      _pinController,
      _notesController,
    ]) {
      ctrl.addListener(_markDirty);
    }
  }

  void _markDirty() {
    if (!_isDirty && mounted) {
      setState(() => _isDirty = true);
    }
  }

  /// Applies a change made by anything other than a text field.
  void _change(VoidCallback mutation) => setState(() {
    mutation();
    _isDirty = true;
  });

  @override
  bool get hasUnsavedChanges => _isDirty && !_didCompleteSave;

  @override
  Future<bool> confirmDiscardChanges() => _confirmDiscardIfNeeded();

  Future<bool> _confirmDiscardIfNeeded() async {
    if (!_isDirty || _didCompleteSave) {
      return true;
    }
    final loc = context.loc;
    final confirm = await DialogUtils.showConfirmDialog(
      context: context,
      params: ConfirmDialogParams(
        title: loc.itemDetailDiscardTitle,
        content: loc.addPaymentCardDiscardConfirm,
        positiveButtonText: loc.itemDetailDiscardAction,
        negativeButtonText: loc.itemDetailKeepEditing,
        destructive: true,
      ),
    );
    return confirm == true;
  }

  Future<void> _handleBackRequest() async {
    final shouldDiscard = await _confirmDiscardIfNeeded();
    if (shouldDiscard && mounted) {
      Navigator.of(context).pop();
    }
  }

  KdbxFile? _selectedFile;
  KdbxGroup? _selectedGroup;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_selectedFile == null) {
      final kdbxBloc = context.read<KdbxBloc>();
      _selectedFile =
          widget.initialFile ?? kdbxBloc.openedFilesKdbx.firstOrNull;
      _selectedGroup = widget.initialGroup ?? _selectedFile?.body.rootGroup;
    }
  }

  @override
  void dispose() {
    if (_createdEntry != null) {
      try {
        _createdEntry!.file.deleteEntry(_createdEntry!);
      } catch (_) {}
      _createdEntry = null;
    }
    for (final ctrl in [
      _titleController,
      _nameController,
      _numberController,
      _expiryController,
      _cvvController,
      _pinController,
      _notesController,
    ]) {
      ctrl.removeListener(_markDirty);
      ctrl.dispose();
    }
    super.dispose();
  }

  Future<void> _onSaveCard() async {
    if (_isSaving) {
      return;
    }
    final loc = context.loc;
    final kdbxBloc = context.read<KdbxBloc>();

    if (_selectedFile == null) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(loc.addPaymentCardNoVault),
          ),
        );
      return;
    }

    final holder = _nameController.text.trim();
    if (holder.isEmpty) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(loc.addPaymentCardHolderRequired),
            duration: const Duration(milliseconds: 2500),
          ),
        );
      return;
    }

    final rawNumber = _numberController.text.trim();
    final cleanNumber = rawNumber.replaceAll(RegExp(r'[\s\-]'), '');
    if (cleanNumber.isEmpty) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(loc.addPaymentCardNumberRequired),
            duration: const Duration(milliseconds: 2500),
          ),
        );
      return;
    }
    if (!RegExp(r'^\d{13,19}$').hasMatch(cleanNumber)) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(loc.addPaymentCardNumberInvalid),
            duration: const Duration(milliseconds: 2500),
          ),
        );
      return;
    }

    final rawExpiry = _expiryController.text.trim();
    if (rawExpiry.isEmpty) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(loc.addPaymentCardExpiryRequired),
            duration: const Duration(milliseconds: 2500),
          ),
        );
      return;
    }
    final (expMonth, expYear) = _parseExpiryDate(rawExpiry);
    final hasValidFormat = RegExp(
      r'^(0[1-9]|1[0-2])[\/\-]?([0-9]{2}|[0-9]{4})$',
    ).hasMatch(rawExpiry.replaceAll(' ', ''));
    if (!hasValidFormat || expMonth < 1 || expMonth > 12) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(loc.addPaymentCardExpiryInvalid),
            duration: const Duration(milliseconds: 2500),
          ),
        );
      return;
    }
    final now = DateTime.now();
    final isExpired =
        expYear < now.year || (expYear == now.year && expMonth < now.month);
    if (isExpired && widget.existingEntry == null) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(loc.addPaymentCardExpired),
            duration: const Duration(milliseconds: 2500),
          ),
        );
      return;
    }

    final rawCvv = _cvvController.text.trim();
    if (rawCvv.isEmpty) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(loc.addPaymentCardCvcRequired),
            duration: const Duration(milliseconds: 2500),
          ),
        );
      return;
    }
    if (!RegExp(r'^\d{3,4}$').hasMatch(rawCvv)) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(loc.addPaymentCardCvcInvalid),
            duration: const Duration(milliseconds: 2500),
          ),
        );
      return;
    }

    setState(() => _isSaving = true);
    KdbxEntry? historyClone;

    try {
      final isEditingExisting = widget.existingEntry != null;
      final entry =
          widget.existingEntry ??
          (_createdEntry ??= kdbxBloc.createEntry(
            file: _selectedFile,
            group: _selectedGroup,
          ));

      if (isEditingExisting) {
        historyClone = keepCurrentRevision(entry);
      }

      final target = _selectedGroup;
      // A KDBX move only works within one file. Changing the vault copies the
      // finished card over once all fields are set.
      final changesVault = target != null && target.file != entry.file;
      if (target != null && !changesVault && entry.parent != target) {
        entry.file.move(entry, target);
      }

      final typedTitle = _titleController.text.trim();
      final wasDefaultHolderTitle =
          _initialHolder.isNotEmpty &&
          typedTitle == '$_initialHolder Card' &&
          holder != _initialHolder;
      final title = (typedTitle.isEmpty || wasDefaultHolderTitle)
          ? '$holder Card'
          : typedTitle;

      entry.setString(KdbxKeyCommon.TITLE, PlainValue(title));
      KeyNestItemTypeHelper.setItemType(entry, KeyNestItemType.card);
      if (entry.getString(KdbxKey('ItemCategory')) == null) {
        entry.setString(KdbxKey('ItemCategory'), PlainValue('Card'));
      }
      entry.setString(
        KdbxKey('Cardholder'),
        PlainValue(holder),
      );

      // Card number stored encrypted in KDBX (digits only)
      entry.setString(
        KdbxKeyCommon.PASSWORD,
        ProtectedValue.fromString(cleanNumber),
      );
      entry.setString(
        KdbxKey('CardNumber'),
        ProtectedValue.fromString(cleanNumber),
      );
      entry.setString(
        KdbxKey('Expiry'),
        PlainValue(rawExpiry),
      );
      entry.setString(
        KdbxKey('CVV'),
        ProtectedValue.fromString(rawCvv),
      );
      if (_pinController.text.isNotEmpty) {
        entry.setString(
          KdbxKey('PIN'),
          ProtectedValue.fromString(_pinController.text.trim()),
        );
      } else if (widget.existingEntry != null) {
        entry.removeString(KdbxKey('PIN'));
      }
      final trimmedNotes = _notesController.text.trim();
      if (trimmedNotes.isNotEmpty) {
        entry.setString(
          KdbxKey('Notes'),
          _notesWasProtected
              ? ProtectedValue.fromString(_notesController.text)
              : PlainValue(_notesController.text),
        );
      } else if (widget.existingEntry != null) {
        entry.removeString(KdbxKey('Notes'));
      }
      entry.setString(
        KdbxKey('Network'),
        PlainValue(_selectedNetwork),
      );
      if (_cardType.isEmpty) {
        entry.removeString(KdbxKey('CardType'));
      } else {
        entry.setString(KdbxKey('CardType'), PlainValue(_cardType));
      }

      // Save visual properties
      entry.setString(
        KdbxKey('CardColorHex'),
        PlainValue(_selectedColor.toARGB32().toRadixString(16)),
      );
      entry.setString(
        KdbxKey('CardSecondaryColorHex'),
        PlainValue(_secondaryColor.toARGB32().toRadixString(16)),
      );
      entry.setString(
        KdbxKey('CardFinish'),
        PlainValue(_finish.name),
      );
      entry.setString(
        KdbxKey('CardGradient'),
        PlainValue(_gradientDirection.name),
      );
      entry.setString(
        KdbxKey('CardOrientation'),
        PlainValue(_orientation.name),
      );
      entry.setString(
        KdbxKey('CardNamePos'),
        PlainValue(_namePosition.name),
      );

      // Remove deleted custom fields from existing entry
      if (widget.existingEntry != null) {
        final currentCustomKeys = _customFields.map((f) => f.key).toSet();
        for (final s in widget.existingEntry!.stringEntries.toList()) {
          final k = s.key.key;
          if (!AddPaymentCardScreen.isCardSystemKey(k) &&
              !currentCustomKeys.contains(k)) {
            entry.removeString(s.key);
            entry.customData['FieldType_$k'] = '';
          }
        }
      }

      for (final custom in _customFields) {
        final isSensitive =
            _protectedCustomKeys.contains(custom.key) ||
            custom.kind == CustomFieldKind.hidden ||
            custom.kind == CustomFieldKind.pin ||
            custom.kind == CustomFieldKind.authenticator ||
            KeyNestItemTypeHelper.isSensitiveFieldKey(
              custom.key,
              kind: custom.kind,
            );
        entry.setString(
          KdbxKey(custom.key),
          isSensitive
              ? ProtectedValue.fromString(custom.value)
              : PlainValue(custom.value),
        );
        entry.customData['FieldType_${custom.key}'] = custom.kind.name;
      }

      KeyNestItemTypeHelper.upgradeEntrySensitiveFields(entry);
      entry.times.lastModificationTime.set(DateTime.now().toUtc());

      final KdbxEntry savedEntry;
      if (changesVault) {
        savedEntry = await KeyNestItemTypeHelper.moveEntryToGroup(
          sourceEntry: entry,
          targetGroup: target,
          kdbxBloc: kdbxBloc,
        );
      } else {
        await kdbxBloc.saveFile(entry.file);
        savedEntry = entry;
      }
      _createdEntry = null;
      _didCompleteSave = true;
      _isDirty = false;

      if (mounted) {
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(
              content: Text(loc.addPaymentCardSaved),
              duration: const Duration(milliseconds: 1800),
            ),
          );
        if (widget.existingEntry == null && widget.onSaved != null) {
          widget.onSaved!(savedEntry);
        } else {
          Navigator.of(context).pop(savedEntry);
        }
      }
    } catch (e) {
      if (historyClone != null && widget.existingEntry != null) {
        widget.existingEntry!.history.remove(historyClone);
      }
      if (mounted) {
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(
              content: Text(loc.addPaymentCardSaveFailed(e)),
              duration: const Duration(seconds: 4),
            ),
          );
      }
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  Future<void> _showExpiryPicker(BuildContext context) async {
    final loc = context.loc;
    final parsed = _parseExpiryDate(_expiryController.text);
    int tempMonth = parsed.$1;
    int tempYear = parsed.$2;

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final currentYear = DateTime.now().year;

    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (dialogCtx, setDialogState) {
            return AlertDialog(
              insetPadding: KeyNestDialogDefaults.insetPadding,
              title: KeyNestDialogTitle(
                title: loc.addPaymentCardExpiry,
                icon: KeyNestSymbols.event,
              ),
              content: SizedBox(
                width: 320,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            tooltip: loc.addPaymentCardPreviousYear,
                            icon: const Icon(KeyNestSymbols.chevronLeft),
                            onPressed: tempYear > currentYear - 5
                                ? () => setDialogState(() => tempYear--)
                                : null,
                          ),
                          Text(
                            '$tempYear',
                            style: theme.textTheme.titleLarge?.copyWith(
                              color: KeyNestTokens.textPrimaryFor(isDark),
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                            ),
                          ),
                          IconButton(
                            tooltip: loc.addPaymentCardNextYear,
                            icon: const Icon(KeyNestSymbols.chevronRight),
                            onPressed: tempYear < currentYear + 30
                                ? () => setDialogState(() => tempYear++)
                                : null,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      for (var row = 0; row < 3; row++)
                        Row(
                          children: [
                            for (var column = 1; column <= 4; column++)
                              Expanded(
                                child: _MonthCell(
                                  month: row * 4 + column,
                                  isSelected: tempMonth == row * 4 + column,
                                  onTap: () => setDialogState(
                                    () => tempMonth = row * 4 + column,
                                  ),
                                ),
                              ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop(false),
                  child: Text(loc.cancel),
                ),
                FilledButton(
                  onPressed: () => Navigator.of(ctx).pop(true),
                  child: Text(loc.selectItem),
                ),
              ],
            );
          },
        );
      },
    );

    if (result == true && mounted) {
      final formatted = _formatExpiryDate(tempMonth, tempYear);
      setState(() {
        _expiryController.text = formatted;
      });
    }
  }

  static (int, int) _parseExpiryDate(String raw) {
    final now = DateTime.now();
    final clean = raw.trim();
    if (clean.isEmpty) {
      return (now.month, now.year);
    }

    if (clean.contains('-') && clean.length >= 7) {
      final parts = clean.split('-');
      if (parts.length >= 2) {
        final y = int.tryParse(parts[0]);
        final m = int.tryParse(parts[1]);
        if (y != null && m != null && m >= 1 && m <= 12) {
          return (m, y < 100 ? 2000 + y : y);
        }
      }
    }

    final separator = clean.contains('/')
        ? '/'
        : (clean.contains('.') ? '.' : (clean.contains('-') ? '-' : null));
    if (separator != null) {
      final parts = clean.split(separator);
      if (parts.length >= 2) {
        final m = int.tryParse(parts[0].trim());
        var y = int.tryParse(parts[1].trim());
        if (m != null && y != null && m >= 1 && m <= 12) {
          if (y < 100) {
            y = 2000 + y;
          }
          return (m, y);
        }
      }
    }

    final digits = clean.replaceAll(RegExp(r'\D'), '');
    if (digits.length == 4) {
      final m = int.tryParse(digits.substring(0, 2));
      final y = int.tryParse(digits.substring(2, 4));
      if (m != null && y != null && m >= 1 && m <= 12) {
        return (m, 2000 + y);
      }
    }

    return (now.month, now.year);
  }

  static String _formatExpiryDate(int month, int year) {
    final mStr = month.toString().padLeft(2, '0');
    final yStr = (year % 100).toString().padLeft(2, '0');
    return '$mStr/$yStr';
  }

  /// Style of a number being typed: aligned digits, or plain dots.
  static TextStyle? _digits(ThemeData theme, {bool isMasked = false}) =>
      isMasked
      ? theme.textTheme.bodyLarge?.copyWith(letterSpacing: 2.5)
      : theme.textTheme.bodyLarge?.copyWith(
          fontFamily: KeyNestTheme.monoFontFamily,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.4,
        );

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return PopScope(
      canPop: !_isDirty || _didCompleteSave,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) {
          return;
        }
        await _handleBackRequest();
      },
      child: Scaffold(
        backgroundColor: isDark
            ? KeyNestPalette.bgDark
            : KeyNestPalette.bgLight,
        appBar: AppBar(
          title: Text(
            widget.existingEntry != null
                ? loc.addPaymentCardEditTitle
                : loc.addPaymentCardTitle,
          ),
          leading: IconButton(
            tooltip: KeyNestPlatform.isDesktopOrWeb
                ? loc.close
                : loc.commonBack,
            icon: Icon(
              KeyNestPlatform.isDesktopOrWeb
                  ? KeyNestSymbols.close
                  : KeyNestSymbols.arrowBack,
            ),
            onPressed: _handleBackRequest,
          ),
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            KeyNestPlatform.isDesktopOrWeb ? 28 : 16,
            12,
            KeyNestPlatform.isDesktopOrWeb ? 28 : 16,
            32,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: KeyNestTokens.contentMaxWidth,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Live Interactive Card Preview
                  KeyNestPaymentCardView(
                    cardholderName: _nameController.text,
                    cardNumber: _numberController.text,
                    expiry: _expiryController.text,
                    cardNetwork: _selectedNetwork,
                    cardColor: _selectedColor,
                    secondaryColor: _secondaryColor,
                    finish: _finish,
                    gradientDirection: _gradientDirection,
                    orientation: _orientation,
                    namePosition: _namePosition,
                    isMasked: _isNumberMasked,
                    onToggleMask: () =>
                        setState(() => _isNumberMasked = !_isNumberMasked),
                  ),
                  const SizedBox(height: 24),

                  LayoutBuilder(
                    builder: (context, constraints) {
                      final expiry = _InputFieldContainer(
                        label: loc.addPaymentCardExpiry,
                        icon: KeyNestSymbols.event,
                        trailing: KeyNestRowAction(
                          icon: KeyNestSymbols.editCalendar,
                          tooltip: loc.addPaymentCardSelectExpiry,
                          onPressed: () => _showExpiryPicker(context),
                        ),
                        child: InkWell(
                          onTap: () => _showExpiryPicker(context),
                          child: IgnorePointer(
                            child: TextField(
                              controller: _expiryController,
                              keyboardType: TextInputType.number,
                              maxLines: 1,
                              style: _digits(theme),
                              decoration: keyNestInlineInput(
                                loc.paymentCardExpiryPlaceholder,
                              ),
                            ),
                          ),
                        ),
                      );
                      final securityCode = _InputFieldContainer(
                        label: loc.addPaymentCardCvc,
                        icon: KeyNestSymbols.pin,
                        trailing: _MaskAction(
                          isMasked: _isCvvMasked,
                          onPressed: () =>
                              setState(() => _isCvvMasked = !_isCvvMasked),
                        ),
                        child: TextField(
                          controller: _cvvController,
                          obscureText: _isCvvMasked,
                          enableSuggestions: false,
                          autocorrect: false,
                          keyboardType: TextInputType.number,
                          maxLines: 1,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(4),
                          ],
                          style: _digits(theme, isMasked: _isCvvMasked),
                          onChanged: (_) => setState(() {}),
                          decoration: keyNestInlineInput(
                            loc.addPaymentCardCvcHint,
                          ),
                        ),
                      );
                      final isWide =
                          constraints.maxWidth >=
                          MediaQuery.textScalerOf(context).scale(460);
                      return KeyNestFieldGroup(
                        children: [
                          _InputFieldContainer(
                            label: loc.addPaymentCardTitleLabel,
                            icon: KeyNestSymbols.title,
                            child: TextField(
                              controller: _titleController,
                              maxLines: 1,
                              style: theme.textTheme.bodyLarge,
                              decoration: keyNestInlineInput(
                                loc.addPaymentCardTitleHint,
                              ),
                            ),
                          ),
                          _InputFieldContainer(
                            label: loc.addPaymentCardHolder,
                            icon: KeyNestSymbols.person,
                            child: TextField(
                              controller: _nameController,
                              textCapitalization: TextCapitalization.characters,
                              minLines: 1,
                              maxLines: 2,
                              style: theme.textTheme.bodyLarge,
                              onChanged: (_) => setState(() {}),
                              decoration: keyNestInlineInput(
                                loc.addPaymentCardHolderHint,
                              ),
                            ),
                          ),
                          _InputFieldContainer(
                            label: loc.paymentCardNumber,
                            icon: KeyNestSymbols.creditCard,
                            trailing: _MaskAction(
                              isMasked: _isNumberMasked,
                              onPressed: () => setState(
                                () => _isNumberMasked = !_isNumberMasked,
                              ),
                            ),
                            child: TextField(
                              controller: _numberController,
                              obscureText: _isNumberMasked,
                              enableSuggestions: false,
                              autocorrect: false,
                              keyboardType: TextInputType.number,
                              maxLines: 1,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(19),
                              ],
                              style: _digits(theme, isMasked: _isNumberMasked),
                              onChanged: (_) => setState(() {}),
                              decoration: keyNestInlineInput(
                                loc.addPaymentCardNumberHint,
                              ),
                            ),
                          ),
                          if (isWide)
                            Row(
                              children: [
                                Expanded(child: expiry),
                                Expanded(child: securityCode),
                              ],
                            )
                          else ...[
                            expiry,
                            securityCode,
                          ],
                          _InputFieldContainer(
                            label: loc.addPaymentCardPin,
                            icon: KeyNestSymbols.pin,
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                KeyNestRowAction(
                                  icon: KeyNestSymbols.shuffle,
                                  tooltip: loc.addPaymentCardGeneratePin,
                                  onPressed: () {
                                    final random = Random.secure();
                                    final pin = List.generate(
                                      4,
                                      (_) => random.nextInt(10),
                                    ).join();
                                    setState(() {
                                      _pinController.text = pin;
                                      _isPinMasked = false;
                                    });
                                  },
                                ),
                                _MaskAction(
                                  isMasked: _isPinMasked,
                                  onPressed: () => setState(
                                    () => _isPinMasked = !_isPinMasked,
                                  ),
                                ),
                              ],
                            ),
                            child: TextField(
                              controller: _pinController,
                              obscureText: _isPinMasked,
                              enableSuggestions: false,
                              autocorrect: false,
                              keyboardType: TextInputType.number,
                              maxLines: 1,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(6),
                              ],
                              style: _digits(theme, isMasked: _isPinMasked),
                              decoration: keyNestInlineInput(
                                loc.addPaymentCardPinHint,
                              ),
                            ),
                          ),
                          _InputFieldContainer(
                            label: loc.addPaymentCardNotes,
                            icon: KeyNestSymbols.notes,
                            child: TextField(
                              controller: _notesController,
                              minLines: 1,
                              maxLines: 4,
                              style: theme.textTheme.bodyLarge,
                              decoration: keyNestInlineInput(
                                loc.addPaymentCardNotesHint,
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),

                  if (_selectedFile != null)
                    KeyNestDestinationTile(
                      file: _selectedFile!,
                      group: _selectedGroup,
                      onChangeDestination: () async {
                        final dest = await KeyNestDestinationPickerSheet.show(
                          context,
                          initialFile: _selectedFile!,
                          initialGroup: _selectedGroup,
                        );
                        if (dest != null && mounted) {
                          _change(() {
                            _selectedFile = dest.file;
                            _selectedGroup = dest.group;
                          });
                        }
                      },
                    ),

                  KeyNestFieldGroup(
                    children: [
                      KeyNestFieldRow(
                        label: loc.paymentCardNetwork,
                        icon: KeyNestSymbols.contactless,
                        isTall: true,
                        value: MediaQuery.withClampedTextScaling(
                          maxScaleFactor: 1.6,
                          child: Wrap(
                            spacing: 8,
                            children: [
                              for (final net in cardNetworks)
                                KeyNestFilterChip(
                                  label: storedNameLabel(loc, net),
                                  selected: _selectedNetwork == net,
                                  onClick: () =>
                                      _change(() => _selectedNetwork = net),
                                ),
                            ],
                          ),
                        ),
                      ),
                      KeyNestFieldRow(
                        label: loc.paymentCardType,
                        icon: KeyNestSymbols.creditCard,
                        isTall: true,
                        value: Wrap(
                          spacing: 8,
                          children: [
                            for (final type in {
                              ..._cardTypes,
                              if (_cardType.isNotEmpty) _cardType,
                            })
                              KeyNestFilterChip(
                                label: storedNameLabel(loc, type),
                                selected: _cardType == type,
                                onClick: () => _change(
                                  () =>
                                      _cardType = _cardType == type ? '' : type,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  KeyNestCustomFieldsEditor(
                    fields: _customFields,
                    reservedKeys: AddPaymentCardScreen.systemKeys,
                    onChange: _change,
                  ),

                  KeyNestFieldGroup(
                    title: loc.addPaymentCardAppearance,
                    children: [
                      _OptionRow(
                        label: loc.addPaymentCardColor,
                        child: _Swatches(
                          selected: _selectedColor,
                          onSelected: (color) => _change(() {
                            _selectedColor = color;
                            _secondaryColor =
                                Color.lerp(color, Colors.black, 0.3) ?? color;
                          }),
                        ),
                      ),
                      _OptionRow(
                        label: loc.addPaymentCardSecondaryColor,
                        child: _Swatches(
                          selected: _secondaryColor,
                          onSelected: (color) =>
                              _change(() => _secondaryColor = color),
                        ),
                      ),
                      _OptionRow(
                        label: loc.addPaymentCardGradient,
                        child: _SegmentedPills<GradientDirection>(
                          values: GradientDirection.values,
                          selectedValue: _gradientDirection,
                          labelBuilder: (direction) => switch (direction) {
                            GradientDirection.diagonal =>
                              loc.addPaymentCardGradientDiagonal,
                            GradientDirection.horizontal =>
                              loc.addPaymentCardGradientHorizontal,
                            GradientDirection.vertical =>
                              loc.addPaymentCardGradientVertical,
                          },
                          onSelected: (val) =>
                              _change(() => _gradientDirection = val),
                        ),
                      ),
                      _OptionRow(
                        label: loc.addPaymentCardFinish,
                        child: _SegmentedPills<CardFinish>(
                          values: CardFinish.values,
                          selectedValue: _finish,
                          labelBuilder: (finish) => switch (finish) {
                            CardFinish.matte => loc.addPaymentCardFinishMatte,
                            CardFinish.metal => loc.addPaymentCardFinishMetal,
                            CardFinish.plastic =>
                              loc.addPaymentCardFinishPlastic,
                          },
                          onSelected: (val) => _change(() => _finish = val),
                        ),
                      ),
                      _OptionRow(
                        label: loc.addPaymentCardOrientation,
                        child: _SegmentedPills<CardOrientation>(
                          values: CardOrientation.values,
                          selectedValue: _orientation,
                          labelBuilder: (orientation) =>
                              orientation == CardOrientation.landscape
                              ? loc.addPaymentCardLandscape
                              : loc.addPaymentCardPortrait,
                          onSelected: (val) =>
                              _change(() => _orientation = val),
                        ),
                      ),
                      _OptionRow(
                        label: loc.addPaymentCardNamePosition,
                        child: _SegmentedPills<NamePosition>(
                          values: NamePosition.values,
                          selectedValue: _namePosition,
                          labelBuilder: (position) => switch (position) {
                            NamePosition.left => loc.addPaymentCardNameLeft,
                            NamePosition.center => loc.addPaymentCardNameCenter,
                            NamePosition.right => loc.addPaymentCardNameRight,
                          },
                          onSelected: (val) =>
                              _change(() => _namePosition = val),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),

                  // Save Card Button
                  ElevatedButton(
                    onPressed: _isSaving ? null : _onSaveCard,
                    child: _isSaving
                        ? const KeyNestLoader(size: 20)
                        : Text(loc.addPaymentCardSave),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MaskAction extends StatelessWidget {
  const _MaskAction({required this.isMasked, required this.onPressed});

  final bool isMasked;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    return KeyNestRowAction(
      icon: isMasked ? KeyNestSymbols.visibility : KeyNestSymbols.visibilityOff,
      tooltip: isMasked ? loc.itemDetailShowValue : loc.itemDetailHideValue,
      onPressed: onPressed,
    );
  }
}

class _MonthCell extends StatelessWidget {
  const _MonthCell({
    required this.month,
    required this.isSelected,
    required this.onTap,
  });

  final int month;
  final bool isSelected;
  final VoidCallback onTap;

  static List<String> _names(AppLocalizations loc) => [
    loc.addPaymentCardMonthJan,
    loc.addPaymentCardMonthFeb,
    loc.addPaymentCardMonthMar,
    loc.addPaymentCardMonthApr,
    loc.addPaymentCardMonthMay,
    loc.addPaymentCardMonthJun,
    loc.addPaymentCardMonthJul,
    loc.addPaymentCardMonthAug,
    loc.addPaymentCardMonthSep,
    loc.addPaymentCardMonthOct,
    loc.addPaymentCardMonthNov,
    loc.addPaymentCardMonthDec,
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final color = isSelected
        ? theme.colorScheme.onPrimary
        : KeyNestTokens.textPrimaryFor(isDark);
    final radius = BorderRadius.circular(KeyNestTokens.radiusCompact);
    return Semantics(
      selected: isSelected,
      button: true,
      child: Padding(
        padding: const EdgeInsets.all(3),
        child: Material(
          color: isSelected ? theme.colorScheme.primary : Colors.transparent,
          borderRadius: radius,
          child: InkWell(
            borderRadius: radius,
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                children: [
                  Text(
                    _names(context.loc)[month - 1],
                    style: theme.textTheme.labelLarge?.copyWith(color: color),
                  ),
                  Text(
                    month.toString().padLeft(2, '0'),
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: isSelected
                          ? color
                          : KeyNestTokens.textSecondaryFor(isDark),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Name of an option with its choices: side by side, or one below the other
/// where the page is narrow.
class _OptionRow extends StatelessWidget {
  const _OptionRow({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final name = Text(label, style: theme.textTheme.bodyLarge);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 10, 10),
      child: LayoutBuilder(
        builder: (context, constraints) =>
            constraints.maxWidth < MediaQuery.textScalerOf(context).scale(500)
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [name, const SizedBox(height: 8), child],
              )
            : Row(
                children: [
                  Expanded(child: name),
                  const SizedBox(width: 16),
                  child,
                ],
              ),
      ),
    );
  }
}

class _Swatches extends StatelessWidget {
  const _Swatches({required this.selected, required this.onSelected});

  final Color selected;
  final ValueChanged<Color> onSelected;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      const colors = _AddPaymentCardScreenState.colorPresets;
      return Wrap(
        children: [
          for (final color in colors)
            KeyNestSwatch(
              color: color,
              // All in one row where that leaves room to tap them.
              extent: (constraints.maxWidth / colors.length).clamp(40, 44),
              isSelected: selected.toARGB32() == color.toARGB32(),
              onTap: () => onSelected(color),
            ),
        ],
      );
    },
  );
}

class CardExpiryInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    var text = newValue.text.replaceAll('/', '').replaceAll(RegExp(r'\D'), '');
    if (text.length > 4) {
      text = text.substring(0, 4);
    }

    // Handle backspace when right after '/'
    if (oldValue.text.length > newValue.text.length &&
        oldValue.text.endsWith('/') &&
        text.length == 2) {
      text = text.substring(0, 1);
    }

    // Month validation (01-12)
    if (text.isNotEmpty) {
      final firstDigit = int.tryParse(text[0]) ?? 0;
      if (firstDigit > 1) {
        text = '0$text';
        if (text.length > 4) {
          text = text.substring(0, 4);
        }
      } else if (text.length >= 2) {
        final month = int.tryParse(text.substring(0, 2)) ?? 0;
        if (month == 0) {
          text = '01${text.substring(2)}';
        } else if (month > 12) {
          text = '12${text.substring(2)}';
        }
      }
    }

    final buffer = StringBuffer();
    for (int i = 0; i < text.length; i++) {
      if (i == 2) {
        buffer.write('/');
      }
      buffer.write(text[i]);
    }

    final formatted = buffer.toString();
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}

class _InputFieldContainer extends StatelessWidget {
  const _InputFieldContainer({
    required this.label,
    required this.icon,
    required this.child,
    this.trailing,
  });

  final String label;
  final IconData icon;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => KeyNestFieldRow(
    label: label,
    icon: icon,
    value: child,
    actions: [?trailing],
  );
}

class _SegmentedPills<T> extends StatelessWidget {
  const _SegmentedPills({
    required this.values,
    required this.selectedValue,
    required this.labelBuilder,
    required this.onSelected,
  });

  final List<T> values;
  final T selectedValue;
  final String Function(T) labelBuilder;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 320,
    child: KeyNestSegmentedControl<T>(
      options: [
        for (final value in values)
          (value: value, label: labelBuilder(value), icon: null),
      ],
      selected: selectedValue,
      onChanged: onSelected,
    ),
  );
}
