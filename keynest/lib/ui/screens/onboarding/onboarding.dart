import 'package:flutter/material.dart';
import 'package:keynest/bloc/analytics.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/create_file.dart';
import 'package:keynest/ui/screens/select_file_screen.dart';
import 'package:keynest/ui/widgets/keynest_settings_tile.dart';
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
          return const SafeArea(
            child: _Centered(
              maxWidth: 420,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _Intro(isCentered: true),
                  SizedBox(height: 32),
                  _Actions(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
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

  static const _facts = [
    (Icons.lock_outline_rounded, 'AES-256 & Argon2'),
    (Icons.cloud_off_rounded, '100% Offline & Private'),
    (Icons.description_outlined, 'Open KDBX 4.0 Standard'),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final secondary = KeyNestTokens.textSecondaryFor(
      theme.brightness == Brightness.dark,
    );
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
        const SizedBox(height: 20),
        Text(
          'Welcome to KeyNest',
          textAlign: textAlign,
          style: theme.textTheme.headlineMedium,
        ),
        const SizedBox(height: 8),
        Text(
          'A local-first password manager for KeePass vaults. Your data stays in a file you control.',
          textAlign: textAlign,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: secondary,
            height: 1.45,
          ),
        ),
        if (!isCentered) ...[
          const SizedBox(height: 28),
          for (final (icon, label) in _facts)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  Icon(icon, size: 18, color: secondary),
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
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        KeyNestFieldGroup(
          title: 'Set up your vault',
          margin: const EdgeInsets.only(bottom: 12),
          children: [
            KeyNestSettingsTile(
              icon: Icons.add_rounded,
              iconColor: theme.colorScheme.primary,
              title: isDesktop ? 'Create New Vault' : 'Create New File',
              subtitle: isDesktop
                  ? 'A new encrypted database on this computer'
                  : 'A new encrypted database on this device',
              onTap: () => _createVault(context),
            ),
            KeyNestSettingsTile(
              icon: Icons.folder_open_rounded,
              iconColor: theme.colorScheme.primary,
              title: 'Open Existing Vault',
              subtitle: 'A .kdbx file from this device or cloud storage',
              onTap: () => _openVault(context),
            ),
          ],
        ),
        Text(
          'Works with KeePass, KeePassXC and other KDBX 4.0 apps.',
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
