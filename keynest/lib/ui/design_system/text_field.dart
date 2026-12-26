import 'package:flutter/material.dart';
import 'package:keynest/ui/design_system/design_tokens.dart';
import 'package:keynest/ui/design_system/symbols.dart';
import 'package:keynest/utils/loc.dart';

/// Styled text field supporting labels, hints, prefixes, password reveal,
/// clear buttons, and consistent outline styling.
class KeyNestTextField extends StatefulWidget {
  KeyNestTextField({
    super.key,
    this.controller,
    this.initialValue,
    this.onChanged,
    this.label,
    String? hintText,
    String? placeholder,
    dynamic leadingIcon,
    dynamic prefixIcon,
    this.trailingIcon,
    this.isPassword = false,
    this.showClearButton = false,
    this.enabled = true,
    this.readOnly = false,
    this.isError = false,
    this.errorText,
    this.maxLines = 1,
    this.keyboardType,
    this.textInputAction,
    this.focusNode,
    this.onSubmitted,
    this.autofocus = false,
    this.validator,
    this.autovalidateMode,
    this.onSaved,
  }) : hintText = hintText ?? placeholder,
       leadingIcon = leadingIcon is IconData
           ? Icon(leadingIcon)
           : (leadingIcon as Widget? ??
                 (prefixIcon is IconData
                     ? Icon(prefixIcon)
                     : prefixIcon as Widget?));

  final TextEditingController? controller;
  final String? initialValue;
  final ValueChanged<String>? onChanged;
  final String? label;
  final String? hintText;
  final Widget? leadingIcon;
  final Widget? trailingIcon;
  final bool isPassword;
  final bool showClearButton;
  final bool enabled;
  final bool readOnly;
  final bool isError;
  final String? errorText;
  final int? maxLines;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final FocusNode? focusNode;
  final ValueChanged<String>? onSubmitted;
  final bool autofocus;
  final FormFieldValidator<String>? validator;
  final AutovalidateMode? autovalidateMode;
  final FormFieldSetter<String>? onSaved;

  @override
  State<KeyNestTextField> createState() => _KeyNestTextFieldState();
}

class _KeyNestTextFieldState extends State<KeyNestTextField> {
  late TextEditingController _controller;
  late bool _obscureText;
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller =
        widget.controller ?? TextEditingController(text: widget.initialValue);
    _obscureText = widget.isPassword;
    _hasText = _controller.text.isNotEmpty;
    _controller.addListener(_onTextChanged);
  }

  @override
  void didUpdateWidget(covariant KeyNestTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      oldWidget.controller?.removeListener(_onTextChanged);
      if (oldWidget.controller == null) {
        _controller.dispose();
      }
      _controller =
          widget.controller ?? TextEditingController(text: widget.initialValue);
      _hasText = _controller.text.isNotEmpty;
      _controller.addListener(_onTextChanged);
    }
    if (widget.isPassword != oldWidget.isPassword) {
      _obscureText = widget.isPassword;
    }
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    } else {
      _controller.removeListener(_onTextChanged);
    }
    super.dispose();
  }

  void _onTextChanged() {
    final hasNow = _controller.text.isNotEmpty;
    if (hasNow != _hasText) {
      setState(() {
        _hasText = hasNow;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final textColor = KeyNestTokens.textPrimaryFor(isDark);
    final secondary = KeyNestTokens.textSecondaryFor(isDark);
    Widget? effectiveTrailing;
    final trailingActions = <Widget>[];

    if (widget.isPassword) {
      trailingActions.add(
        IconButton(
          tooltip: _obscureText
              ? loc.textFieldShowPassword
              : loc.textFieldHidePassword,
          icon: Icon(
            _obscureText
                ? KeyNestSymbols.visibility
                : KeyNestSymbols.visibilityOff,
            size: 20.0,
            color: secondary,
          ),
          onPressed: () {
            setState(() {
              _obscureText = !_obscureText;
            });
          },
        ),
      );
    }

    if (widget.showClearButton && _hasText && !widget.readOnly) {
      trailingActions.add(
        IconButton(
          tooltip: loc.textFieldClear,
          icon: Icon(
            KeyNestSymbols.close,
            size: 20.0,
            color: secondary,
          ),
          onPressed: () {
            _controller.clear();
            widget.onChanged?.call('');
          },
        ),
      );
    }

    if (widget.trailingIcon != null) {
      trailingActions.add(widget.trailingIcon!);
    }

    if (trailingActions.isNotEmpty) {
      effectiveTrailing = Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.end,
        children: trailingActions,
      );
    }

    final hasExplicitError =
        widget.isError ||
        (widget.errorText != null && widget.errorText!.isNotEmpty);

    return TextFormField(
      controller: _controller,
      focusNode: widget.focusNode,
      autofocus: widget.autofocus,
      onChanged: widget.onChanged,
      onFieldSubmitted: widget.onSubmitted,
      validator: widget.validator,
      autovalidateMode: widget.autovalidateMode,
      onSaved: widget.onSaved,
      enabled: widget.enabled,
      readOnly: widget.readOnly,
      obscureText: _obscureText,
      enableSuggestions: !widget.isPassword,
      autocorrect: !widget.isPassword,
      maxLines: widget.isPassword ? 1 : widget.maxLines,
      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,
      style: theme.textTheme.bodyLarge?.copyWith(
        color: textColor,
      ),
      decoration: InputDecoration(
        labelText: widget.label,
        hintText: widget.hintText,
        errorText: hasExplicitError ? widget.errorText : null,
        hintStyle: theme.textTheme.bodyMedium?.copyWith(
          color: KeyNestTokens.textTertiaryFor(isDark),
        ),
        labelStyle: theme.textTheme.bodyMedium?.copyWith(
          color: secondary,
        ),
        prefixIcon: widget.leadingIcon != null
            ? Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: IconTheme(
                  data: IconThemeData(
                    color: secondary,
                    size: 20.0,
                  ),
                  child: widget.leadingIcon!,
                ),
              )
            : null,
        prefixIconConstraints: const BoxConstraints(minWidth: 44.0),
        suffixIcon: effectiveTrailing != null
            ? Padding(
                padding: const EdgeInsets.only(right: 6.0),
                child: effectiveTrailing,
              )
            : null,
        suffixIconConstraints: const BoxConstraints(minWidth: 44.0),
      ),
    );
  }
}

/// Search field with standard search iconography and instant clear action.
class KeyNestSearchTextField extends StatelessWidget {
  const KeyNestSearchTextField({
    super.key,
    this.controller,
    this.onChanged,
    this.hintText,
    this.autofocus = false,
  });

  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;

  /// "Search..." unless set.
  final String? hintText;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    return KeyNestTextField(
      controller: controller,
      onChanged: onChanged,
      hintText: hintText ?? context.loc.textFieldSearchHint,
      autofocus: autofocus,
      leadingIcon: const Icon(KeyNestSymbols.search),
      showClearButton: true,
      textInputAction: TextInputAction.search,
    );
  }
}
