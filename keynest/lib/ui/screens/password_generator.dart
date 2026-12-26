import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:keynest/bloc/app_data.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/services/security_service.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/widgets/password_strength_display.dart';
import 'package:keynest/ui/widgets/primary_button.dart';
import 'package:keynest/ui/widgets/slide_hide_widget.dart';
import 'package:keynest/utils/constants.dart';
import 'package:keynest/utils/extension_methods.dart';
import 'package:keynest/utils/password_generator.dart';
import 'package:keynest/utils/platform.dart';
import 'package:provider/provider.dart';
import 'package:quiver/iterables.dart' as iterables;
import 'package:zxcvbn/zxcvbn.dart';

enum FinishButtonStyle {
  done,
  save,
}

class PasswordGeneratorScreen extends StatelessWidget {
  const PasswordGeneratorScreen({super.key, this.finishButton});

  static Route<String> route({required FinishButtonStyle finishButton}) {
    if (KeyNestPlatform.isDesktopOrWeb) {
      return KeyNestDesktopDialogRoute<String>(
        settings: const RouteSettings(name: '/passwordGenerator'),
        maxWidth: 520,
        maxHeight: 620,
        builder: (context) => PasswordGeneratorScreen(
          finishButton: finishButton,
        ),
      );
    }
    return KeyNestPushPageRoute<String>(
      settings: const RouteSettings(name: '/passwordGenerator'),
      builder: (context) => PasswordGeneratorScreen(
        finishButton: finishButton,
      ),
    );
  }

  /// Either a 'Done' for using in a form field, or 'Save as Default'
  final FinishButtonStyle? finishButton;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.generatePassword),
        automaticallyImplyLeading: !KeyNestPlatform.isDesktopOrWeb,
        actions: [
          if (KeyNestPlatform.isDesktopOrWeb)
            IconButton(
              icon: const Icon(KeyNestSymbols.close),
              tooltip: loc.close,
              onPressed: () => Navigator.of(context).pop(),
            ),
        ],
      ),
      body: GeneratePassword(
        doneButtonLabel: finishButton == FinishButtonStyle.done
            ? loc.doneButtonLabel
            : loc.useAsDefault,
        showsCopyButton: finishButton != FinishButtonStyle.done,
        doneButtonOnPressed: (password) => Navigator.of(context).pop(password),
      ),
    );
  }
}

class GeneratePassword extends StatefulWidget {
  const GeneratePassword({
    super.key,
    this.doneButtonIcon,
    required this.doneButtonLabel,
    this.doneButtonOnPressed,
    this.showsCopyButton = false,
  });

  final Icon? doneButtonIcon;
  final String doneButtonLabel;
  final void Function(String? password)? doneButtonOnPressed;

  /// Whether copying is the main action, as opposed to handing the password
  /// back to a form.
  final bool showsCopyButton;

  @override
  _GeneratePasswordState createState() => _GeneratePasswordState();
}

class _GeneratePasswordState extends State<GeneratePassword> {
  static final _zxcvbn = Zxcvbn();

  /// Digits, ASCII symbols, everything else.
  static final _characterRuns = RegExp(
    '([0-9]+)|([!-/:-@\\[-`{-~]+)|[^0-9!-/:-@\\[-`{-~]+',
  );

  static Map<String, CharacterSet> characterSets(AppLocalizations loc) => {
    loc.characterSetLowerCase: CharacterSet.alphabetAsciiLowerCase,
    loc.characterSetUpperCase: CharacterSet.alphabetAsciiUpperCase,
    loc.characterSetNumeric: CharacterSet.numeric,
    loc.characterSetUmlauts: CharacterSet.alphabetUmlauts,
    loc.characterSetSpecial: CharacterSet.specialCharacters,
  };

  late Map<String, CharacterSet> _characterSets;

  static const _defaultCharacterSets = {
    CharacterSet.alphabetAsciiLowerCase,
    CharacterSet.alphabetAsciiUpperCase,
    CharacterSet.numeric,
  };

  static const int passwordLengthMin = 5;
  static const int passwordLengthMax = 40;

  /// prevent people from crashing the app.
  static const int passwordLengthCustomMax = 10000;

  final Set<CharacterSet?> _selectedCharacterSet = Set.of(
    _defaultCharacterSets,
  );

  String? _password;
  Result? _strength;
  int? _passwordLength = 20;
  final _passwordLengthCustom = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _passwordLengthCustom.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final appData = Provider.of<AppData>(context);
    _passwordLength = appData.passwordGeneratorLength ?? _passwordLength;
    if (appData.passwordGeneratorCharacterSets.isNotEmpty) {
      final loaded = CharacterSet.characterSetFromIds(
        appData.passwordGeneratorCharacterSets,
      ).where((s) => s != null).toSet();
      if (loaded.isNotEmpty) {
        _selectedCharacterSet
          ..clear()
          ..addAll(loaded);
      }
    }
    _characterSets = characterSets(AppLocalizations.of(context));
    _generatePassword();
  }

  void _generatePassword() {
    if (_selectedCharacterSet.isEmpty) {
      _selectedCharacterSet.addAll(_defaultCharacterSets);
    }
    final pwd = PasswordGenerator.singleton().generatePassword(
      CharacterSetCollection(_selectedCharacterSet.toList()),
      _passwordLength ?? 20,
    );
    setState(() {
      _password = pwd;
      _strength = _zxcvbn.evaluate(pwd);
    });
  }

  void _copy() {
    final password = _password;
    if (password != null && password.isNotEmpty) {
      SecurityService.copySensitive(
        context,
        password,
        label: AppLocalizations.of(context).generatorPassword,
      );
    }
  }

  /// Digits and symbols in colors of their own, as wherever a password is
  /// revealed, so that O/0 and l/1 can be told apart.
  TextSpan _passwordSpans(bool isDark) {
    final digit = TextStyle(color: KeyNestTokens.primaryColorFor(isDark));
    final symbol = TextStyle(color: KeyNestHue.coral.content(isDark));
    return TextSpan(
      children: [
        for (final run in _characterRuns.allMatches(
          _password ?? CharConstants.empty,
        ))
          TextSpan(
            text: run[0],
            style: run[1] != null ? digit : (run[2] != null ? symbol : null),
          ),
      ],
    );
  }

  Widget _doneButton({
    required bool isPrimary,
    required VoidCallback onPressed,
  }) {
    final label = Text(widget.doneButtonLabel);
    return isPrimary
        ? PrimaryButton(
            icon: widget.doneButtonIcon,
            onPressed: onPressed,
            child: label,
          )
        : OutlinedButton(onPressed: onPressed, child: label);
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    final theme = Theme.of(context);

    final isDark = theme.brightness == Brightness.dark;

    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            KeyNestSurfaceCard(
              padding: const EdgeInsets.fromLTRB(20, 16, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Room for two lines, so that the options stay where they are
                  // while the length changes.
                  ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 72),
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      heightFactor: 1,
                      child: SelectableText.rich(
                        _passwordSpans(isDark),
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontFamily: KeyNestTheme.monoFontFamily,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: PasswordStrengthDisplay(strength: _strength),
                      ),
                      const SizedBox(width: 12),
                      IconButton(
                        icon: const Icon(KeyNestSymbols.refresh, size: 22),
                        tooltip: loc.generatePassword,
                        onPressed: _generatePassword,
                      ),
                      if (!widget.showsCopyButton)
                        IconButton(
                          icon: const Icon(
                            KeyNestSymbols.contentCopy,
                            size: 22,
                          ),
                          tooltip: loc.shortcutCopyPassword,
                          onPressed: _copy,
                        ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            KeyNestFieldGroup(
              margin: EdgeInsets.zero,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
                      child: Row(
                        children: <Widget>[
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 130),
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                loc.length,
                                style: theme.textTheme.titleSmall,
                              ),
                            ),
                          ),
                          Expanded(
                            child: SliderTheme(
                              data: SliderTheme.of(context).copyWith(
                                trackHeight: 4,
                                thumbSize: const WidgetStatePropertyAll(
                                  Size(4, 22),
                                ),
                              ),
                              child: Slider(
                                value: min(
                                  _passwordLength!.toDouble(),
                                  passwordLengthMax.toDouble(),
                                ),
                                min: passwordLengthMin.toDouble(),
                                max: passwordLengthMax.toDouble(),
                                divisions:
                                    (passwordLengthMax - passwordLengthMin),
                                label: _passwordLength.toString(),
                                onChanged: (val) {
                                  setState(() {
                                    _passwordLength = val.round();
                                    _generatePassword();
                                    if (_passwordLength == passwordLengthMax &&
                                        _passwordLengthCustom.text.isEmpty) {
                                      _passwordLengthCustom.text =
                                          passwordLengthMax.toString();
                                    }
                                  });
                                },
                              ),
                            ),
                          ),
                          ConstrainedBox(
                            constraints: const BoxConstraints(minWidth: 28),
                            child: Text(
                              _passwordLength.toString(),
                              textAlign: TextAlign.end,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontFeatures: const [
                                  FontFeature.tabularFigures(),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SlideHideWidget(
                      hide: _passwordLength! < passwordLengthMax.toDouble(),
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                      child: TextField(
                        decoration: InputDecoration(
                          labelText: loc.customLength,
                          helperText: loc.customLengthHelperText(
                            passwordLengthMax,
                          ),
                        ),
                        controller: _passwordLengthCustom,
                        keyboardType: const TextInputType.numberWithOptions(),
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        onChanged: (value) {
                          int.tryParse(value)?.let((number) {
                            if (number > passwordLengthMax &&
                                number <= passwordLengthCustomMax) {
                              setState(() {
                                _passwordLength = number;
                                _generatePassword();
                              });
                            }
                          });
                        },
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: LayoutBuilder(
                    builder: (context, constraints) => SimpleGridWidget(
                      columns:
                          constraints.maxWidth <
                              MediaQuery.textScalerOf(context).scale(330)
                          ? 1
                          : 2,
                      children: _characterSets.entries.map<Widget>(
                        (entry) {
                          final isSelected = _selectedCharacterSet.contains(
                            entry.value,
                          );
                          final canDisable =
                              !isSelected || _selectedCharacterSet.length > 1;
                          return OptionToggleTile(
                            label: entry.key,
                            value: isSelected,
                            onChanged: canDisable
                                ? (val) {
                                    setState(() {
                                      if (val) {
                                        _selectedCharacterSet.add(entry.value);
                                      } else {
                                        if (_selectedCharacterSet.length > 1) {
                                          _selectedCharacterSet.remove(
                                            entry.value,
                                          );
                                        }
                                      }
                                      _generatePassword();
                                    });
                                  }
                                : null,
                          );
                        },
                      ).toList(),
                    ),
                  ),
                ),
              ],
            ),
            ...?(widget.doneButtonOnPressed == null
                ? null
                : [
                    const SizedBox(height: 24),
                    if (widget.showsCopyButton)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: PrimaryButton(
                          icon: const Icon(KeyNestSymbols.contentCopy),
                          onPressed: _copy,
                          child: Text(loc.shortcutCopyPassword),
                        ),
                      ),
                    _doneButton(
                      isPrimary: !widget.showsCopyButton,
                      onPressed: () {
                        final appDataBloc = Provider.of<AppDataBloc>(
                          context,
                          listen: false,
                        );
                        appDataBloc.update(
                          (b, appData) => b
                            ..passwordGeneratorLength = _passwordLength
                            ..passwordGeneratorCharacterSets.replace(
                              _selectedCharacterSet
                                  .where((s) => s != null)
                                  .map<String>(
                                    (set) =>
                                        CharacterSet.characterSetIdFor(set),
                                  ),
                            ),
                        );
                        widget.doneButtonOnPressed!(_password);
                      },
                    ),
                  ]),
          ],
        ),
      ),
    );
  }
}

class SimpleGridWidget extends StatelessWidget {
  const SimpleGridWidget({
    super.key,
    this.columns = 2,
    required this.children,
  });

  final int columns;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: iterables
          .partition(
            children.followedBy(
              List.generate(children.length % columns, (_) => Container()),
            ),
            columns,
          )
          .map(
            (partition) => Row(
              mainAxisSize: MainAxisSize.max,
              children: partition
                  .map((child) => Expanded(child: child))
                  .toList(),
            ),
          )
          .toList(),
    );
  }
}

class OptionToggleTile extends StatelessWidget {
  const OptionToggleTile({
    super.key,
    required this.label,
    required this.value,
    this.onChanged,
  });

  final String label;
  final bool value;
  final void Function(bool value)? onChanged;

  @override
  Widget build(BuildContext context) {
    final enabled = onChanged != null;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Semantics(
      checked: value,
      enabled: enabled,
      child: InkWell(
        onTap: enabled ? () => onChanged!(!value) : null,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: KeyNestPlatform.isDesktopOrWeb
                ? 40
                : KeyNestTokens.minTouchTarget,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Icon(
                  value
                      ? KeyNestSymbols.checkCircleFilled
                      : KeyNestSymbols.circle,
                  size: 20,
                  color: value
                      ? theme.colorScheme.primary.withValues(
                          alpha: enabled ? 1 : KeyNestTokens.disabledAlpha,
                        )
                      : KeyNestTokens.textTertiaryFor(isDark),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    label,
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: value
                          ? KeyNestTokens.textPrimaryFor(isDark)
                          : KeyNestTokens.textSecondaryFor(isDark),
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
