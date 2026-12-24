import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/barcodescan_screen.dart';
import 'package:keynest/ui/widgets/keynest_destination_picker.dart';
import 'package:keynest/ui/widgets/keynest_item_detail.dart';
import 'package:keynest/utils/item_type_helper.dart';
import 'package:keynest/utils/platform.dart';
import 'package:keynest/utils/totp_parser.dart';
import 'package:provider/provider.dart';

class AddTwoFactorScreen extends StatefulWidget {
  const AddTwoFactorScreen({
    super.key,
    this.initialFile,
    this.initialGroup,
    this.initialData,
    this.onSaved,
  });

  final KdbxFile? initialFile;
  final KdbxGroup? initialGroup;
  final TotpQrData? initialData;
  final ValueChanged<KdbxEntry>? onSaved;

  static Route<bool> route({
    KdbxFile? initialFile,
    KdbxGroup? initialGroup,
    TotpQrData? initialData,
    ValueChanged<KdbxEntry>? onSaved,
  }) => KeyNestPlatform.isDesktopOrWeb
      ? KeyNestDesktopDialogRoute<bool>(
          settings: const RouteSettings(name: '/add2fa'),
          maxWidth: 480,
          maxHeight: 580,
          builder: (context) => AddTwoFactorScreen(
            initialFile: initialFile,
            initialGroup: initialGroup,
            initialData: initialData,
            onSaved: onSaved,
          ),
        )
      : KeyNestPushPageRoute<bool>(
          settings: const RouteSettings(name: '/add2fa'),
          builder: (context) => AddTwoFactorScreen(
            initialFile: initialFile,
            initialGroup: initialGroup,
            initialData: initialData,
            onSaved: onSaved,
          ),
        );

  @override
  State<AddTwoFactorScreen> createState() => _AddTwoFactorScreenState();
}

class _AddTwoFactorScreenState extends State<AddTwoFactorScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _titleController;
  late final TextEditingController _secretController;
  late final TextEditingController _accountController;
  late final TextEditingController _issuerController;

  KdbxFile? _selectedFile;
  KdbxGroup? _selectedGroup;

  bool _isSecretObscured = true;
  bool _isSaving = false;
  bool _showAdvanced = false;

  int _digits = 6;
  int _period = 30;
  String _algorithm = 'SHA1';

  @override
  void initState() {
    super.initState();
    final data = widget.initialData;

    _titleController = TextEditingController(text: data?.title ?? '');
    _secretController = TextEditingController(text: data?.secret ?? '');
    _accountController = TextEditingController(text: data?.accountName ?? '');
    _issuerController = TextEditingController(text: data?.issuer ?? '');

    if (data != null) {
      _digits = data.digits;
      _period = data.period;
      _algorithm = data.algorithm;
    }

    _selectedFile = widget.initialFile;
    _selectedGroup = widget.initialGroup;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_selectedFile == null) {
      final kdbxBloc = context.read<KdbxBloc>();
      final scope = KeyNestVaultScope.instance;
      _selectedFile =
          scope.getSelectedVault(kdbxBloc) ??
          kdbxBloc.openedFilesKdbx.firstOrNull;
      _selectedGroup =
          (scope.getCurrentFolder(kdbxBloc) ?? _selectedFile?.body.rootGroup) ??
          widget.initialGroup;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _secretController.dispose();
    _accountController.dispose();
    _issuerController.dispose();
    super.dispose();
  }

  Future<void> _onChangeDestination() async {
    final dest = await KeyNestDestinationPickerSheet.show(
      context,
      initialFile: _selectedFile,
      initialGroup: _selectedGroup,
    );
    if (dest != null && mounted) {
      setState(() {
        _selectedFile = dest.file;
        _selectedGroup = dest.group;
      });
    }
  }

  Future<void> _onScanQrCode() async {
    final barcodeResult = await BarcodeScanHelper.scanBarcode(
      context,
      titleText: 'Scan TOTP QR Code',
      formats: const [
        BarcodeFormat.qrCode,
        BarcodeFormat.microQRCode,
      ],
      validator: (rawText) {
        final parsed = TotpQrData.parse(rawText.trim());
        if (parsed == null) {
          return 'Not a valid TOTP QR code. Align a TOTP QR code within the frame.';
        }
        return null;
      },
    );

    if (!mounted) {
      return;
    }

    if (barcodeResult case ScanResultValid(barcode: final barcode)) {
      final rawText = barcode.text.trim();
      if (rawText.isNotEmpty) {
        final parsed = TotpQrData.parse(rawText);
        if (parsed != null) {
          _applyParsedData(parsed);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('QR Code scanned and populated successfully'),
              duration: Duration(milliseconds: 1600),
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Scanned code is not a supported TOTP format'),
            ),
          );
        }
      }
    }
  }

  Future<void> _onPasteUri() async {
    final clip = await Clipboard.getData(Clipboard.kTextPlain);
    final text = clip?.text?.trim() ?? '';
    if (text.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Clipboard is empty')),
        );
      }
      return;
    }

    final parsed = TotpQrData.parse(text);
    if (parsed != null && mounted) {
      _applyParsedData(parsed);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pasted TOTP data successfully')),
      );
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Clipboard does not contain valid TOTP data'),
        ),
      );
    }
  }

  void _applyParsedData(TotpQrData data) {
    setState(() {
      _titleController.text = data.title;
      _secretController.text = data.secret;
      _accountController.text = data.accountName ?? '';
      _issuerController.text = data.issuer ?? '';
      _digits = data.digits;
      _period = data.period;
      _algorithm = data.algorithm;
    });
  }

  Future<void> _onSave() async {
    if (_isSaving) {
      return;
    }

    if (!_formKey.currentState!.validate()) {
      return;
    }

    final kdbxBloc = context.read<KdbxBloc>();

    // 1. Validate Destination
    if (_selectedFile == null ||
        !kdbxBloc.openedFilesKdbx.contains(_selectedFile)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please select a valid open destination vault'),
        ),
      );
      return;
    }

    final targetGroup = _selectedGroup ?? _selectedFile!.body.rootGroup;

    // 2. Validate Secret Key
    final cleanSecret = TotpQrData.cleanSecret(_secretController.text);
    if (cleanSecret.isEmpty || !TotpQrData.isValidBase32(cleanSecret)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Secret key must be a valid Base32 string (A-Z, 2-7)'),
        ),
      );
      return;
    }

    setState(() => _isSaving = true);

    try {
      final title = _titleController.text.trim().isNotEmpty
          ? _titleController.text.trim()
          : '2FA Account';
      final account = _accountController.text.trim();
      final issuer = _issuerController.text.trim();

      final totpData = TotpQrData(
        secret: cleanSecret,
        issuer: issuer.isNotEmpty ? issuer : null,
        accountName: account.isNotEmpty ? account : null,
        title: title,
        digits: _digits,
        period: _period,
        algorithm: _algorithm,
      );

      final otpAuthUri = totpData.toOtpAuthUri();

      // Create entry in explicitly selected vault and group
      final entry = kdbxBloc.createEntry(
        file: _selectedFile,
        group: targetGroup,
      );

      entry.setString(KdbxKeyCommon.TITLE, PlainValue(title));
      if (account.isNotEmpty) {
        entry.setString(KdbxKeyCommon.USER_NAME, PlainValue(account));
      }
      entry.setString(
        KdbxKey('OTPAuth'),
        ProtectedValue.fromString(otpAuthUri),
      );
      KeyNestItemTypeHelper.setItemType(entry, KeyNestItemType.twoFactor);
      if (entry.getString(KdbxKey('ItemCategory')) == null) {
        entry.setString(KdbxKey('ItemCategory'), PlainValue('2FA'));
      }

      KeyNestItemTypeHelper.upgradeEntrySensitiveFields(entry);
      await kdbxBloc.saveFile(_selectedFile!);

      if (mounted) {
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(
              content: Text('2FA Account "$title" created'),
              duration: const Duration(milliseconds: 1800),
            ),
          );
        widget.onSaved?.call(entry);
        Navigator.of(context).pop(true);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to save 2FA entry: $e'),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final kdbxBloc = context.watch<KdbxBloc>();

    final effectiveFile =
        _selectedFile ??
        KeyNestVaultScope.instance.getSelectedVault(kdbxBloc) ??
        kdbxBloc.openedFilesKdbx.firstOrNull;

    return Scaffold(
      backgroundColor: isDark ? KeyNestPalette.bgDark : KeyNestPalette.bgLight,
      appBar: AppBar(
        title: const Text('Add 2FA Account'),
        leading: KeyNestPlatform.isDesktopOrWeb
            ? IconButton(
                tooltip: 'Close',
                icon: const Icon(KeyNestSymbols.close),
                onPressed: () => Navigator.of(context).maybePop(),
              )
            : null,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(
              child: _isSaving
                  ? const Padding(
                      padding: EdgeInsets.all(12),
                      child: KeyNestLoader(size: 20),
                    )
                  : KeyNestActionPillButton(
                      tone: KeyNestActionPillTone.primary,
                      icon: const Icon(KeyNestSymbols.check),
                      label: 'Save',
                      onClick: _onSave,
                    ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: KeyNestDetailBody(
            children: [
              LayoutBuilder(
                builder: (context, constraints) {
                  final buttons = [
                    FilledButton.tonalIcon(
                      icon: const Icon(KeyNestSymbols.qrCodeScanner, size: 20),
                      label: const Text('Scan QR Code'),
                      onPressed: _onScanQrCode,
                      style: _tonal(isDark),
                    ),
                    FilledButton.tonalIcon(
                      icon: const Icon(KeyNestSymbols.contentPaste, size: 20),
                      label: const Text('Paste Key / URI'),
                      onPressed: _onPasteUri,
                      style: _tonal(isDark),
                    ),
                  ];
                  return constraints.maxWidth <
                          MediaQuery.textScalerOf(context).scale(340)
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            buttons.first,
                            const SizedBox(height: 8),
                            buttons.last,
                          ],
                        )
                      : Row(
                          children: [
                            Expanded(child: buttons.first),
                            const SizedBox(width: 8),
                            Expanded(child: buttons.last),
                          ],
                        );
                },
              ),
              const SizedBox(height: 20),

              KeyNestFieldGroup(
                children: [
                  KeyNestFieldRow(
                    label: 'Entry Title *',
                    icon: KeyNestSymbols.title,
                    value: TextFormField(
                      controller: _titleController,
                      style: theme.textTheme.bodyLarge,
                      decoration: keyNestInlineInput(
                        'e.g. GitHub (work), Google, Slack',
                      ),
                      validator: (val) {
                        if (val == null || val.trim().isEmpty) {
                          return 'Please enter a title';
                        }
                        return null;
                      },
                    ),
                  ),
                  KeyNestFieldRow(
                    label: 'Secret Key (Base32) *',
                    icon: KeyNestSymbols.key,
                    value: TextFormField(
                      controller: _secretController,
                      obscureText: _isSecretObscured,
                      autocorrect: false,
                      enableSuggestions: false,
                      style: _isSecretObscured
                          ? theme.textTheme.bodyLarge?.copyWith(
                              letterSpacing: 2.5,
                            )
                          : theme.textTheme.bodyLarge?.copyWith(
                              fontFamily: KeyNestTheme.monoFontFamily,
                              fontWeight: FontWeight.w500,
                            ),
                      decoration: keyNestInlineInput('e.g. JBSWY3DPEHPK3PXP'),
                      validator: (val) {
                        if (val == null || val.trim().isEmpty) {
                          return 'Please enter a secret key';
                        }
                        final cleaned = TotpQrData.cleanSecret(val);
                        if (!TotpQrData.isValidBase32(cleaned)) {
                          return 'Invalid Base32 secret key';
                        }
                        return null;
                      },
                    ),
                    actions: [
                      KeyNestRowAction(
                        icon: _isSecretObscured
                            ? KeyNestSymbols.visibility
                            : KeyNestSymbols.visibilityOff,
                        tooltip: _isSecretObscured
                            ? 'Show value'
                            : 'Hide value',
                        onPressed: () => setState(
                          () => _isSecretObscured = !_isSecretObscured,
                        ),
                      ),
                    ],
                  ),
                  KeyNestFieldRow(
                    label: 'Account / Username (Optional)',
                    icon: KeyNestSymbols.person,
                    value: TextFormField(
                      controller: _accountController,
                      style: theme.textTheme.bodyLarge,
                      decoration: keyNestInlineInput(
                        'e.g. alice@example.com or user123',
                      ),
                    ),
                  ),
                  KeyNestFieldRow(
                    label: 'Issuer / Service (Optional)',
                    icon: KeyNestSymbols.business,
                    value: TextFormField(
                      controller: _issuerController,
                      style: theme.textTheme.bodyLarge,
                      decoration: keyNestInlineInput(
                        'e.g. GitHub, Google, Microsoft',
                      ),
                    ),
                  ),
                ],
              ),

              if (effectiveFile != null)
                KeyNestDestinationTile(
                  file: effectiveFile,
                  group: _selectedGroup ?? effectiveFile.body.rootGroup,
                  onChangeDestination: _onChangeDestination,
                ),

              KeyNestFieldGroup(
                children: [
                  InkWell(
                    onTap: () => setState(() => _showAdvanced = !_showAdvanced),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          const KeyNestFieldGlyph(KeyNestSymbols.tune),
                          Expanded(
                            child: Text(
                              'Advanced TOTP Settings',
                              style: theme.textTheme.bodyLarge,
                            ),
                          ),
                          Icon(
                            _showAdvanced
                                ? KeyNestSymbols.keyboardArrowUp
                                : KeyNestSymbols.keyboardArrowDown,
                            size: 22,
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (_showAdvanced) ...[
                    KeyNestFieldRow(
                      label: 'Digits',
                      icon: KeyNestSymbols.pin,
                      value: DropdownButtonFormField<int>(
                        initialValue: _digits,
                        isExpanded: true,
                        style: _choiceStyle(theme),
                        decoration: keyNestInlineInput(''),
                        items: const [
                          DropdownMenuItem(value: 6, child: Text('6 Digits')),
                          DropdownMenuItem(value: 8, child: Text('8 Digits')),
                        ],
                        onChanged: (val) {
                          if (val != null) {
                            setState(() => _digits = val);
                          }
                        },
                      ),
                    ),
                    KeyNestFieldRow(
                      label: 'Period',
                      icon: KeyNestSymbols.timer,
                      value: DropdownButtonFormField<int>(
                        initialValue: _period,
                        isExpanded: true,
                        style: _choiceStyle(theme),
                        decoration: keyNestInlineInput(''),
                        items: const [
                          DropdownMenuItem(
                            value: 30,
                            child: Text('30 Seconds'),
                          ),
                          DropdownMenuItem(
                            value: 60,
                            child: Text('60 Seconds'),
                          ),
                        ],
                        onChanged: (val) {
                          if (val != null) {
                            setState(() => _period = val);
                          }
                        },
                      ),
                    ),
                    KeyNestFieldRow(
                      label: 'Algorithm',
                      icon: KeyNestSymbols.tag,
                      value: DropdownButtonFormField<String>(
                        initialValue: _algorithm,
                        isExpanded: true,
                        style: _choiceStyle(theme),
                        decoration: keyNestInlineInput(''),
                        items: const [
                          DropdownMenuItem(
                            value: 'SHA1',
                            child: Text('SHA1 (Default)'),
                          ),
                          DropdownMenuItem(
                            value: 'SHA256',
                            child: Text('SHA256'),
                          ),
                          DropdownMenuItem(
                            value: 'SHA512',
                            child: Text('SHA512'),
                          ),
                        ],
                        onChanged: (val) {
                          if (val != null) {
                            setState(() => _algorithm = val);
                          }
                        },
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  static ButtonStyle _tonal(bool isDark) => FilledButton.styleFrom(
    backgroundColor: KeyNestTokens.selection(isDark),
    foregroundColor: KeyNestTokens.onSelection(isDark),
    padding: const EdgeInsets.symmetric(horizontal: 12),
  );

  static TextStyle? _choiceStyle(ThemeData theme) =>
      theme.textTheme.bodyLarge?.copyWith(
        color: KeyNestTokens.textPrimaryFor(
          theme.brightness == Brightness.dark,
        ),
      );
}
