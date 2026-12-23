import 'package:flutter/material.dart';
import 'package:keynest/ui/design_system/design_tokens.dart';
import 'package:keynest/ui/design_system/shapes.dart';

/// Colors of a button that deletes or discards. Shape, size and text come from
/// the theme, as for every other button.
final ButtonStyle keyNestDangerButton = ButtonStyle(
  backgroundColor: WidgetStateProperty.resolveWith(
    (states) =>
        states.contains(WidgetState.disabled) ? null : KeyNestTokens.lightError,
  ),
  foregroundColor: WidgetStateProperty.resolveWith(
    (states) => states.contains(WidgetState.disabled) ? null : Colors.white,
  ),
);

/// Keeps the main button in its own color while what it started is running,
/// although it cannot be pressed. Goes with a [KeyNestButtonLoader].
ButtonStyle keyNestBusyButton(BuildContext context) {
  final colors = Theme.of(context).colorScheme;
  return ButtonStyle(
    backgroundColor: WidgetStatePropertyAll(colors.primary),
    foregroundColor: WidgetStatePropertyAll(colors.onPrimary),
  );
}

/// Loader in the text color of the button around it, as tall as its icon.
class KeyNestButtonLoader extends StatelessWidget {
  const KeyNestButtonLoader({super.key});

  @override
  Widget build(BuildContext context) =>
      KeyNestLoader(size: 18, color: DefaultTextStyle.of(context).style.color);
}
