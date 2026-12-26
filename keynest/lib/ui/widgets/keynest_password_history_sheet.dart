import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/services/security_service.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/widgets/keynest_sheet_frame.dart';
import 'package:keynest/utils/item_type_helper.dart';
import 'package:keynest/utils/kdbx_history.dart';
import 'package:keynest/utils/loc.dart';
import 'package:provider/provider.dart';

class KeyNestPasswordHistorySheet extends StatefulWidget {
  const KeyNestPasswordHistorySheet({
    super.key,
    required this.entry,
    this.onRestore,
    this.kdbxBloc,
  });

  final KdbxEntry entry;
  final void Function(String restoredPassword)? onRestore;
  final KdbxBloc? kdbxBloc;

  static Future<void> show(
    BuildContext context,
    KdbxEntry entry, {
    void Function(String restoredPassword)? onRestore,
    KdbxBloc? kdbxBloc,
  }) {
    final bloc =
        kdbxBloc ?? (context.mounted ? context.read<KdbxBloc>() : null);
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => KeyNestPasswordHistorySheet(
        entry: entry,
        onRestore: onRestore,
        kdbxBloc: bloc,
      ),
    );
  }

  @override
  State<KeyNestPasswordHistorySheet> createState() =>
      _KeyNestPasswordHistorySheetState();
}

class _KeyNestPasswordHistorySheetState
    extends State<KeyNestPasswordHistorySheet> {
  final Set<int> _revealedIndices = {};
  bool _isRestoring = false;

  late final KeyNestItemType _type = KeyNestItemTypeHelper.getItemType(
    widget.entry,
  );

  /// What the revisions of this item are about.
  late final KdbxKey _field = _type == KeyNestItemType.note
      ? KdbxKey('Notes')
      : KdbxKeyCommon.PASSWORD;

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final historyList = widget.entry.history.reversed.toList();

    return DraggableScrollableSheet(
      initialChildSize: 0.65,
      minChildSize: 0.4,
      maxChildSize: 0.9,
      builder: (context, scrollController) {
        return Material(
          color: theme.scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(KeyNestTokens.radiusSheet),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              KeyNestSheetHeader(
                title: loc.passwordHistoryTitle(_type.name),
                onClose: () => Navigator.of(context).pop(),
              ),
              Expanded(
                child: historyList.isEmpty
                    ? Center(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(32),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const KeyNestShapeIcon(
                                icon: KeyNestSymbols.history,
                                shape: KeyNestShape.circle,
                              ),
                              const SizedBox(height: 20),
                              Text(
                                loc.passwordHistoryEmptyTitle(_type.name),
                                textAlign: TextAlign.center,
                                style: theme.textTheme.titleLarge,
                              ),
                              const SizedBox(height: 6),
                              Text(
                                loc.passwordHistoryEmptyBody,
                                textAlign: TextAlign.center,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: KeyNestTokens.textSecondaryFor(isDark),
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : ListView.builder(
                        controller: scrollController,
                        padding: EdgeInsets.fromLTRB(
                          16,
                          4,
                          16,
                          16 + MediaQuery.paddingOf(context).bottom,
                        ),
                        itemCount: historyList.length,
                        itemBuilder: (context, index) => Padding(
                          padding: const EdgeInsets.only(
                            bottom: KeyNestTokens.segmentGap,
                          ),
                          child: Material(
                            color: KeyNestTokens.segment(isDark),
                            borderRadius: KeyNestSegment.of(
                              index,
                              historyList.length,
                            ).radius(),
                            child: _revision(
                              context,
                              historyList[index],
                              index,
                              historyList.length - index,
                            ),
                          ),
                        ),
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _revision(
    BuildContext context,
    KdbxEntry revision,
    int index,
    int number,
  ) {
    final loc = context.loc;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final secondary = KeyNestTokens.textSecondaryFor(isDark);
    final value = revision.getString(_field)?.getText() ?? '';
    final changed = revision.times.lastModificationTime.get();
    final isRevealed = _revealedIndices.contains(index);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 8, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text.rich(
                      TextSpan(
                        text: changed != null
                            ? DateFormat(
                                'MMM d, yyyy • HH:mm',
                              ).format(changed.toLocal())
                            : loc.passwordHistoryUnknownDate,
                        children: [
                          TextSpan(
                            text: '   ${loc.passwordHistoryRevision(number)}',
                            style: TextStyle(
                              color: KeyNestTokens.textTertiaryFor(isDark),
                            ),
                          ),
                        ],
                      ),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: secondary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    DefaultTextStyle.merge(
                      style: theme.textTheme.bodyLarge,
                      child: !isRevealed
                          ? KeyNestMask(
                              length: value.isEmpty
                                  ? 6
                                  : value.length.clamp(6, 16),
                            )
                          : value.isEmpty
                          ? Text(loc.passwordHistoryEmptyValue)
                          : _type == KeyNestItemType.note
                          ? Text(value)
                          : KeyNestSecretText(value, maxLines: null),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              KeyNestRowAction(
                icon: isRevealed
                    ? KeyNestSymbols.visibilityOff
                    : KeyNestSymbols.visibility,
                tooltip: isRevealed
                    ? loc.passwordHistoryHide
                    : loc.passwordHistoryReveal,
                onPressed: () => setState(() {
                  if (!_revealedIndices.remove(index)) {
                    _revealedIndices.add(index);
                  }
                }),
              ),
              KeyNestRowAction(
                icon: KeyNestSymbols.contentCopy,
                tooltip: loc.commonCopy,
                onPressed: () {
                  HapticFeedback.lightImpact();
                  SecurityService.copySensitive(
                    context,
                    value,
                    label: loc.passwordHistoryCopiedLabel(_type.name),
                  );
                },
              ),
            ],
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Transform.translate(
              // The label lines up with the text above, not the button.
              offset: const Offset(-12, 0),
              child: TextButton.icon(
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                ),
                icon: const Icon(KeyNestSymbols.restore, size: 18),
                label: Text(loc.passwordHistoryRestoreAction(_type.name)),
                // Restoring nothing would only erase the current value.
                onPressed: _isRestoring || value.isEmpty
                    ? null
                    : () => _confirmRestore(value),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmRestore(String historicalPassword) async {
    final loc = context.loc;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(loc.passwordHistoryRestoreTitle(_type.name)),
        content: Text(loc.passwordHistoryRestoreConfirm(_type.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(loc.cancel),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(loc.commonRestore),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      setState(() => _isRestoring = true);
      final entry = widget.entry;
      final kdbxBloc = widget.kdbxBloc ?? context.read<KdbxBloc>();

      KdbxEntry? historyClone;
      if (entry.parent != null) {
        historyClone = keepCurrentRevision(entry);
      }
      // A card stores its number twice.
      final fields = [
        _field,
        if (_type == KeyNestItemType.card) KdbxKey('CardNumber'),
      ];
      final previous = {for (final f in fields) f: entry.getString(f)};
      final previousModTime = entry.times.lastModificationTime.get();

      final isProtected =
          _type != KeyNestItemType.note || previous[_field] is ProtectedValue;
      for (final field in fields) {
        entry.setString(
          field,
          isProtected
              ? ProtectedValue.fromString(historicalPassword)
              : PlainValue(historicalPassword),
        );
      }
      entry.times.lastModificationTime.set(DateTime.now().toUtc());

      try {
        await kdbxBloc.saveFile(entry.file);
        KeyNestItemTypeHelper.invalidateCache(entry);
        try {
          KeyNestVaultScope.instance.notifyScopeChanged();
        } catch (_) {}
        if (mounted) {
          widget.onRestore?.call(historicalPassword);
          Navigator.of(context).pop();
          ScaffoldMessenger.of(context)
            ..clearSnackBars()
            ..showSnackBar(
              SnackBar(
                content: Text(loc.passwordHistoryRestored(_type.name)),
              ),
            );
        }
      } catch (e) {
        // Revert in-memory changes so entry state remains intact on disk error
        if (historyClone != null) {
          entry.history.remove(historyClone);
        }
        previous.forEach((field, value) {
          if (value != null) {
            entry.setString(field, value);
          } else {
            entry.removeString(field);
          }
        });
        if (previousModTime != null) {
          entry.times.lastModificationTime.set(previousModTime);
        }
        if (mounted) {
          ScaffoldMessenger.of(context)
            ..clearSnackBars()
            ..showSnackBar(
              SnackBar(
                content: Text(loc.passwordHistoryRestoreFailed(_type.name, e)),
              ),
            );
        }
      } finally {
        if (mounted) {
          setState(() => _isRestoring = false);
        }
      }
    }
  }
}
