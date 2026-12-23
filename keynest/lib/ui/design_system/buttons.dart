import 'package:flutter/material.dart';
import 'package:keynest/ui/design_system/design_tokens.dart';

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
