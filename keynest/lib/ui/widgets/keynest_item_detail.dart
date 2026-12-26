import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/services/security_service.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/password_list.dart' show EntryAvatar;
import 'package:keynest/ui/widgets/keynest_custom_field_sheet.dart';
import 'package:keynest/ui/widgets/keynest_password_history_sheet.dart';
import 'package:keynest/ui/widgets/keynest_totp_tile.dart';
import 'package:keynest/utils/item_type_helper.dart';
import 'package:keynest/utils/loc.dart';
import 'package:keynest/utils/platform.dart';
import 'package:provider/provider.dart';

/// Building blocks shared by the login, record, card and note detail pages.

/// Toolbar of a detail page. Shows where the item is stored; pressing the
/// location moves the item.
AppBar keyNestDetailAppBar({
  required BuildContext context,
  required KdbxEntry entry,
  required VoidCallback onBack,
  required VoidCallback onMove,
  required List<Widget> actions,
}) {
  final inPane = KeyNestShellScope.maybeOf(context)?.hasDetailPane ?? false;
  return AppBar(
    automaticallyImplyLeading: false,
    leading: inPane
        ? null
        : IconButton(
            icon: const Icon(KeyNestSymbols.arrowBack),
            tooltip: context.loc.commonBack,
            onPressed: onBack,
          ),
    titleSpacing: inPane ? 16 : 0,
    title: LayoutBuilder(
      // The actions can leave no room for it in a narrow pane.
      builder: (context, constraints) => constraints.maxWidth < 72
          ? const SizedBox.shrink()
          : Align(
              alignment: Alignment.centerLeft,
              child: _LocationButton(entry: entry, onPressed: onMove),
            ),
    ),
    actions: [
      KeyNestToolbarActions(
        maxWidthFactor: 0.8,
        children: [...actions, const SizedBox(width: 8)],
      ),
    ],
  );
}

/// Buttons at the end of a toolbar. They get smaller where long words or large
/// text would push them out of it.
class KeyNestToolbarActions extends StatelessWidget {
  const KeyNestToolbarActions({
    super.key,
    this.maxWidthFactor = 0.5,
    required this.children,
  });

  /// Largest part of the window width the buttons may take.
  final double maxWidthFactor;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: BoxConstraints(
      maxWidth: MediaQuery.sizeOf(context).width * maxWidthFactor,
    ),
    child: MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.6,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(mainAxisSize: MainAxisSize.min, children: children),
      ),
    ),
  );
}

class _LocationButton extends StatelessWidget {
  const _LocationButton({required this.entry, required this.onPressed});

  final KdbxEntry entry;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final folders = <String>[];
    KdbxGroup? group = entry.parent;
    while (group != null && group.parent != null) {
      folders.insert(0, group.name.get() ?? loc.commonFolder);
      group = group.parent;
    }
    final vault = KeyNestVaultScope.cleanVaultName(
      context.read<KdbxBloc>(),
      entry.file,
    );
    final color = KeyNestTokens.textSecondaryFor(isDark);
    return Tooltip(
      message: loc.itemDetailMoveToAnotherFolder,
      child: InkWell(
        borderRadius: BorderRadius.circular(KeyNestTokens.radiusPill),
        onTap: onPressed,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(KeyNestSymbols.folder, size: 18, color: color),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  [vault, ...folders].join(' / '),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium?.copyWith(color: color),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class KeyNestFavoriteAction extends StatelessWidget {
  const KeyNestFavoriteAction({
    super.key,
    required this.entry,
    required this.onChanged,
  });

  final KdbxEntry entry;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final isFavorite = KeyNestItemTypeHelper.isFavorite(entry);
    return IconButton(
      tooltip: isFavorite
          ? loc.itemDetailRemoveFavorite
          : loc.itemDetailAddFavorite,
      icon: Icon(
        isFavorite ? KeyNestSymbols.starFilled : KeyNestSymbols.star,
        color: isFavorite ? KeyNestTokens.favorite : null,
      ),
      onPressed: () async {
        await KeyNestItemTypeHelper.toggleFavorite(
          entry,
          context.read<KdbxBloc>(),
        );
        onChanged();
      },
    );
  }
}

/// Icon, title and kind of item at the top of a detail page.
class KeyNestDetailHeader extends StatelessWidget {
  const KeyNestDetailHeader({
    super.key,
    required this.entry,
    required this.title,
    required this.kind,
    this.actions = const [],
  });

  final KdbxEntry entry;
  final String title;
  final String kind;

  /// The things most often done with the item, within reach at the top.
  final List<KeyNestQuickAction> actions;

  static const double avatarSize = 64;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 8, 0, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              EntryAvatar(entry: entry, size: avatarSize),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.headlineMedium,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      kind,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: KeyNestTokens.textSecondaryFor(isDark),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (actions.isNotEmpty) ...[
            const SizedBox(height: 20),
            LayoutBuilder(
              builder: (context, constraints) {
                // Side by side with the label below the icon where the labels
                // would not fit on one line.
                final isNarrow =
                    constraints.maxWidth <
                    MediaQuery.textScalerOf(context).scale(178) *
                        actions.length;
                final row = Row(
                  crossAxisAlignment: isNarrow
                      ? CrossAxisAlignment.stretch
                      : CrossAxisAlignment.center,
                  children: [
                    for (final (i, action) in actions.indexed) ...[
                      if (i > 0) const SizedBox(width: 8),
                      if (isNarrow)
                        Expanded(child: _tile(context, action))
                      else
                        _button(action),
                    ],
                  ],
                );
                return isNarrow ? IntrinsicHeight(child: row) : row;
              },
            ),
          ],
        ],
      ),
    );
  }

  Widget _button(KeyNestQuickAction action) {
    final icon = Icon(action.icon, size: 18);
    final label = Text(action.label);
    const padding = EdgeInsets.fromLTRB(16, 0, 20, 0);
    return action.isPrimary
        ? FilledButton.icon(
            onPressed: action.onPressed,
            icon: icon,
            label: label,
            style: FilledButton.styleFrom(padding: padding),
          )
        : OutlinedButton.icon(
            onPressed: action.onPressed,
            icon: icon,
            label: label,
            style: OutlinedButton.styleFrom(padding: padding),
          );
  }

  Widget _tile(BuildContext context, KeyNestQuickAction action) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Semantics(
      button: true,
      child: Material(
        color: action.isPrimary
            ? KeyNestTokens.selection(isDark)
            : KeyNestTokens.segment(isDark),
        borderRadius: BorderRadius.circular(KeyNestTokens.radiusCard),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: action.onPressed,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  action.icon,
                  size: 22,
                  color: action.isPrimary
                      ? KeyNestTokens.onSelection(isDark)
                      : theme.colorScheme.primary,
                ),
                const SizedBox(height: 6),
                Text(
                  action.label,
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: action.isPrimary
                        ? KeyNestTokens.onSelection(isDark)
                        : KeyNestTokens.textPrimaryFor(isDark),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class KeyNestQuickAction {
  const KeyNestQuickAction({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.isPrimary = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;
  final bool isPrimary;
}

/// Scrolling, width-limited body of a detail page.
class KeyNestDetailBody extends StatelessWidget {
  const KeyNestDetailBody({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => ListView(
    padding: EdgeInsets.fromLTRB(
      KeyNestPlatform.isDesktopOrWeb ? 28 : 16,
      8,
      KeyNestPlatform.isDesktopOrWeb ? 28 : 16,
      40,
    ),
    children: [
      Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: KeyNestTokens.contentMaxWidth,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: children,
          ),
        ),
      ),
    ],
  );
}

/// One field. Pressing it copies the value.
class KeyNestDetailField extends StatelessWidget {
  const KeyNestDetailField({
    super.key,
    required this.label,
    required this.value,
    this.fieldKey,
    this.icon,
    this.displayValue,
    this.isMasked = false,
    this.onToggleMask,
    this.isSecret = false,
    this.isMonospace = false,
    this.maskLength = 12,
    this.onCopy,
    this.canCopy = true,
    this.actions = const [],
    this.maxLines = 4,
  });

  final String label;
  final String value;

  /// Name the value is stored under. Decides whether a copy is sensitive: the
  /// [label] is translated and says nothing about that. Same as [label] for
  /// fields named by the user.
  final String? fieldKey;

  /// Chosen by [fieldKey] if not set.
  final IconData? icon;

  /// Shown instead of [value], for example with digits grouped.
  final String? displayValue;
  final bool isMasked;
  final VoidCallback? onToggleMask;

  /// Colors digits and symbols once revealed.
  final bool isSecret;
  final bool isMonospace;
  final int maskLength;

  /// Overrides the default copy behavior.
  final VoidCallback? onCopy;
  final bool canCopy;
  final List<Widget> actions;
  final int? maxLines;

  void _copy(BuildContext context) {
    HapticFeedback.lightImpact();
    if (isMasked ||
        onToggleMask != null ||
        KeyNestItemTypeHelper.isSensitiveFieldKey(fieldKey ?? label)) {
      SecurityService.copySensitive(context, value, label: label);
    } else {
      SecurityService.copyNonSensitive(context, value, label: label);
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final shown = displayValue ?? value;
    final Widget content;
    if (isMasked) {
      content = displayValue == null
          ? KeyNestMask(length: maskLength)
          : Text(
              displayValue!,
              maxLines: 1,
              style: const TextStyle(
                fontFamily: KeyNestTheme.monoFontFamily,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.4,
              ),
            );
    } else if (isSecret) {
      content = KeyNestSecretText(shown, maxLines: maxLines);
    } else {
      content = Text(
        shown,
        maxLines: maxLines,
        overflow: maxLines == null ? null : TextOverflow.ellipsis,
        style: isMonospace
            ? const TextStyle(
                fontFamily: KeyNestTheme.monoFontFamily,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.4,
              )
            : null,
      );
    }
    return KeyNestFieldRow(
      label: label,
      icon: icon ?? keyNestFieldIcon(fieldKey ?? label),
      value: content,
      isTall: maxLines == null,
      onTap: !canCopy || value.isEmpty
          ? null
          : (onCopy ?? () => _copy(context)),
      actions: [
        if (onToggleMask != null)
          KeyNestRowAction(
            icon: isMasked
                ? KeyNestSymbols.visibility
                : KeyNestSymbols.visibilityOff,
            tooltip: isMasked
                ? loc.itemDetailShowValue
                : loc.itemDetailHideValue,
            onPressed: onToggleMask,
          ),
        ...actions,
      ],
    );
  }
}

/// Fields added by the user, each shown according to its kind.
class KeyNestCustomFieldsGroup extends StatelessWidget {
  const KeyNestCustomFieldsGroup({
    super.key,
    required this.entry,
    required this.fields,
    required this.isRevealed,
    required this.onToggle,
    this.title,
    this.masksByKind = true,
  });

  final KdbxEntry entry;
  final Iterable<MapEntry<KdbxKey, StringValue?>> fields;
  final bool Function(String key) isRevealed;
  final ValueChanged<String> onToggle;
  final String? title;

  /// Also masks PINs, hidden fields and authenticator keys that are stored
  /// without KDBX protection.
  final bool masksByKind;

  @override
  Widget build(BuildContext context) => KeyNestFieldGroup(
    title: title,
    children: [
      for (final field in fields)
        if (field.key.key != 'Tags')
          _field(context, field.key.key, field.value),
    ],
  );

  Widget _field(BuildContext context, String key, StringValue? stored) {
    final value = stored?.getText() ?? '';
    final isProtected = stored is ProtectedValue;
    final kind = KeyNestCustomFieldSheet.resolveFieldKind(
      entry,
      key,
      value: value,
      isProtected: isProtected,
    );
    final isMaskable =
        isProtected ||
        (masksByKind &&
            (kind == CustomFieldKind.hidden ||
                kind == CustomFieldKind.pin ||
                kind == CustomFieldKind.authenticator));
    final isMasked = isMaskable && !isRevealed(key);
    final toggle = isMaskable ? () => onToggle(key) : null;

    if (kind == CustomFieldKind.yesNo) {
      final loc = context.loc;
      final isOn = KeyNestCustomFieldSheet.isTruthy(value);
      return KeyNestDetailField(
        label: key,
        value: isOn ? loc.itemDetailYes : loc.itemDetailNo,
        icon: isOn ? KeyNestSymbols.toggleOn : KeyNestSymbols.toggleOff,
      );
    }
    if (kind == CustomFieldKind.authenticator) {
      return KeyNestTotpTile(
        entry: entry,
        secret: value,
        label: key,
        isMasked: isMasked,
        onToggleMask: toggle,
        isGrouped: true,
      );
    }
    return KeyNestDetailField(
      label: key,
      value: value,
      isMasked: isMasked,
      maskLength: kind == CustomFieldKind.pin ? 4 : 12,
      isSecret: isMaskable,
      onToggleMask: toggle,
    );
  }
}

/// Tags of [entry], from the custom field or the KDBX property.
List<String> keyNestTagsOf(KdbxEntry entry) {
  final custom = entry.getString(KdbxKey('Tags'))?.getText()?.trim();
  final raw = custom != null && custom.isNotEmpty
      ? custom
      : (entry.tags.get()?.trim() ?? '');
  return raw
      .split(RegExp(r'[;,]'))
      .map((t) => t.trim())
      .where((t) => t.isNotEmpty)
      .toList();
}

class KeyNestTagsRow extends StatelessWidget {
  const KeyNestTagsRow({super.key, required this.tags});

  final List<String> tags;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return KeyNestFieldRow(
      label: context.loc.itemDetailTags,
      icon: KeyNestSymbols.sell,
      value: Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final tag in tags)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: isDark
                      ? KeyNestTokens.darkSurfaceVariant
                      : KeyNestTokens.lightSurfaceVariant,
                  borderRadius: BorderRadius.circular(
                    KeyNestTokens.radiusCompact,
                  ),
                ),
                child: Text(tag, style: theme.textTheme.labelMedium),
              ),
          ],
        ),
      ),
    );
  }
}

class KeyNestAttachmentRow extends StatelessWidget {
  const KeyNestAttachmentRow({
    super.key,
    required this.name,
    required this.onTap,
    this.size,
  });

  final String name;
  final String? size;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Row(
          children: [
            const KeyNestFieldGlyph(KeyNestSymbols.description),
            Expanded(
              child: Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyLarge,
              ),
            ),
            if (size != null) ...[
              const SizedBox(width: 12),
              Text(
                size!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: KeyNestTokens.textSecondaryFor(isDark),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Dates and revision history at the end of a detail page.
class KeyNestDetailFooter extends StatelessWidget {
  const KeyNestDetailFooter({super.key, required this.entry});

  final KdbxEntry entry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final loc = context.loc;
    final modified = entry.times.lastModificationTime.get();
    final created = entry.times.creationTime.get();
    final style = theme.textTheme.bodySmall?.copyWith(
      color: KeyNestTokens.textTertiaryFor(isDark),
      height: 1.6,
    );
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 0, 0, 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (modified != null)
                  Text(
                    loc.itemDetailLastModified(
                      context.formatDateTime(modified),
                    ),
                    style: style,
                  ),
                if (created != null)
                  Text(
                    loc.itemDetailCreated(context.formatDateTime(created)),
                    style: style,
                  ),
              ],
            ),
          ),
          if (entry.history.isNotEmpty)
            TextButton(
              onPressed: () => KeyNestPasswordHistorySheet.show(context, entry),
              child: Text(loc.itemDetailViewHistory(entry.history.length)),
            ),
        ],
      ),
    );
  }
}
