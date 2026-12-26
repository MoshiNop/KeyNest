import 'package:flutter/material.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/widgets/keynest_form_rows.dart';
import 'package:keynest/ui/widgets/primary_button.dart';
import 'package:keynest/utils/duplicate_detector.dart';
import 'package:keynest/utils/loc.dart';

enum DuplicateResolutionAction {
  saveAnyway,
  openExisting,
  cancel,
}

class KeyNestDuplicateWarningSheet extends StatelessWidget {
  const KeyNestDuplicateWarningSheet({
    super.key,
    required this.match,
  });

  final DuplicateMatch match;

  static Future<DuplicateResolutionAction?> show(
    BuildContext context, {
    required DuplicateMatch match,
  }) {
    return KeyNestBottomSheet.show<DuplicateResolutionAction>(
      context: context,
      builder: (context) => KeyNestDuplicateWarningSheet(match: match),
    );
  }

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final existingTitle = match.existingEntry.label?.isNotEmpty == true
        ? match.existingEntry.label!
        : loc.duplicateWarningUntitled;
    final existingUser =
        match.existingEntry.getString(KdbxKeyCommon.USER_NAME)?.getText() ?? '';

    return KeyNestBottomSheet(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          KeyNestDialogHeader(
            icon: KeyNestSymbols.copyAll,
            shape: KeyNestShape.leaf,
            title: loc.duplicateWarningTitle,
            subtitle: loc.duplicateWarningSubtitle,
          ),
          const SizedBox(height: 20),

          // The entry that is there already
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: KeyNestTokens.segment(isDark),
              borderRadius: BorderRadius.circular(KeyNestTokens.radiusCompact),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  KeyNestSymbols.key,
                  size: 20,
                  color: KeyNestTokens.textSecondaryFor(isDark),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(existingTitle, style: theme.textTheme.titleSmall),
                      if (existingUser.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          loc.duplicateWarningUsername(existingUser),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: KeyNestTokens.textSecondaryFor(isDark),
                          ),
                        ),
                      ],
                      const SizedBox(height: 8),
                      Text(
                        match.description,
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: KeyNestTokens.warningColorFor(isDark),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Actions
          PrimaryButton(
            onPressed: () => Navigator.of(
              context,
            ).pop(DuplicateResolutionAction.openExisting),
            child: Text(loc.duplicateWarningOpenExisting),
          ),
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: () =>
                Navigator.of(context).pop(DuplicateResolutionAction.saveAnyway),
            child: Text(loc.duplicateWarningSaveAnyway),
          ),
          const SizedBox(height: 4),
          TextButton(
            onPressed: () =>
                Navigator.of(context).pop(DuplicateResolutionAction.cancel),
            child: Text(loc.duplicateWarningKeepEditing),
          ),
        ],
      ),
    );
  }
}
