import 'package:flutter/material.dart';
import 'package:keynest/bloc/analytics.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/design_system/design_tokens.dart';
import 'package:keynest/ui/screens/keynest_vault_manager_screen.dart';
import 'package:keynest/ui/screens/locked_screen.dart';
import 'package:keynest/ui/screens/preferences.dart';
import 'package:provider/provider.dart';

class KeyNestHeader extends StatelessWidget {
  const KeyNestHeader({
    super.key,
    required this.title,
    this.avatarEmoji,
    this.icon,
    this.iconColor,
    this.iconBgColor,
    this.onAdd,
  });

  final String title;
  final String? avatarEmoji;
  final IconData? icon;
  final Color? iconColor;
  final Color? iconBgColor;
  final VoidCallback? onAdd;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return SizedBox(
      height: 68,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 10, 0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Title & Subtitle with fixed consistent height & smooth crossfade
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 30,
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      reverseDuration: const Duration(milliseconds: 150),
                      switchInCurve: KeyNestTokens.fastOutSlowIn,
                      switchOutCurve: Curves.easeInCubic,
                      layoutBuilder: (currentChild, previousChildren) => Stack(
                        alignment: Alignment.centerLeft,
                        children: <Widget>[
                          ...previousChildren,
                          ?currentChild,
                        ],
                      ),
                      transitionBuilder: (child, animation) {
                        return SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(0.0, 0.25),
                            end: Offset.zero,
                          ).animate(animation),
                          child: FadeTransition(
                            opacity: animation,
                            child: child,
                          ),
                        );
                      },
                      child: FittedBox(
                        key: ValueKey(title),
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          title,
                          maxLines: 1,
                          softWrap: false,
                          style: theme.textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            fontSize: 24,
                            color: isDark
                                ? KeyNestPalette.textPrimaryDark
                                : KeyNestPalette.textPrimaryLight,
                            letterSpacing: -0.5,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            if (onAdd != null) ...[
              _HeaderIconButton(
                icon: Icons.add_rounded,
                tooltip: 'Add item',
                onPressed: onAdd!,
              ),
            ],
            // Action Buttons: Lock & Settings
            _HeaderIconButton(
              icon: Icons.lock_outline_rounded,
              tooltip: 'Lock Vault',
              onPressed: () {
                context.read<Analytics>().events.trackActionPressed(
                  action: 'lockFiles',
                );
                context.read<KdbxBloc>().closeAllFiles(clearQuickUnlock: false);
                Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(
                  LockedScreen.route(),
                  (_) => false,
                );
              },
            ),
            _HeaderIconButton(
              icon: Icons.folder_outlined,
              tooltip: 'Folders & Groups',
              onPressed: () {
                Navigator.of(context).push(
                  KeyNestVaultManagerScreen.route(),
                );
              },
            ),
            _HeaderIconButton(
              icon: Icons.settings_outlined,
              tooltip: 'Settings',
              onPressed: () {
                Navigator.of(context).push(PreferencesScreen.route());
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _HeaderIconButton extends StatelessWidget {
  const _HeaderIconButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) =>
      IconButton(icon: Icon(icon, size: 23), tooltip: tooltip, onPressed: onPressed);
}
