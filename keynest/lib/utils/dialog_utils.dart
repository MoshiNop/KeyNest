import 'dart:async';

import 'package:clock/clock.dart';
import 'package:file_picker_writable/file_picker_writable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:keynest/bloc/analytics.dart';
import 'package:keynest/env/_base.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/services/keynest_support_service.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/design_system/animations.dart';
import 'package:keynest/ui/design_system/buttons.dart';
import 'package:keynest/ui/design_system/design_tokens.dart';
import 'package:keynest/ui/design_system/symbols.dart';
import 'package:keynest/utils/constants.dart';
import 'package:keynest/utils/extension_methods.dart';
import 'package:keynest/utils/logging_utils.dart';
import 'package:keynest/utils/platform.dart';
import 'package:logging/logging.dart';
import 'package:provider/provider.dart';
import 'package:string_literal_finder_annotations/string_literal_finder_annotations.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';

final _logger = Logger('keynest.dialog_utils');

/// Standard responsive insets and constraints for KeyNest dialogs, allowing
/// dialogs to fit comfortably on narrow screens (e.g. 320px–360px) while maintaining
/// proper margins and preventing clipping when an on-screen keyboard appears.
class KeyNestDialogDefaults {
  static const EdgeInsets insetPadding = EdgeInsets.symmetric(
    horizontal: 20.0,
    vertical: 24.0,
  );
  static const double maxDialogWidth = 520.0;
  static const BoxConstraints constraints = BoxConstraints(
    minWidth: 280.0,
    maxWidth: 440.0,
  );
}

/// A responsive dialog title layout that accommodates icons and long titles
/// without overflowing horizontally or pushing text outside dialog boundaries.
class KeyNestDialogTitle extends StatelessWidget {
  const KeyNestDialogTitle({
    super.key,
    required this.title,
    this.icon,
    this.iconColor,
    this.iconSize = 22.0,
    this.style,
  });

  final String title;
  final IconData? icon;
  final Color? iconColor;
  final double iconSize;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final resolvedIconColor = iconColor ??
        (isDark ? KeyNestTokens.darkPrimary : KeyNestTokens.lightPrimary);
    final defaultStyle =
        theme.dialogTheme.titleTextStyle ?? theme.textTheme.titleLarge;

    if (icon == null) {
      return Text(
        title,
        style: style ?? defaultStyle,
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(
          icon,
          color: resolvedIconColor,
          size: iconSize,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            title,
            style: style ?? defaultStyle,
          ),
        ),
      ],
    );
  }
}

/// Displays a smooth Material dialog with optimized GPU layer caching and cubic transitions.
Future<T?> showKeyNestDialog<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool barrierDismissible = true,
  Color? barrierColor = Colors.black54,
  String? barrierLabel,
  bool useSafeArea = true,
  bool useRootNavigator = true,
  RouteSettings? routeSettings,
  Offset? anchorPoint,
  TraversalEdgeBehavior? traversalEdgeBehavior,
}) {
  final CapturedThemes themes = InheritedTheme.capture(
    from: context,
    to: Navigator.of(
      context,
      rootNavigator: useRootNavigator,
    ).context,
  );

  return Navigator.of(context, rootNavigator: useRootNavigator).push<T>(
    RawDialogRoute<T>(
      pageBuilder: (buildContext, animation, secondaryAnimation) {
        final Widget page = RepaintBoundary(child: Builder(builder: builder));
        Widget content = themes.wrap(page);
        if (useSafeArea) {
          content = SafeArea(child: content);
        }
        return content;
      },
      barrierDismissible: barrierDismissible,
      barrierColor: barrierColor,
      barrierLabel:
          barrierLabel ??
          MaterialLocalizations.of(context).modalBarrierDismissLabel,
      transitionDuration: const Duration(milliseconds: 280),
      transitionBuilder: (context, animation, _, child) =>
          keyNestPopIn(context, animation, child),
      settings: routeSettings,
      anchorPoint: anchorPoint,
      traversalEdgeBehavior: traversalEdgeBehavior,
    ),
  );
}

class DialogUtils {
  static bool _errorDialogShown = false;

  static String? _lastUnhandledError;
  static DateTime? _lastUnhandledErrorAt;

  /// Shows an error nothing in the app expected.
  ///
  /// Such an error often comes from something that runs again and again (a
  /// timer, a rebuild). The same message is not shown twice within a minute,
  /// so that closing the dialog does not just open the next one.
  static Future<void> showUnhandledErrorDialog(
    BuildContext context,
    String message,
  ) async {
    final lastAt = _lastUnhandledErrorAt;
    final now = clock.now();
    if (message == _lastUnhandledError &&
        lastAt != null &&
        now.difference(lastAt) < const Duration(minutes: 1)) {
      return;
    }
    if (_errorDialogShown) {
      return;
    }
    _lastUnhandledError = message;
    _lastUnhandledErrorAt = now;
    await showErrorDialog(context, null, message);
    // Counts from when it was closed.
    _lastUnhandledErrorAt = clock.now();
  }

  static Future<dynamic> showSimpleAlertDialog(
    BuildContext context,
    String? title,
    String? content, {
    List<Widget>? moreActions,
    @NonNls String routeName = '/dialog/alert/',
    @NonNls required String routeAppend,
  }) {
    final materialLoc = MaterialLocalizations.of(context);
    return showKeyNestDialog<dynamic>(
      context: context,
      routeSettings: RouteSettings(name: routeName + routeAppend),
      builder: (context) {
        return AlertDialog(
          title: title == null ? null : Text(title),
          insetPadding: KeyNestDialogDefaults.insetPadding,
          constraints: KeyNestDialogDefaults.constraints,
          scrollable: true,
          content: Text(content!),
          actions: <Widget>[
            ...?moreActions,
            FilledButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(materialLoc.okButtonLabel),
            ),
          ],
        );
      },
    );
  }

  static Future<dynamic> showErrorDialog(
    BuildContext context,
    String? title,
    String? content, {
    @NonNls String? routeAppend,
  }) async {
    if (_errorDialogShown) {
      _logger.warning(
        'We already show an error dialog. do NOT show another one right away.'
        '\ntitle $title\ncontent:$content',
      );
      return;
    }
    final loc = AppLocalizations.of(context);
    try {
      _errorDialogShown = true;
      return await showSimpleAlertDialog(
        context,
        title,
        content,
        routeAppend: 'error${routeAppend?.prepend('/') ?? ''}',
        moreActions: [
          if (sendLogsSupported()) ...[
            TextButton(
              onPressed: () {
                sendLogs(
                  context,
                  errorDescription: 'title: $title\ncontent: $content',
                );
              },
              child: Text(loc.dialogSendErrorReport),
            ),
          ],
          TextButton(
            onPressed: () async {
              context.read<Analytics>().events.trackActionPressed(
                action: 'reportToForum',
              );
              final env = context.read<Env>();
              final forumUrl = env.forumUrlNewTopic(
                title: nonNls('Error Dialog: ${title ?? content}'),
                body: nonNls(
                  '\n\n\n'
                  'title:$title\n'
                  'content: $content\n'
                  'OS: ${KeyNestPlatform.operatingSystem} '
                  '${KeyNestPlatform.operatingSystemVersion}\n'
                  'App Info: ${(await env.getAppInfo()).longString}\n'
                  'Device: ${await LoggingUtils.getDebugDeviceInfo()}',
                ),
                category: 11,
                tags: [nonNls('fromapp')],
              );
              _logger.finer('Opening forum url (${forumUrl.length}) $forumUrl');
              await DialogUtils.openUrl(forumUrl);
            },
            child: Text(loc.dialogReportErrorForum),
          ),
        ],
      );
    } finally {
      _errorDialogShown = false;
    }
  }

  /// Normalizes a URL string by ensuring a scheme is present.
  /// If the URL lacks an explicit scheme (e.g. 'google.com' or 'www.google.com'),
  /// 'https://' is prepended by default. Explicit schemes such as 'http://' or 'https://'
  /// are preserved.
  static String normalizeUrl(@NonNls String rawUrl) {
    final trimmed = rawUrl.trim();
    if (trimmed.isEmpty) {
      return trimmed;
    }
    final uri = Uri.tryParse(trimmed);
    if (uri != null && uri.hasScheme && uri.scheme.isNotEmpty) {
      return trimmed;
    }
    return 'https://$trimmed';
  }

  static Future<bool> openUrl(@NonNls String url) async {
    final normalized = normalizeUrl(url);
    try {
      final uri = Uri.tryParse(normalized);
      if (uri == null || !uri.hasScheme) {
        return false;
      }
      return await launchUrlString(
        normalized,
        mode: LaunchMode.externalApplication,
      );
    } catch (e, stackTrace) {
      _logger.warning(
        'Failed to launch URL: $url (normalized: $normalized)',
        e,
        stackTrace,
      );
      return false;
    }
  }

  static Future<bool> openUri(@NonNls Uri uri) async {
    return await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  static Future<bool> showConfirmDialog({
    required BuildContext context,
    required ConfirmDialogParams params,
  }) async {
    return (await showKeyNestDialog<bool>(
          context: context,
          routeSettings: const RouteSettings(name: '/dialog/confirm'),
          builder: (context) => ConfirmDialog(params: params),
        )) ==
        true;
  }

  static bool sendLogsSupported() => true;

  @NonNls
  static Future<void> sendLogs(
    BuildContext context, {
    @NonNls String errorDescription = '',
  }) =>
      KeyNestSupportService.sendLogs(
        context,
        errorDescription: errorDescription,
      );
}

class LogViewerDialog extends StatelessWidget {
  const LogViewerDialog({super.key, this.title, this.log});

  final String? title;
  final StringBufferWrapper? log;

  @override
  Widget build(BuildContext context) {
    final matLoc = MaterialLocalizations.of(context);
    return AlertDialog(
      title: title == null ? null : Text(title!),
      insetPadding: const EdgeInsets.all(16),
      contentPadding: const EdgeInsets.fromLTRB(24, 16, 12, 16),
      content: Scrollbar(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(right: 12),
          child: AnimatedBuilder(
            animation: log!,
            builder: (context, snapshot) {
              return Text(
                log.toString(),
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontFamily: KeyNestTheme.monoFontFamily,
                  fontSize: 10,
                  fontWeight: FontWeight.w400,
                  height: 1.45,
                ),
              );
            },
          ),
        ),
      ),
      actions: <Widget>[
        FilledButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: Text(matLoc.okButtonLabel),
        ),
      ],
    );
  }

  Future<void> open(BuildContext context) => showKeyNestDialog<void>(
    context: context,
    builder: (context) => this,
    routeSettings: const RouteSettings(name: '/dialog/log'),
  );
}

extension BuildContextError on BuildContext {
  Future<T> handleErrors<T>(String message, Future<T> Function() cb) async {
    try {
      return await cb();
    } catch (error, stackTrace) {
      _logger.severe('Error during action', error, stackTrace);
      final loc = AppLocalizations.of(this);
      await DialogUtils.showErrorDialog(
        this,
        loc.genericErrorDialogTitle,
        loc.genericErrorDialogBody(error),
      );
      rethrow;
    }
  }
}

class ConfirmDialogParams {
  ConfirmDialogParams({
    this.title,
    required this.content,
    this.positiveButtonText,
    this.negativeButtonText,
    this.destructive = false,
  });

  final String? title;
  final String content;
  final String? positiveButtonText;
  final String? negativeButtonText;

  /// Whether confirming deletes or discards something.
  final bool destructive;
}

class ConfirmDialog extends StatelessWidget {
  const ConfirmDialog({super.key, required this.params});
  final ConfirmDialogParams params;

  @override
  Widget build(BuildContext context) {
    final matLoc = MaterialLocalizations.of(context);
    return RepaintBoundary(
      child: AlertDialog(
        title: params.title?.let((it) => Text(it)),
        insetPadding: KeyNestDialogDefaults.insetPadding,
        constraints: KeyNestDialogDefaults.constraints,
        scrollable: true,
        content: Text(params.content),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(params.negativeButtonText ?? matLoc.cancelButtonLabel),
          ),
          FilledButton(
            style: params.destructive ? keyNestDangerButton : null,
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(params.positiveButtonText ?? matLoc.okButtonLabel),
          ),
        ],
      ),
    );
  }
}

mixin DialogMixin<T> on Widget {
  String get name;

  Future<T?> show(BuildContext context) => showKeyNestDialog<T>(
    context: context,
    routeSettings: RouteSettings(name: name),
    builder: (context) => this,
  );
}

class SimpleAuthCodePromptDialog extends StatefulWidget
    with DialogMixin<String> {
  const SimpleAuthCodePromptDialog({
    super.key,
    this.title,
    this.labelText,
    this.helperText,
    this.initialValue = CharConstants.empty,
  });

  final String? title;
  final String? labelText;
  final String? helperText;
  final String initialValue;

  @override
  _SimpleAuthCodePromptDialogState createState() =>
      _SimpleAuthCodePromptDialogState();

  @NonNls
  @override
  String get name => '/dialog/authCode';
}

class _SimpleAuthCodePromptDialogState
    extends State<SimpleAuthCodePromptDialog> {
  FilePickerState? _fps;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_fps == null) {
      _fps = Provider.of<FilePickerState>(context);
      _fps?.registerUriHandler(_handleUri);
      if (_fps == null) {
        _logger.warning(
          'No url handler declared. User will have to manually enter code.',
        );
      }
    }
  }

  bool _handleUri(Uri uri) {
    _logger.fine('Handling uri: $uri');
    final code = uri.queryParameters[nonNls('code')];
    if (code != null && code.isNotEmpty) {
      Navigator.of(context).pop(code);
    }
    return true;
  }

  @override
  void dispose() {
    super.dispose();
    _fps?.removeUriHandler(_handleUri);
  }

  @override
  Widget build(BuildContext context) {
    return SimplePromptDialog(
      title: widget.title,
      labelText: widget.labelText,
      helperText: widget.helperText,
      initialValue: widget.initialValue,
    );
  }
}

class SimplePromptDialog extends StatefulWidget with DialogMixin<String> {
  const SimplePromptDialog({
    super.key,
    this.title,
    this.labelText,
    this.initialValue = CharConstants.empty,
    this.helperText,
  });
  final String? title;
  final String? labelText;
  final String? helperText;
  final String initialValue;

  @Deprecated('Use [dialog.show] instead.')
  static Future<String?> showPrompt(
    BuildContext context,
    SimplePromptDialog dialog,
  ) => dialog.show(context);

  @override
  _SimplePromptDialogState createState() => _SimplePromptDialogState();

  @NonNls
  @override
  String get name => '/dialog/prompt/simple';
}

class _SimplePromptDialogState extends State<SimplePromptDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    final matLoc = MaterialLocalizations.of(context);
    return AlertDialog(
      title: widget.title == null ? null : Text(widget.title!),
      insetPadding: KeyNestDialogDefaults.insetPadding,
      constraints: KeyNestDialogDefaults.constraints,
      scrollable: true,
      content: SizedBox(
        width: KeyNestDialogDefaults.constraints.maxWidth,
        // Room for the label, which floats above the edge of the field.
        child: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: TextField(
            controller: _controller,
            decoration: InputDecoration(
              labelText: widget.labelText,
              helperText: widget.helperText ?? loc.promptDialogPasteHint,
              helperMaxLines: 3,
              // On the left, where the hint says it is.
              prefixIcon: Padding(
                padding: const EdgeInsets.only(left: 4),
                child: IconButton(
                  tooltip: loc.promptDialogPasteActionTooltip,
                  icon: const Icon(KeyNestSymbols.contentPaste, size: 20),
                  onPressed: () async {
                    _controller.text =
                        await getClipboardText() ?? CharConstants.empty;
                  },
                ),
              ),
            ),
            autofocus: true,
            onEditingComplete: () {
              Navigator.of(context).pop(_controller.text);
            },
          ),
        ),
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: Text(matLoc.cancelButtonLabel),
        ),
        FilledButton(
          onPressed: () {
            Navigator.of(context).pop(_controller.text);
          },
          child: Text(matLoc.okButtonLabel),
        ),
      ],
    );
  }
}

Future<String?> getClipboardText() async {
  return (await Clipboard.getData(AppConstants.contentTypeTextPlain))?.text;
}

extension BuildContextSnackBar on BuildContext {
  ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showSnackBar(
    String message, {
    Duration? duration,
    SnackBarAction? action,
  }) {
    final messenger = ScaffoldMessenger.of(this);
    messenger.clearSnackBars();
    return messenger.showSnackBar(
      SnackBar(
        content: Text(message),
        width: KeyNestPlatform.isDesktopOrWeb ? 380 : null,
        duration:
            duration ??
            (action != null
                ? const Duration(milliseconds: 2500)
                : const Duration(milliseconds: 1500)),
        action: action,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
