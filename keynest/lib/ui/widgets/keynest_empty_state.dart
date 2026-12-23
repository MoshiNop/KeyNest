import 'package:flutter/material.dart';
import 'package:keynest/ui/design_system/design_tokens.dart';
import 'package:keynest/ui/design_system/shapes.dart';
import 'package:keynest/ui/design_system/symbols.dart';
import 'package:keynest/utils/platform.dart';

enum EmptyStateType {
  secrets,
  records,
  cards,
  notes,
  twoFactor,
}

class KeyNestEmptyState extends StatelessWidget {
  const KeyNestEmptyState({
    super.key,
    required this.type,
    this.title,
    this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  static Widget secrets({VoidCallback? onAdd}) => KeyNestEmptyState(
    type: EmptyStateType.secrets,
    actionLabel: 'Add Password',
    onAction: onAdd,
  );

  static Widget records({VoidCallback? onAdd}) => KeyNestEmptyState(
    type: EmptyStateType.records,
    actionLabel: 'Add record',
    onAction: onAdd,
  );

  static Widget cards({VoidCallback? onAdd}) => KeyNestEmptyState(
    type: EmptyStateType.cards,
    actionLabel: 'Add card',
    onAction: onAdd,
  );

  static Widget notes({VoidCallback? onAdd}) => KeyNestEmptyState(
    type: EmptyStateType.notes,
    actionLabel: 'Add note',
    onAction: onAdd,
  );

  static Widget twoFactor({VoidCallback? onAdd}) => KeyNestEmptyState(
    type: EmptyStateType.twoFactor,
    actionLabel: 'Add 2FA account',
    onAction: onAdd,
  );

  final EmptyStateType type;
  final String? title;
  final String? subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final isDesktop = KeyNestPlatform.isDesktopOrWeb;
    final icon = switch (type) {
      EmptyStateType.secrets => KeyNestSymbols.lock,
      EmptyStateType.records => KeyNestSymbols.badge,
      EmptyStateType.cards => KeyNestSymbols.creditCard,
      EmptyStateType.notes => KeyNestSymbols.stickyNote2,
      EmptyStateType.twoFactor => KeyNestSymbols.shield,
    };

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 320),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              KeyNestShapeIcon(
                icon: icon,
                hue: KeyNestHue.forTab(type.index),
                shape: KeyNestShape.forTab(type.index),
                size: isDesktop ? 84 : 112,
              ),
              SizedBox(height: isDesktop ? 18 : 24),
              Text(
                title ?? (isDesktop ? _desktopTitle : _getDefaultTitle()),
                style: isDesktop
                    ? theme.textTheme.titleLarge
                    : theme.textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: isDesktop ? 4 : 8),
              Text(
                subtitle ??
                    (isDesktop
                        ? 'Items will appear here once added'
                        : _getDefaultSubtitle()),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: KeyNestTokens.textSecondaryFor(isDark),
                ),
                textAlign: TextAlign.center,
              ),
              // Desktop has "New item" in the toolbar right above.
              if (!isDesktop && actionLabel != null && onAction != null) ...[
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: onAction,
                  icon: const Icon(KeyNestSymbols.add, size: 20),
                  label: Text(actionLabel!),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  String get _desktopTitle => switch (type) {
    EmptyStateType.secrets => 'No items',
    EmptyStateType.records => 'No records',
    EmptyStateType.cards => 'No cards',
    EmptyStateType.notes => 'No notes',
    EmptyStateType.twoFactor => 'No 2FA accounts',
  };

  String _getDefaultTitle() {
    switch (type) {
      case EmptyStateType.secrets:
        return 'Your vault is empty';
      case EmptyStateType.records:
        return 'No records yet';
      case EmptyStateType.cards:
        return 'Your wallet, secured';
      case EmptyStateType.notes:
        return 'A safe place for your notes';
      case EmptyStateType.twoFactor:
        return 'No 2FA accounts yet';
    }
  }

  String _getDefaultSubtitle() => switch (type) {
    EmptyStateType.secrets => 'Save a password and it will show up here.',
    EmptyStateType.records =>
      'Passports, licences, bank accounts and memberships.',
    EmptyStateType.cards => 'Save a credit or debit card to use at checkout.',
    EmptyStateType.notes => 'Recovery codes, door codes, anything private.',
    EmptyStateType.twoFactor =>
      'Scan a QR code or enter a key to get sign-in codes here.',
  };
}
