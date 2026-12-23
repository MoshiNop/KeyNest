import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kdbx/kdbx.dart';
import 'package:kdbx/src/kdbx_entry.dart'; // ignore: implementation_imports
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/widgets/keynest_custom_field_sheet.dart';
import 'package:keynest/ui/widgets/keynest_custom_fields_editor.dart';
import 'package:keynest/ui/widgets/keynest_destination_picker.dart';
import 'package:keynest/ui/widgets/keynest_payment_card.dart';
import 'package:keynest/utils/dialog_utils.dart';
import 'package:keynest/utils/item_type_helper.dart';
import 'package:keynest/utils/platform.dart';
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
      _titleController.text =
          e.getString(KdbxKeyCommon.TITLE)?.getText() ?? '';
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
    final confirm = await DialogUtils.showConfirmDialog(
      context: context,
      params: ConfirmDialogParams(
        title: 'Discard Changes?',
        content: 'You have unsaved card changes that will be lost. Discard them?',
        positiveButtonText: 'Discard',
        negativeButtonText: 'Keep Editing',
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
    final kdbxBloc = context.read<KdbxBloc>();

    if (_selectedFile == null) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          const SnackBar(
            content: Text('No vault selected to save card.'),
            backgroundColor: Colors.redAccent,
          ),
        );
      return;
    }

    final holder = _nameController.text.trim();
    if (holder.isEmpty) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          const SnackBar(
            content: Text('Cardholder name is required.'),
            backgroundColor: KeyNestPalette.error,
            duration: Duration(milliseconds: 2500),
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
          const SnackBar(
            content: Text('Card number is required.'),
            backgroundColor: KeyNestPalette.error,
            duration: Duration(milliseconds: 2500),
          ),
        );
      return;
    }
    if (!RegExp(r'^\d{13,19}$').hasMatch(cleanNumber)) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          const SnackBar(
            content: Text('Card number must be 13 to 19 digits.'),
            backgroundColor: KeyNestPalette.error,
            duration: Duration(milliseconds: 2500),
          ),
        );
      return;
    }

    final rawExpiry = _expiryController.text.trim();
    if (rawExpiry.isEmpty) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          const SnackBar(
            content: Text('Expiration date is required.'),
            backgroundColor: KeyNestPalette.error,
            duration: Duration(milliseconds: 2500),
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
          const SnackBar(
            content: Text('Invalid expiration date format (MM/YY expected).'),
            backgroundColor: KeyNestPalette.error,
            duration: Duration(milliseconds: 2500),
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
          const SnackBar(
            content: Text('Card has expired.'),
            backgroundColor: KeyNestPalette.error,
            duration: Duration(milliseconds: 2500),
          ),
        );
      return;
    }

    final rawCvv = _cvvController.text.trim();
    if (rawCvv.isEmpty) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          const SnackBar(
            content: Text('CVC is required.'),
            backgroundColor: KeyNestPalette.error,
            duration: Duration(milliseconds: 2500),
          ),
        );
      return;
    }
    if (!RegExp(r'^\d{3,4}$').hasMatch(rawCvv)) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          const SnackBar(
            content: Text('CVC must be a valid 3 or 4-digit code.'),
            backgroundColor: KeyNestPalette.error,
            duration: Duration(milliseconds: 2500),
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
        final clonedHistory = entry.cloneInto(
          entry.parent ?? entry.file.body.rootGroup,
          toHistoryEntry: true,
        );
        historyClone = clonedHistory;
        entry.history.add(clonedHistory);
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
            const SnackBar(
              content: Text('Card saved securely to vault'),
              duration: Duration(milliseconds: 1800),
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
              content: Text('Failed to save card: $e'),
              backgroundColor: Colors.redAccent,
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
              backgroundColor: isDark
                  ? KeyNestPalette.surfaceDark
                  : KeyNestPalette.surfaceLight,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(
                  color: isDark
                      ? KeyNestPalette.entryBorderDark
                      : KeyNestPalette.entryBorderLight,
                ),
              ),
              titlePadding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
              contentPadding: const EdgeInsets.symmetric(horizontal: 20),
              actionsPadding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
              title: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: isDark
                          ? KeyNestPalette.primaryContainerDark
                          : KeyNestPalette.primaryContainerLight,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      Icons.calendar_month_rounded,
                      size: 20,
                      color: isDark
                          ? KeyNestPalette.primaryDark
                          : KeyNestPalette.lightIcon,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'Expiry Date',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              content: SizedBox(
                width: 320,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Year Selector Bar
                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: isDark
                            ? KeyNestPalette.surfaceContainerDark
                            : KeyNestPalette.bgLight,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isDark
                              ? KeyNestPalette.entryBorderDark
                              : KeyNestPalette.entryBorderLight,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            tooltip: 'Previous year',
                            icon: const Icon(Icons.chevron_left_rounded),
                            iconSize: 22,
                            onPressed: tempYear > currentYear - 5
                                ? () {
                                    setDialogState(() {
                                      tempYear--;
                                    });
                                  }
                                : null,
                          ),
                          Text(
                            '$tempYear',
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'JetBrainsMono',
                            ),
                          ),
                          IconButton(
                            tooltip: 'Next year',
                            icon: const Icon(Icons.chevron_right_rounded),
                            iconSize: 22,
                            onPressed: tempYear < currentYear + 30
                                ? () {
                                    setDialogState(() {
                                      tempYear++;
                                    });
                                  }
                                : null,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Month Grid (4 columns x 3 rows)
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 4,
                            mainAxisSpacing: 8,
                            crossAxisSpacing: 8,
                            childAspectRatio: 1.6,
                          ),
                      itemCount: 12,
                      itemBuilder: (context, index) {
                        final month = index + 1;
                        final isSelected = tempMonth == month;
                        const monthNames = [
                          'Jan',
                          'Feb',
                          'Mar',
                          'Apr',
                          'May',
                          'Jun',
                          'Jul',
                          'Aug',
                          'Sep',
                          'Oct',
                          'Nov',
                          'Dec',
                        ];
                        final mStr = month.toString().padLeft(2, '0');
                        return InkWell(
                          borderRadius: BorderRadius.circular(10),
                          onTap: () {
                            setDialogState(() {
                              tempMonth = month;
                            });
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? (isDark
                                        ? KeyNestPalette.primaryDark
                                        : KeyNestPalette.primary)
                                  : (isDark
                                        ? KeyNestPalette.surfaceContainerDark
                                        : KeyNestPalette.bgLight),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: isSelected
                                    ? (isDark
                                          ? KeyNestPalette.primaryDark
                                          : KeyNestPalette.primary)
                                    : (isDark
                                          ? KeyNestPalette.entryBorderDark
                                          : KeyNestPalette.entryBorderLight),
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  mStr,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: isSelected
                                        ? (isDark
                                              ? KeyNestPalette.onPrimaryDark
                                              : Colors.white)
                                        : (isDark
                                              ? KeyNestPalette.textPrimaryDark
                                              : KeyNestPalette
                                                    .textPrimaryLight),
                                  ),
                                ),
                                Text(
                                  monthNames[index],
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: isSelected
                                        ? (isDark
                                              ? const Color(
                                                  0xFF00315D,
                                                ).withValues(alpha: 0.8)
                                              : Colors.white70)
                                        : (isDark
                                              ? KeyNestPalette.textSecondaryDark
                                              : KeyNestPalette
                                                    .textSecondaryLight),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop(false),
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  onPressed: () => Navigator.of(ctx).pop(true),
                  child: const Text('Select'),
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

  @override
  Widget build(BuildContext context) {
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
        backgroundColor: isDark ? KeyNestPalette.bgDark : KeyNestPalette.bgLight,
        appBar: AppBar(
          title: Text(
            widget.existingEntry != null ? 'Edit Card' : 'Add Card',
          ),
          leading: IconButton(
            tooltip: KeyNestPlatform.isDesktopOrWeb ? 'Close' : 'Back',
            icon: Icon(
              KeyNestPlatform.isDesktopOrWeb
                  ? Icons.close_rounded
                  : Icons.arrow_back_rounded,
            ),
            onPressed: _handleBackRequest,
          ),
        ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Center(
        child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (_selectedFile != null) ...[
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
              const SizedBox(height: 12),
            ],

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
            const SizedBox(height: 20),

            KeyNestFieldGroup(
              children: [
                // Card Title Input (Optional — preserves custom card titles)
                _InputFieldContainer(
                  label: 'Card Title (Optional)',
                  child: TextField(
                    controller: _titleController,
                    maxLines: 1,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: isDark
                          ? KeyNestPalette.textPrimaryDark
                          : KeyNestPalette.textPrimaryLight,
                    ),
                    decoration: keyNestInlineInput('e.g. Personal Amex, Travel Visa'),
                  ),
                ),

                // Cardholder Name Input
                _InputFieldContainer(
                  label: 'Cardholder Name',
                  child: TextField(
                    controller: _nameController,
                    textCapitalization: TextCapitalization.characters,
                    minLines: 1,
                    maxLines: 2,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: isDark
                          ? KeyNestPalette.textPrimaryDark
                          : KeyNestPalette.textPrimaryLight,
                    ),
                    onChanged: (_) => setState(() {}),
                    decoration: keyNestInlineInput('Name on card'),
                  ),
                ),

                // Card Number Input (16 digits strictly, non-numeric prevented, single line)
                _InputFieldContainer(
                  label: 'Card Number',
                  trailing: IconButton(
                    tooltip: _isNumberMasked ? 'Show value' : 'Hide value',
                    padding: EdgeInsets.zero,
                    // 18dp glyph, 40dp hit area.
                    constraints: const BoxConstraints(
                      minWidth: 40,
                      minHeight: 40,
                    ),
                    iconSize: 18,
                    icon: Icon(
                      _isNumberMasked
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      size: 18,
                      color: isDark
                          ? KeyNestPalette.textSecondaryDark
                          : KeyNestPalette.textSecondaryLight,
                    ),
                    onPressed: () =>
                        setState(() => _isNumberMasked = !_isNumberMasked),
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
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontFamily: KeyNestTheme.monoFontFamily,
                      letterSpacing: _isNumberMasked ? 1.5 : 0.8,
                      color: isDark
                          ? KeyNestPalette.textPrimaryDark
                          : KeyNestPalette.textPrimaryLight,
                    ),
                    onChanged: (_) => setState(() {}),
                    decoration: keyNestInlineInput('13 to 19 digits'),
                  ),
                ),
                // Expiry & CVV Row (Both on single line, MM/YY format with validation)
                Row(
                  children: [
                    Expanded(
                      child: _InputFieldContainer(
                        label: 'Expiry Date',
                        trailing: IconButton(
                          padding: EdgeInsets.zero,
                          // 18dp glyph, 40dp hit area.
                          constraints: const BoxConstraints(
                            minWidth: 40,
                            minHeight: 40,
                          ),
                          iconSize: 18,
                          tooltip: 'Select Expiry Date',
                          icon: Icon(
                            Icons.edit_calendar_rounded,
                            size: 18,
                            color: isDark
                                ? KeyNestPalette.textSecondaryDark
                                : KeyNestPalette.textSecondaryLight,
                          ),
                          onPressed: () => _showExpiryPicker(context),
                        ),
                        child: InkWell(
                          onTap: () => _showExpiryPicker(context),
                          child: IgnorePointer(
                            child: TextField(
                              controller: _expiryController,
                              keyboardType: TextInputType.number,
                              maxLines: 1,
                              style: theme.textTheme.bodyLarge?.copyWith(
                                fontFamily: KeyNestTheme.monoFontFamily,
                                letterSpacing: 0.8,
                                color: isDark
                                    ? KeyNestPalette.textPrimaryDark
                                    : KeyNestPalette.textPrimaryLight,
                              ),
                              decoration: keyNestInlineInput('MM/YY'),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: _InputFieldContainer(
                        label: 'CVV / CVC',
                        trailing: IconButton(
                          tooltip: _isCvvMasked ? 'Show value' : 'Hide value',
                          padding: EdgeInsets.zero,
                          // 18dp glyph, 40dp hit area.
                          constraints: const BoxConstraints(
                            minWidth: 40,
                            minHeight: 40,
                          ),
                          iconSize: 18,
                          icon: Icon(
                            _isCvvMasked
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            size: 18,
                            color: isDark
                                ? KeyNestPalette.textSecondaryDark
                                : KeyNestPalette.textSecondaryLight,
                          ),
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
                          style: theme.textTheme.bodyLarge?.copyWith(
                            fontFamily: KeyNestTheme.monoFontFamily,
                            letterSpacing: _isCvvMasked ? 1.5 : 0.8,
                            color: isDark
                                ? KeyNestPalette.textPrimaryDark
                                : KeyNestPalette.textPrimaryLight,
                          ),
                          onChanged: (_) => setState(() {}),
                          decoration: keyNestInlineInput('3-4 digits'),
                        ),
                      ),
                    ),
                  ],
                ),
                // Card PIN (optional)
                _InputFieldContainer(
                  label: 'Card PIN (optional)',
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(
                          minWidth: 28,
                          minHeight: 28,
                        ),
                        iconSize: 18,
                        icon: const Icon(Icons.shuffle_rounded, size: 18),
                        tooltip: 'Generate Random PIN',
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
                      const SizedBox(width: 4),
                      IconButton(
                        tooltip: _isPinMasked ? 'Show value' : 'Hide value',
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(
                          minWidth: 28,
                          minHeight: 28,
                        ),
                        iconSize: 18,
                        icon: Icon(
                          _isPinMasked
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          size: 18,
                          color: isDark
                              ? KeyNestPalette.textSecondaryDark
                              : KeyNestPalette.textSecondaryLight,
                        ),
                        onPressed: () =>
                            setState(() => _isPinMasked = !_isPinMasked),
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
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontFamily: KeyNestTheme.monoFontFamily,
                      letterSpacing: _isPinMasked ? 1.5 : 0.8,
                      color: isDark
                          ? KeyNestPalette.textPrimaryDark
                          : KeyNestPalette.textPrimaryLight,
                    ),
                    decoration: keyNestInlineInput('4 to 6 digits'),
                  ),
                ),
                // Optional Notes Field
                _InputFieldContainer(
                  label: 'Notes (Optional)',
                  child: TextField(
                    controller: _notesController,
                    minLines: 1,
                    maxLines: 4,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: isDark
                          ? KeyNestPalette.textPrimaryDark
                          : KeyNestPalette.textPrimaryLight,
                    ),
                    decoration: keyNestInlineInput('Billing address, customer support number, etc.'),
                  ),
                ),
              ],
            ),

            // Card Network Chips
            _SectionLabel(title: 'Network'),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: cardNetworks.map((net) {
                final isSelected = _selectedNetwork == net;
                return KeyNestFilterChip(
                  label: net,
                  selected: isSelected,
                  onClick: () => _change(() => _selectedNetwork = net),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),

            _SectionLabel(title: 'Card type'),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final type in {
                  ..._cardTypes,
                  if (_cardType.isNotEmpty) _cardType,
                })
                  KeyNestFilterChip(
                    label: type,
                    selected: _cardType == type,
                    onClick: () => _change(
                      () => _cardType = _cardType == type ? '' : type,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 20),

            KeyNestCustomFieldsEditor(
              fields: _customFields,
              reservedKeys: AddPaymentCardScreen.systemKeys,
              onChange: _change,
            ),
            const SizedBox(height: 16),

            // Card Colour Swatches
            _SectionLabel(title: 'Card colour'),
            const SizedBox(height: 8),
            SizedBox(
              height: 48,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: colorPresets.length,
                separatorBuilder: (_, _) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final col = colorPresets[index];
                  final isSelected = _selectedColor == col;
                  return GestureDetector(
                    onTap: () {
                      _change(() {
                        _selectedColor = col;
                        _secondaryColor =
                            Color.lerp(col, Colors.black, 0.3) ?? col;
                      });
                    },
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: col,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSelected ? Colors.white : Colors.transparent,
                          width: 3,
                        ),
                        boxShadow: [
                          if (isSelected)
                            BoxShadow(
                              color: col.withValues(alpha: 0.6),
                              blurRadius: 8,
                              spreadRadius: 1,
                            ),
                        ],
                      ),
                      child: isSelected
                          ? const Icon(
                              Icons.check_rounded,
                              color: Colors.white,
                              size: 20,
                            )
                          : null,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),

            // Secondary Colour Swatches
            _SectionLabel(title: 'Secondary colour'),
            const SizedBox(height: 8),
            SizedBox(
              height: 48,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: colorPresets.length,
                separatorBuilder: (_, _) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final col = colorPresets[index];
                  final isSelected =
                      _secondaryColor.toARGB32() == col.toARGB32();
                  return GestureDetector(
                    onTap: () {
                      _change(() {
                        _secondaryColor = col;
                      });
                    },
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: col,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSelected ? Colors.white : Colors.transparent,
                          width: 3,
                        ),
                        boxShadow: [
                          if (isSelected)
                            BoxShadow(
                              color: col.withValues(alpha: 0.6),
                              blurRadius: 8,
                              spreadRadius: 1,
                            ),
                        ],
                      ),
                      child: isSelected
                          ? const Icon(
                              Icons.check_rounded,
                              color: Colors.white,
                              size: 20,
                            )
                          : null,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),

            // Gradient Direction Selector
            _SectionLabel(title: 'Gradient'),
            const SizedBox(height: 8),
            _SegmentedPills<GradientDirection>(
              values: GradientDirection.values,
              selectedValue: _gradientDirection,
              labelBuilder: (g) {
                switch (g) {
                  case GradientDirection.diagonal:
                    return 'Diagonal';
                  case GradientDirection.horizontal:
                    return 'Horizontal';
                  case GradientDirection.vertical:
                    return 'Vertical';
                }
              },
              onSelected: (val) => _change(() => _gradientDirection = val),
            ),
            const SizedBox(height: 20),

            // Finish Selector
            _SectionLabel(title: 'Finish'),
            const SizedBox(height: 8),
            _SegmentedPills<CardFinish>(
              values: CardFinish.values,
              selectedValue: _finish,
              labelBuilder: (f) {
                switch (f) {
                  case CardFinish.matte:
                    return 'Matte';
                  case CardFinish.metal:
                    return 'Metal';
                  case CardFinish.plastic:
                    return 'Plastic';
                }
              },
              onSelected: (val) => _change(() => _finish = val),
            ),
            const SizedBox(height: 20),

            // Orientation Selector
            _SectionLabel(title: 'Orientation'),
            const SizedBox(height: 8),
            _SegmentedPills<CardOrientation>(
              values: CardOrientation.values,
              selectedValue: _orientation,
              labelBuilder: (o) =>
                  o == CardOrientation.landscape ? 'Landscape' : 'Portrait',
              onSelected: (val) => _change(() => _orientation = val),
            ),
            const SizedBox(height: 20),

            // Name Position Selector
            _SectionLabel(title: 'Name position'),
            const SizedBox(height: 8),
            _SegmentedPills<NamePosition>(
              values: NamePosition.values,
              selectedValue: _namePosition,
              labelBuilder: (p) {
                switch (p) {
                  case NamePosition.left:
                    return 'Left';
                  case NamePosition.center:
                    return 'Center';
                  case NamePosition.right:
                    return 'Right';
                }
              },
              onSelected: (val) => _change(() => _namePosition = val),
            ),
            const SizedBox(height: 24),

            // Save Card Button
            ElevatedButton(
              onPressed: _isSaving ? null : _onSaveCard,
              style: ElevatedButton.styleFrom(
                backgroundColor: isDark
                    ? KeyNestPalette.primaryDark
                    : KeyNestPalette.primary,
                foregroundColor: isDark
                    ? KeyNestPalette.onPrimaryDark
                    : Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    KeyNestShapes.radiusButton,
                  ),
                ),
              ),
              child: _isSaving
                  ? SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          isDark ? KeyNestPalette.onPrimaryDark : Colors.white,
                        ),
                      ),
                    )
                  : const Text(
                      'Save Card',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            ),
            const SizedBox(height: 32),
          ],
        ),
        ),
        ),
      ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) => KeyNestSectionLabel(title);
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
    required this.child,
    this.trailing,
  });

  final String label;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) =>
      KeyNestFieldRow(label: label, value: child, actions: [?trailing]);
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
  Widget build(BuildContext context) => SegmentedButton<T>(
    showSelectedIcon: false,
    segments: [
      for (final value in values)
        ButtonSegment(value: value, label: Text(labelBuilder(value))),
    ],
    selected: {selectedValue},
    onSelectionChanged: (selection) => onSelected(selection.first),
  );
}
