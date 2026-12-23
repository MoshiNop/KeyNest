import 'package:flutter/material.dart';
import 'package:keynest/ui/design_system/animations.dart';
import 'package:keynest/ui/design_system/design_tokens.dart';
import 'package:keynest/ui/design_system/motion.dart';
import 'package:keynest/utils/platform.dart';

/// Sheet from the bottom on phones, dialog on desktop, on the same surface.
class KeyNestBottomSheet extends StatelessWidget {
  const KeyNestBottomSheet({
    super.key,
    required this.child,
    this.showDragHandle = true,
    this.backgroundColor,
    this.borderColor,
    this.accentColor,
    this.padding,
  });

  final Widget child;
  final bool showDragHandle;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? accentColor;
  final EdgeInsetsGeometry? padding;

  /// Shows a sheet that stays below the status bar and above the keyboard.
  static Future<T?> show<T>({
    required BuildContext context,
    WidgetBuilder? builder,
    Widget? child,
    String? title,
    bool isScrollControlled = true,
    bool isDismissible = true,
    bool enableDrag = true,
  }) {
    final WidgetBuilder effectiveBuilder =
        builder ??
        (BuildContext ctx) {
          if (child != null) {
            if (title != null) {
              return KeyNestBottomSheet(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Text(
                        title,
                        style: Theme.of(ctx).textTheme.titleLarge,
                      ),
                    ),
                    Flexible(child: child),
                  ],
                ),
              );
            }
            return KeyNestBottomSheet(child: child);
          }
          return const SizedBox.shrink();
        };

    if (KeyNestPlatform.isDesktopOrWeb) {
      final themes = InheritedTheme.capture(
        from: context,
        to: Navigator.of(context, rootNavigator: true).context,
      );
      return showGeneralDialog<T>(
        context: context,
        barrierDismissible: isDismissible,
        barrierLabel: MaterialLocalizations.of(
          context,
        ).modalBarrierDismissLabel,
        barrierColor: Colors.black54,
        transitionDuration: const Duration(milliseconds: 280),
        transitionBuilder: (context, animation, _, child) =>
            keyNestPopIn(context, animation, child),
        pageBuilder: (dialogCtx, _, _) => themes.wrap(
          Dialog(
            backgroundColor: Colors.transparent,
            elevation: 0,
            insetPadding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 24,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 440,
                maxHeight: 540,
              ),
              child: Builder(builder: effectiveBuilder),
            ),
          ),
        ),
      );
    }

    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: isScrollControlled,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      barrierColor: Colors.black54,
      backgroundColor: Colors.transparent,
      elevation: 0,
      sheetAnimationStyle: AnimationStyle(
        curve: KeyNestMotion.spatialSlow.curve,
        duration: KeyNestMotion.duration(context, KeyNestMotion.spatialSlow),
        reverseDuration: const Duration(milliseconds: 200),
      ),
      builder: (context) {
        final mediaQuery = MediaQuery.of(context);
        return Padding(
          padding: EdgeInsets.only(
            bottom: mediaQuery.viewInsets.bottom,
            top: mediaQuery.padding.top + 8.0,
          ),
          child: effectiveBuilder(context),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final isDesktop = KeyNestPlatform.isDesktopOrWeb;
    final edge =
        borderColor ??
        accentColor?.withValues(alpha: KeyNestTokens.tintedBorderAlpha) ??
        (isDark ? KeyNestTokens.hairline(isDark) : Colors.transparent);

    return Material(
      color: backgroundColor ?? theme.bottomSheetTheme.backgroundColor,
      surfaceTintColor: Colors.transparent,
      elevation: isDesktop ? 16 : 0,
      shadowColor: theme.dialogTheme.shadowColor,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: isDesktop
            ? BorderRadius.circular(KeyNestTokens.radiusDialog)
            : const BorderRadius.vertical(
                top: Radius.circular(KeyNestTokens.radiusSheet),
              ),
        side: isDesktop ? BorderSide(color: edge) : BorderSide.none,
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (showDragHandle && !isDesktop)
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(top: 12.0, bottom: 8.0),
                  child: Container(
                    width: 32.0,
                    height: 4.0,
                    decoration: BoxDecoration(
                      color: KeyNestTokens.textTertiaryFor(
                        isDark,
                      ).withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(999.0),
                    ),
                  ),
                ),
              ),
            Flexible(
              child: SingleChildScrollView(
                padding:
                    padding ??
                    EdgeInsets.all(
                      isDesktop
                          ? KeyNestTokens.contentPaddingMedium
                          : KeyNestTokens.contentPadding,
                    ),
                child: child,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
