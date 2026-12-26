import 'package:flutter/material.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/ui/design_system/placeholder.dart';
import 'package:keynest/ui/design_system/shapes.dart';
import 'package:keynest/ui/design_system/symbols.dart';
import 'package:keynest/utils/loc.dart';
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
    onAction: onAdd,
  );

  static Widget records({VoidCallback? onAdd}) => KeyNestEmptyState(
    type: EmptyStateType.records,
    onAction: onAdd,
  );

  static Widget cards({VoidCallback? onAdd}) => KeyNestEmptyState(
    type: EmptyStateType.cards,
    onAction: onAdd,
  );

  static Widget notes({VoidCallback? onAdd}) => KeyNestEmptyState(
    type: EmptyStateType.notes,
    onAction: onAdd,
  );

  static Widget twoFactor({VoidCallback? onAdd}) => KeyNestEmptyState(
    type: EmptyStateType.twoFactor,
    onAction: onAdd,
  );

  final EmptyStateType type;
  final String? title;
  final String? subtitle;

  /// By default a text that fits the [type].
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final isDesktop = KeyNestPlatform.isDesktopOrWeb;
    final icon = switch (type) {
      EmptyStateType.secrets => KeyNestSymbols.lock,
      EmptyStateType.records => KeyNestSymbols.badge,
      EmptyStateType.cards => KeyNestSymbols.creditCard,
      EmptyStateType.notes => KeyNestSymbols.stickyNote2,
      EmptyStateType.twoFactor => KeyNestSymbols.shield,
    };

    return KeyNestPlaceholder(
      icon: icon,
      hue: KeyNestHue.forTab(type.index),
      shape: KeyNestShape.forTab(type.index),
      title: title ?? (isDesktop ? _desktopTitle(loc) : _getDefaultTitle(loc)),
      message:
          subtitle ??
          (isDesktop
              ? loc.emptyStateDesktopSubtitle
              : _getDefaultSubtitle(loc)),
      // Desktop has "New item" in the toolbar right above.
      action: !isDesktop && onAction != null
          ? FilledButton.tonalIcon(
              style: KeyNestPlaceholder.actionStyle(context),
              onPressed: onAction,
              icon: const Icon(KeyNestSymbols.add, size: 20),
              label: Text(actionLabel ?? _defaultActionLabel(loc)),
            )
          : null,
    );
  }

  String _defaultActionLabel(AppLocalizations loc) => switch (type) {
    EmptyStateType.secrets => loc.emptyStateAddPassword,
    EmptyStateType.records => loc.emptyStateAddRecord,
    EmptyStateType.cards => loc.emptyStateAddCard,
    EmptyStateType.notes => loc.emptyStateAddNote,
    EmptyStateType.twoFactor => loc.emptyStateAdd2fa,
  };

  String _desktopTitle(AppLocalizations loc) => switch (type) {
    EmptyStateType.secrets => loc.emptyStateNoItems,
    EmptyStateType.records => loc.emptyStateNoRecords,
    EmptyStateType.cards => loc.emptyStateNoCards,
    EmptyStateType.notes => loc.emptyStateNoNotes,
    EmptyStateType.twoFactor => loc.emptyStateNo2fa,
  };

  String _getDefaultTitle(AppLocalizations loc) {
    switch (type) {
      case EmptyStateType.secrets:
        return loc.emptyStateItemsTitle;
      case EmptyStateType.records:
        return loc.emptyStateRecordsTitle;
      case EmptyStateType.cards:
        return loc.emptyStateCardsTitle;
      case EmptyStateType.notes:
        return loc.emptyStateNotesTitle;
      case EmptyStateType.twoFactor:
        return loc.emptyState2faTitle;
    }
  }

  String _getDefaultSubtitle(AppLocalizations loc) => switch (type) {
    EmptyStateType.secrets => loc.emptyStateItemsSubtitle,
    EmptyStateType.records => loc.emptyStateRecordsSubtitle,
    EmptyStateType.cards => loc.emptyStateCardsSubtitle,
    EmptyStateType.notes => loc.emptyStateNotesSubtitle,
    EmptyStateType.twoFactor => loc.emptyState2faSubtitle,
  };
}
