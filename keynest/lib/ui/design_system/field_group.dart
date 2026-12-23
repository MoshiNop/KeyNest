import 'package:flutter/material.dart';
import 'package:keynest/ui/design_system/design_tokens.dart';
import 'package:keynest/ui/design_system/list_row.dart';
import 'package:keynest/ui/design_system/motion.dart';
import 'package:keynest/ui/design_system/shapes.dart';
import 'package:keynest/ui/design_system/symbols.dart';
import 'package:keynest/utils/platform.dart';

/// Related fields, stacked as segments with rounded outer corners.
class KeyNestFieldGroup extends StatelessWidget {
  const KeyNestFieldGroup({
    super.key,
    required this.children,
    this.title,
    this.trailing,
    this.margin = const EdgeInsets.only(bottom: 16),
  });

  final List<Widget> children;
  final String? title;
  final Widget? trailing;
  final EdgeInsetsGeometry margin;

  @override
  Widget build(BuildContext context) {
    if (children.isEmpty) {
      return const SizedBox.shrink();
    }
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: margin,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (title != null) KeyNestSectionLabel(title!, trailing: trailing),
          for (var i = 0; i < children.length; i++)
            Padding(
              padding: EdgeInsets.only(
                top: i == 0 ? 0 : KeyNestTokens.segmentGap,
              ),
              child: _Segment(
                color: KeyNestTokens.segment(isDark),
                radius: KeyNestSegment.of(i, children.length).radius(),
                child: children[i],
              ),
            ),
        ],
      ),
    );
  }
}

/// Surface of one row. While text in it is being edited it is outlined and
/// rounds off, so the eye finds the active field at once.
class _Segment extends StatefulWidget {
  const _Segment({
    required this.color,
    required this.radius,
    required this.child,
  });

  final Color color;
  final BorderRadius radius;
  final Widget child;

  @override
  State<_Segment> createState() => _SegmentState();
}

class _SegmentState extends State<_Segment> {
  bool _isEditing = false;

  void _onFocusChange(bool hasFocus) {
    final focused = FocusManager.instance.primaryFocus?.context;
    final isEditing =
        hasFocus &&
        focused != null &&
        focused.findAncestorWidgetOfExactType<EditableText>() != null;
    if (isEditing != _isEditing) {
      setState(() => _isEditing = isEditing);
    }
  }

  @override
  Widget build(BuildContext context) => Focus(
    canRequestFocus: false,
    skipTraversal: true,
    includeSemantics: false,
    onFocusChange: _onFocusChange,
    child: AnimatedContainer(
      duration: KeyNestMotion.duration(context, KeyNestMotion.spatialFast),
      curve: Curves.easeOutCubic,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: widget.color,
        borderRadius: _isEditing
            ? BorderRadius.circular(KeyNestTokens.radiusCompact)
            : widget.radius,
      ),
      foregroundDecoration: BoxDecoration(
        borderRadius: _isEditing
            ? BorderRadius.circular(KeyNestTokens.radiusCompact)
            : widget.radius,
        border: Border.all(
          width: 1.6,
          color: Theme.of(
            context,
          ).colorScheme.primary.withValues(alpha: _isEditing ? 1 : 0),
        ),
      ),
      child: Material(type: MaterialType.transparency, child: widget.child),
    ),
  );
}

/// Icon in front of a field.
class KeyNestFieldGlyph extends StatelessWidget {
  const KeyNestFieldGlyph(this.icon, {super.key});

  final IconData icon;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.only(end: 16),
    child: Icon(
      icon,
      size: 21,
      color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.85),
    ),
  );
}

/// Icon for a field, by its name.
IconData keyNestFieldIcon(String label) {
  final name = label.toLowerCase();
  bool has(String pattern) => RegExp(pattern).hasMatch(name);
  if (has(r'e-?mail')) {
    return KeyNestSymbols.alternateEmail;
  }
  if (has(r'one[- ]time|totp|2fa|authenticator')) {
    return KeyNestSymbols.timer;
  }
  if (has(r'\bpin\b|security code|cvv|cvc')) {
    return KeyNestSymbols.pin;
  }
  if (has('passw|secret|private key|api key|token')) {
    return KeyNestSymbols.key;
  }
  if (has('website|url|domain|server|host')) {
    return KeyNestSymbols.language;
  }
  if (has('phone|mobile')) {
    return KeyNestSymbols.call;
  }
  if (has('expir|date|birth|issued|valid')) {
    return KeyNestSymbols.event;
  }
  if (has('address|city|country|nationality|place')) {
    return KeyNestSymbols.place;
  }
  if (has('card number|card type|account number|iban')) {
    return KeyNestSymbols.creditCard;
  }
  if (has('bank')) {
    return KeyNestSymbols.accountBalance;
  }
  if (has('network|ssid|wi-?fi')) {
    return KeyNestSymbols.contactless;
  }
  if (has('number|licen|passport|serial|\\bid\\b')) {
    return KeyNestSymbols.badge;
  }
  if (has('user|name|holder|owner|login')) {
    return KeyNestSymbols.person;
  }
  if (has('note')) {
    return KeyNestSymbols.notes;
  }
  if (has('tag')) {
    return KeyNestSymbols.sell;
  }
  if (has('category')) {
    return KeyNestSymbols.category;
  }
  if (has('title')) {
    return KeyNestSymbols.title;
  }
  return KeyNestSymbols.shortText;
}

/// Text input that sits inside a [KeyNestFieldRow] without a box of its own.
InputDecoration keyNestInlineInput(String hint) => InputDecoration(
  hintText: hint,
  isDense: true,
  filled: false,
  border: InputBorder.none,
  enabledBorder: InputBorder.none,
  focusedBorder: InputBorder.none,
  errorBorder: InputBorder.none,
  focusedErrorBorder: InputBorder.none,
  contentPadding: EdgeInsets.zero,
);

class KeyNestSectionLabel extends StatelessWidget {
  const KeyNestSectionLabel(this.text, {super.key, this.trailing});

  final String text;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.fromLTRB(6, 6, 2, 10),
      child: Row(
        children: [
          Expanded(
            child: Text(
              text,
              style: theme.textTheme.titleSmall?.copyWith(
                color: KeyNestTokens.primaryColorFor(isDark),
              ),
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

/// Label above value. The whole row is the copy target; the copy affordance
/// shows on hover so resting state stays clean.
class KeyNestFieldRow extends StatefulWidget {
  const KeyNestFieldRow({
    super.key,
    this.label,
    this.icon,
    required this.value,
    this.actions = const [],
    this.onTap,
    this.showCopyHint = true,
  });

  /// Omitted when the group title already names the field.
  final String? label;

  /// Shown before the field, to find it without reading the labels.
  final IconData? icon;
  final Widget value;
  final List<Widget> actions;
  final VoidCallback? onTap;
  final bool showCopyHint;

  @override
  State<KeyNestFieldRow> createState() => _KeyNestFieldRowState();
}

class _KeyNestFieldRowState extends State<KeyNestFieldRow> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isDesktop = KeyNestPlatform.isDesktopOrWeb;
    final canCopy = widget.onTap != null && widget.showCopyHint;

    return InkWell(
      onTap: widget.onTap,
      onHover: canCopy ? (value) => setState(() => _hovered = value) : null,
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: isDesktop ? 62 : 70),
        child: Padding(
          padding: EdgeInsets.fromLTRB(18, isDesktop ? 10 : 12, 10, isDesktop ? 11 : 13),
          child: Row(
            children: [
              if (widget.icon != null) KeyNestFieldGlyph(widget.icon!),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (widget.label != null) ...[
                      Text(
                        widget.label!,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: KeyNestTokens.textSecondaryFor(isDark),
                        ),
                      ),
                      const SizedBox(height: 2),
                    ],
                    DefaultTextStyle.merge(
                      style: theme.textTheme.bodyLarge!.copyWith(
                        color: KeyNestTokens.textPrimaryFor(isDark),
                      ),
                      child: widget.value,
                    ),
                  ],
                ),
              ),
              if (canCopy)
                Visibility.maintain(
                  visible: _hovered || !isDesktop,
                  child: KeyNestRowAction(
                    icon: KeyNestSymbols.contentCopy,
                    tooltip: 'Copy',
                    onPressed: widget.onTap,
                  ),
                ),
              ...widget.actions,
            ],
          ),
        ),
      ),
    );
  }
}

/// Renders a revealed secret with digits and symbols in distinct colors, so
/// that look-alikes such as O/0 and l/1 can be told apart.
class KeyNestSecretText extends StatelessWidget {
  const KeyNestSecretText(this.value, {super.key, this.maxLines = 4});

  final String value;
  final int? maxLines;

  static const _fontFamily = 'JetBrainsMono';

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final digit = isDark ? const Color(0xFF95A6FF) : const Color(0xFF3A49E8);
    final symbol = isDark ? const Color(0xFFFFB59B) : const Color(0xFFA73907);
    final spans = <TextSpan>[];
    final buffer = StringBuffer();
    Color? current;
    void flush() {
      if (buffer.isNotEmpty) {
        spans.add(
          TextSpan(
            text: buffer.toString(),
            style: current == null ? null : TextStyle(color: current),
          ),
        );
        buffer.clear();
      }
    }

    for (final rune in value.runes) {
      final isDigit = rune >= 0x30 && rune <= 0x39;
      final isAsciiSymbol =
          rune > 0x20 &&
          rune < 0x7F &&
          !isDigit &&
          !(rune >= 0x41 && rune <= 0x5A) &&
          !(rune >= 0x61 && rune <= 0x7A);
      final color = isDigit ? digit : (isAsciiSymbol ? symbol : null);
      if (color != current) {
        flush();
        current = color;
      }
      buffer.writeCharCode(rune);
    }
    flush();
    return Text.rich(
      TextSpan(children: spans),
      semanticsLabel: value,
      maxLines: maxLines,
      overflow: maxLines == null ? null : TextOverflow.ellipsis,
      style: const TextStyle(
        fontFamily: _fontFamily,
        fontSize: 14,
        letterSpacing: 0.2,
      ),
    );
  }
}
