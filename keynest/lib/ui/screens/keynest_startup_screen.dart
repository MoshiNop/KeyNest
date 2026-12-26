import 'package:flutter/material.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/utils/constants.dart';

/// Shown while a vault is unlocked before the app itself can start.
///
/// Continues the launch screen of the system. The loader only appears when it
/// takes longer than a moment.
class KeyNestStartupScreen extends StatelessWidget {
  const KeyNestStartupScreen({super.key, this.themeMode});

  final ThemeMode? themeMode;

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: AppConstants.keyNest,
    debugShowCheckedModeBanner: false,
    theme: keyNestLightTheme,
    darkTheme: keyNestDarkTheme,
    themeMode: themeMode,
    // A builder without routes: there is no navigator that could react to the
    // route the app was launched with. The app does that.
    builder: (context, _) => Scaffold(
      body: Center(
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: const Duration(milliseconds: 600),
          curve: const Interval(0.5, 1),
          builder: (context, opacity, child) =>
              Opacity(opacity: opacity, child: child),
          child: const KeyNestLoader(size: 56),
        ),
      ),
    ),
  );
}
