import 'package:flutter/material.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/utils/platform.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    this.child,
    this.onPressed,
    this.icon,
    this.large = true,
  });

  final Widget? child;
  final VoidCallback? onPressed;
  final Widget? icon;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final childWidget = icon == null
        ? Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: child,
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              IconTheme.merge(
                data: const IconThemeData(size: 20),
                child: icon!,
              ),
              const SizedBox(width: 8.0),
              if (child != null) Flexible(child: child!),
            ],
          );

    // Compact density on the desktop takes 8 px off again.
    final height = KeyNestPlatform.isDesktopOrWeb
        ? (large ? 48.0 : 42.0)
        : (large
              ? KeyNestTokens.buttonHeightLarge
              : KeyNestTokens.buttonHeightNormal);
    return KeyNestPressScale(
      onTap: onPressed,
      enabled: onPressed != null,
      animateOnly: true,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          foregroundColor: theme.colorScheme.onPrimary,
          backgroundColor: theme.colorScheme.primary,
          elevation: 0,
          minimumSize: Size(0, height),
          padding: const EdgeInsets.symmetric(horizontal: 20),
        ),
        onPressed: onPressed,
        child: childWidget,
      ),
    );
  }
}
