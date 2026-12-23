// ignore_for_file: implementation_imports
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:kdbx/kdbx.dart';
import 'package:kdbx/src/kdbx_entry.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/services/security_service.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/widgets/keynest_card.dart';
import 'package:keynest/utils/item_type_helper.dart';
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

  String get _noun => switch (_type) {
    KeyNestItemType.note => 'Note',
    KeyNestItemType.card => 'Card Number',
    _ => 'Password',
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final historyList = widget.entry.history.reversed.toList();

    return DraggableScrollableSheet(
      initialChildSize: 0.65,
      minChildSize: 0.4,
      maxChildSize: 0.9,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: isDark ? KeyNestPalette.bgDark : KeyNestPalette.bgLight,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),
              Container(
                width: 44,
                height: 4,
                decoration: BoxDecoration(
                  color: Theme.of(
                    context,
                  ).colorScheme.outline.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color:
                                  (isDark
                                          ? KeyNestPalette.primaryDark
                                          : KeyNestPalette.primary)
                                      .withValues(alpha: isDark ? 0.20 : 0.15),
                              borderRadius: BorderRadius.circular(
                                KeyNestTokens.radiusCompact,
                              ),
                            ),
                            child: Icon(
                              KeyNestSymbols.history,
                              color: isDark
                                  ? KeyNestPalette.primaryDark
                                  : KeyNestPalette.primary,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              '$_noun History',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: isDark
                                    ? KeyNestPalette.textPrimaryDark
                                    : KeyNestPalette.textPrimaryLight,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'Close',
                      icon: const Icon(KeyNestSymbols.close),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              ),
              const Divider(height: 20),
              Expanded(
                child: historyList.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(32),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                KeyNestSymbols.historyToggleOff,
                                size: 56,
                                color: Theme.of(
                                  context,
                                ).colorScheme.outline.withValues(alpha: 0.5),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'No Previous ${_noun}s',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Previous versions are kept whenever this item is changed.',
                                textAlign: TextAlign.center,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSurfaceVariant,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : ListView.builder(
                        controller: scrollController,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 8,
                        ),
                        itemCount: historyList.length,
                        itemBuilder: (context, index) {
                          final hEntry = historyList[index];
                          final pass =
                              hEntry.getString(_field)?.getText() ?? '';
                          final modTime = hEntry.times.lastModificationTime
                              .get();
                          final dateStr = modTime != null
                              ? DateFormat(
                                  'MMM d, yyyy • HH:mm',
                                ).format(modTime.toLocal())
                              : 'Unknown date';

                          final isRevealed = _revealedIndices.contains(index);

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: KeyNestCard(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          Icon(
                                            KeyNestSymbols.accessTime,
                                            size: 14,
                                            color: Theme.of(
                                              context,
                                            ).colorScheme.onSurfaceVariant,
                                          ),
                                          const SizedBox(width: 6),
                                          Text(
                                            dateStr,
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Theme.of(
                                                context,
                                              ).colorScheme.onSurfaceVariant,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: isDark
                                              ? Colors.white10
                                              : Colors.black.withValues(
                                                  alpha: 0.05,
                                                ),
                                          borderRadius: BorderRadius.circular(
                                            KeyNestTokens.radiusCompact,
                                          ),
                                        ),
                                        child: Text(
                                          'v${historyList.length - index}',
                                          style: const TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 10),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          isRevealed
                                              ? (pass.isEmpty
                                                    ? '(empty)'
                                                    : pass)
                                              : '•' *
                                                    (pass.isEmpty
                                                        ? 6
                                                        : pass.length.clamp(
                                                            6,
                                                            16,
                                                          )),
                                          style: TextStyle(
                                            fontSize: 15,
                                            letterSpacing: isRevealed ? 0 : 2,
                                            fontFamily: isRevealed
                                                ? 'monospace'
                                                : null,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                      IconButton(
                                        icon: Icon(
                                          isRevealed
                                              ? KeyNestSymbols.visibilityOff
                                              : KeyNestSymbols.visibility,
                                          size: 18,
                                        ),
                                        tooltip: isRevealed ? 'Hide' : 'Reveal',
                                        onPressed: () {
                                          setState(() {
                                            if (isRevealed) {
                                              _revealedIndices.remove(index);
                                            } else {
                                              _revealedIndices.add(index);
                                            }
                                          });
                                        },
                                      ),
                                      IconButton(
                                        icon: const Icon(
                                          KeyNestSymbols.contentCopy,
                                          size: 18,
                                        ),
                                        tooltip: 'Copy',
                                        onPressed: () {
                                          HapticFeedback.lightImpact();
                                          SecurityService.copySensitive(
                                            context,
                                            pass,
                                            label: 'Historical $_noun',
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: OutlinedButton.icon(
                                      style: OutlinedButton.styleFrom(
                                        foregroundColor: isDark
                                            ? KeyNestPalette.primaryDark
                                            : KeyNestPalette.primary,
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 14,
                                          vertical: 6,
                                        ),
                                        minimumSize: Size.zero,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            KeyNestTokens.radiusCompact,
                                          ),
                                        ),
                                      ),
                                      icon: const Icon(
                                        KeyNestSymbols.restore,
                                        size: 16,
                                      ),
                                      label: Text(
                                        'Restore This $_noun',
                                        style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      // Restoring nothing would only erase
                                      // the current value.
                                      onPressed: _isRestoring || pass.isEmpty
                                          ? null
                                          : () => _confirmRestore(pass),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _confirmRestore(String historicalPassword) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Restore $_noun?'),
        content: Text(
          'Your current ${_noun.toLowerCase()} will be archived to history, and this version will be restored in its place.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Restore'),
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
        historyClone = entry.cloneInto(entry.parent!, toHistoryEntry: true);
        entry.history.add(historyClone);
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
                content: Text('$_noun restored successfully!'),
                backgroundColor: KeyNestPalette.success,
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
                content: Text('Failed to restore ${_noun.toLowerCase()}: $e'),
                backgroundColor: Theme.of(context).colorScheme.error,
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
