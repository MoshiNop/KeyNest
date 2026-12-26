import 'package:flutter/material.dart';
import 'package:keynest/bloc/analytics.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/create_file.dart';
import 'package:keynest/ui/screens/select_file_screen.dart';
import 'package:keynest/ui/widgets/keynest_settings_tile.dart';
import 'package:keynest/utils/loc.dart';
import 'package:keynest/utils/platform.dart';
import 'package:provider/provider.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  static const _splitBreakpoint = 840.0;

  static MaterialPageRoute<void> route() => MaterialPageRoute(
    settings: const RouteSettings(name: '/onboarding'),
    builder: (context) => const OnboardingScreen(),
  );

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isDesktop = KeyNestPlatform.isDesktopOrWeb;

    return Scaffold(
      backgroundColor: isDark
          ? KeyNestTokens.darkBackground
          : KeyNestTokens.lightBackground,
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (isDesktop && constraints.maxWidth >= _splitBreakpoint) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  flex: 5,
                  child: ColoredBox(
                    color: KeyNestTokens.sidebar(isDark),
                    child: const _Centered(
                      maxWidth: 360,
                      child: _Intro(isCentered: false),
                    ),
                  ),
                ),
                const Expanded(
                  flex: 6,
                  child: _Centered(maxWidth: 420, child: _Actions()),
                ),
              ],
            );
          }
          if (isDesktop) {
            return const _Centered(
              maxWidth: 420,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _Intro(isCentered: true),
                  SizedBox(height: 40),
                  _Actions(),
                ],
              ),
            );
          }
          return const _PhonePage();
        },
      ),
    );
  }
}

/// The introduction in the free space, the choices within reach of the thumb.
class _PhonePage extends StatelessWidget {
  const _PhonePage();

  @override
  Widget build(BuildContext context) => SafeArea(
    child: LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Center(
            heightFactor: 1,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: 480,
                minHeight: constraints.maxHeight,
              ),
              child: const Padding(
                padding: EdgeInsets.fromLTRB(16, 24, 16, 16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox.shrink(),
                    Padding(
                      padding: EdgeInsets.fromLTRB(16, 0, 16, 32),
                      child: _Intro(isCentered: true),
                    ),
                    _Actions(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

class _Centered extends StatelessWidget {
  const _Centered({required this.maxWidth, required this.child});

  final double maxWidth;
  final Widget child;

  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    ),
  );
}

class _Intro extends StatelessWidget {
  const _Intro({required this.isCentered});

  final bool isCentered;

  static List<(IconData, String)> _facts(AppLocalizations loc) => [
    (KeyNestSymbols.lock, 'AES-256 & Argon2'),
    (KeyNestSymbols.cloudOff, loc.onboardingFactOffline),
    (KeyNestSymbols.description, loc.onboardingFactStandard),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final secondary = KeyNestTokens.textSecondaryFor(
      theme.brightness == Brightness.dark,
    );
    final loc = context.loc;
    final textAlign = isCentered ? TextAlign.center : TextAlign.start;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: isCentered
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        KeyNestEntrance(
          child: Image.asset(
            'assets/images/logo_icon.png',
            width: 88,
            height: 88,
            filterQuality: FilterQuality.medium,
          ),
        ),
        const SizedBox(height: 28),
        Text(
          loc.onboardingWelcome,
          textAlign: textAlign,
          style: isCentered
              ? theme.textTheme.headlineLarge
              : theme.textTheme.displaySmall,
        ),
        const SizedBox(height: 12),
        Text(
          loc.onboardingIntro,
          textAlign: textAlign,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: secondary,
            height: 1.5,
          ),
        ),
        if (!isCentered) ...[
          const SizedBox(height: 32),
          for (final (icon, label) in _facts(loc))
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Row(
                children: [
                  Icon(icon, size: 20, color: theme.colorScheme.primary),
                  const SizedBox(width: 12),
                  Flexible(
                    child: Text(label, style: theme.textTheme.bodyMedium),
                  ),
                ],
              ),
            ),
        ],
      ],
    );
  }
}

class _Actions extends StatelessWidget {
  const _Actions();

  void _createVault(BuildContext context) {
    Navigator.of(context).push(CreateFile.route());
    context.read<Analytics>().events.trackOnboardingNew();
  }

  void _openVault(BuildContext context) {
    SelectFileScreen.navigate(context, skipQuickUnlock: true);
    context.read<Analytics>().events.trackOnboardingExisting();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDesktop = KeyNestPlatform.isDesktopOrWeb;
    final loc = context.loc;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        KeyNestFieldGroup(
          title: loc.onboardingSetupHeader,
          margin: const EdgeInsets.only(bottom: 16),
          children: [
            KeyNestSettingsTile(
              icon: KeyNestSymbols.add,
              iconColor: theme.colorScheme.onPrimary,
              iconBgColor: theme.colorScheme.primary,
              title: isDesktop ? loc.onboardingCreateVault : loc.createNewFile,
              subtitle: isDesktop
                  ? loc.onboardingCreateSubtitleComputer
                  : loc.onboardingCreateSubtitleDevice,
              onTap: () => _createVault(context),
            ),
            KeyNestSettingsTile(
              icon: KeyNestSymbols.folderOpen,
              title: loc.onboardingOpenVault,
              subtitle: loc.onboardingOpenVaultSubtitle,
              onTap: () => _openVault(context),
            ),
          ],
        ),
        Text(
          loc.onboardingCompatibility,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall?.copyWith(
            color: KeyNestTokens.textSecondaryFor(
              theme.brightness == Brightness.dark,
            ),
          ),
        ),
      ],
    );
  }
}
