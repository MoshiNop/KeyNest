import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_async_utils/flutter_async_utils.dart';
import 'package:hotkey_manager/hotkey_manager.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/ui/widgets/shortcut/keynest_intents.dart';
import 'package:keynest/ui/widgets/shortcut/shortcuts.dart';
import 'package:keynest/utils/constants.dart';
import 'package:keynest/utils/dialog_utils.dart';
import 'package:keynest/utils/platform.dart';
import 'package:logging/logging.dart';
import 'package:provider/provider.dart';
import 'package:string_literal_finder_annotations/string_literal_finder_annotations.dart';
import 'package:window_manager/window_manager.dart';

final _logger = Logger('keyboard_handler');

class KeyboardHandler extends StatefulWidget {
  const KeyboardHandler({
    super.key,
    required this.systemWideShortcuts,
    required this.child,
  });

  final Widget child;
  final bool systemWideShortcuts;

  static bool get supportsSystemWideShortcuts =>
      KeyNestPlatform.isMacOS ||
      KeyNestPlatform.isWindows ||
      KeyNestPlatform.isLinux;

  @override
  _KeyboardHandlerState createState() => _KeyboardHandlerState();
}

class _KeyboardHandlerState extends State<KeyboardHandler> {
  final _keyboardShortcutEvents = KeyboardShortcutEvents();
  final _actionsKey = GlobalKey();
  late HotKey _hotKey;

  final FocusNode _focusNode = FocusNode(
    debugLabel: nonNls('KeyNestKeyboardFocus'),
  );

  @override
  void initState() {
    super.initState();

    _hotKey = HotKey(
      key: LogicalKeyboardKey.keyF,
      modifiers: [HotKeyModifier.control, HotKeyModifier.alt],
      scope: HotKeyScope.system, // Set as system-wide hotkey.
    );

    if (widget.systemWideShortcuts) {
      _registerSystemWideShortcuts();
    }

    _keyboardShortcutEvents._changeNotifier.addListener(_onActionsChanged);
  }

  void _onActionsChanged() {
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      if (!mounted) {
        _logger.warning(
          'Got keyboard shortcut event, but was no longer mounted.',
        );
        return;
      }
      setState(() {
        _logger.fine('actions changed.');
      });
    });
  }

  @override
  void didUpdateWidget(covariant KeyboardHandler oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.systemWideShortcuts != oldWidget.systemWideShortcuts) {
      if (widget.systemWideShortcuts) {
        _registerSystemWideShortcuts();
      } else {
        _disposeSystemWideShortcuts();
      }
    }
  }

  Future<void> _bringWindowToFront() async {
    try {
      // Finds the window; does nothing when called again.
      await windowManager.ensureInitialized();
      if (await windowManager.isMinimized()) {
        await windowManager.restore();
      }
      await windowManager.show();
      await windowManager.focus();
    } catch (e, stackTrace) {
      _logger.warning('Unable to show the window', e, stackTrace);
    }
  }

  void _registerSystemWideShortcuts() {
    if (KeyboardHandler.supportsSystemWideShortcuts) {
      HotKeyManager.instance.register(
        _hotKey,
        keyDownHandler: (hotKey) {
          _logger.fine('received global hotkey $hotKey');
          _bringWindowToFront();
          final context = _actionsKey.currentContext;
          if (context == null) {
            _logger.warning('Unable to find context to invoke global action.');
            return;
          }
          Actions.maybeInvoke(context, const SearchIntent());
        },
      );
    }
  }

  void _disposeSystemWideShortcuts() {
    if (KeyboardHandler.supportsSystemWideShortcuts) {
      HotKeyManager.instance.unregister(_hotKey);
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _logger.fine('didChange');
  }

  @override
  Widget build(BuildContext context) {
    final s = defaultKeyNestShortcuts;
    final theme = Theme.of(context);
    final shortcuts = Map.fromEntries(
      s.map((e) => MapEntry(e.triggerForPlatform(theme.platform), e.intent)),
    );
    final loc = AppLocalizations.of(context);
    final showHelpShortcut = <Type, Action<Intent>>{
      KeyboardShortcutHelpIntent: CallbackAction(
        onInvoke: (_) {
          final descr = s
              .map(
                (e) => [
                  e.triggerForPlatform(theme.platform).debugDescribeKeys(),
                  e.label(loc),
                ].join(CharConstants.colon + CharConstants.space),
              )
              .join(CharConstants.newLine);
          DialogUtils.showSimpleAlertDialog(
            context,
            loc.shortcutHelpTitle,
            descr,
            routeAppend: 'shortcuts',
          );
          return null;
        },
      ),
    };
    return Shortcuts.manager(
      manager: KeyNestShortcutManager(shortcuts: shortcuts),
      child: Provider<KeyboardShortcutEvents>.value(
        value: _keyboardShortcutEvents,
        child: Actions(
          key: _actionsKey,
          actions: {
            ..._keyboardShortcutEvents._intentActionsMap,
            ...showHelpShortcut,
          },
          dispatcher: const ActionDispatcher(),
          child: Focus(
            focusNode: _focusNode,
            autofocus: true,
            child: widget.child,
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _focusNode.dispose();
    _keyboardShortcutEvents._changeNotifier.removeListener(_onActionsChanged);
    _keyboardShortcutEvents.dispose();
    _disposeSystemWideShortcuts();
    super.dispose();
  }
}

class KeyNestShortcutManager extends ShortcutManager {
  KeyNestShortcutManager({super.shortcuts});

  static bool _shouldDeferToEditableText(Intent intent) {
    return intent is MoveUpIntent ||
        intent is MoveDownIntent ||
        intent is CopyPasswordIntent ||
        intent is CopyUsernameIntent ||
        intent is CopyTotpIntent ||
        intent is CopyUrlIntent ||
        intent is OpenUrlIntent ||
        intent is KeyboardShortcutHelpIntent;
  }

  @override
  KeyEventResult handleKeypress(BuildContext context, KeyEvent event) {
    if (isEditableTextFocused(context)) {
      for (final entry in shortcuts.entries) {
        if (entry.key.accepts(event, HardwareKeyboard.instance)) {
          if (_shouldDeferToEditableText(entry.value)) {
            return KeyEventResult.ignored;
          }
        }
      }
    }
    return super.handleKeypress(context, event);
  }
}

class KeyboardShortcutEvents with StreamSubscriberBase {
  KeyboardShortcutEvents();

  final _changeNotifier = ChangeNotifier();
  bool _disposed = false;
  final List<MapEntry<Type, Action<Intent>>> _intentActions = [];
  Map<Type, Action<Intent>> _intentActionsMap = {};

  IntentActionRegistration registerActions(Map<Type, Action<Intent>> actions) {
    final newEntries = actions.entries.toList();
    _intentActions.addAll(newEntries);
    _intentActionsMap = Map.fromEntries(_intentActions);
    if (!_disposed) {
      // ignore: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
      _changeNotifier.notifyListeners();
    }
    return IntentActionRegistration._(this, newEntries);
  }

  void _removeActions(IntentActionRegistration registration) {
    registration._registeredActions.forEach(_intentActions.remove);
    _intentActionsMap = Map.fromEntries(_intentActions);
    // A registration may be released after the owning handler is gone.
    if (!_disposed) {
      // ignore: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
      _changeNotifier.notifyListeners();
    }
  }

  void dispose() {
    if (_disposed) {
      return;
    }
    _disposed = true;
    cancelSubscriptions();
    _changeNotifier.dispose();
  }
}

class IntentActionRegistration {
  IntentActionRegistration._(this._registrar, this._registeredActions);

  final KeyboardShortcutEvents _registrar;
  final List<MapEntry<Type, Action<Intent>>> _registeredActions;

  void dispose() {
    _registrar._removeActions(this);
  }
}
