import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:autofill_service/autofill_service.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:keynest/bloc/atomic_json_store.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/cloud_storage/keynest_cloud_sync_manager.dart';
import 'package:keynest/services/keynest_pending_login_memory.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/locked_screen.dart';
import 'package:keynest/utils/loc.dart';
import 'package:keynest/utils/path_utils.dart';
import 'package:keynest/utils/platform.dart';
import 'package:logging/logging.dart';
import 'package:synchronized/synchronized.dart';

final _logger = Logger('security_service');

/// Persistent settings for Auto-Lock timeout and Clipboard auto-clear duration.
class SecuritySettingsStore {
  SecuritySettingsStore._();
  static final SecuritySettingsStore instance = SecuritySettingsStore._();

  // -1 = Never, 0 = Immediate, otherwise seconds
  int _autoLockSeconds = 300; // Default: 5 minutes
  int _clipboardClearSeconds = 30; // Default: 30 seconds
  bool _loaded = false;

  final Lock _writeLock = Lock();

  /// A half written file would silently bring back the default lock time.
  Future<AtomicJsonStore> _store() async {
    final appDir = await PathUtils().getAppDataDirectory();
    return AtomicJsonStore(File('${appDir.path}/security_settings.json'));
  }

  int get autoLockSeconds => _autoLockSeconds;
  int get clipboardClearSeconds => _clipboardClearSeconds;

  Future<void> load() async {
    if (_loaded) {
      return;
    }
    try {
      final store = await _store();
      if (await store.exists()) {
        final map = json.decode(await store.load()) as Map<String, dynamic>;
        _autoLockSeconds = map['autoLockSeconds'] as int? ?? 300;
        _clipboardClearSeconds = map['clipboardClearSeconds'] as int? ?? 30;
      }
    } catch (e, stack) {
      _logger.warning('Failed to load security settings: $e', e, stack);
    }
    if (KeyNestPlatform.isAndroid) {
      try {
        await AutofillService().setAutoLockDuration(_autoLockSeconds);
      } catch (_) {}
    }
    _loaded = true;
  }

  Future<void> save({int? autoLockSeconds, int? clipboardClearSeconds}) async {
    if (autoLockSeconds != null) {
      _autoLockSeconds = autoLockSeconds;
      if (KeyNestPlatform.isAndroid) {
        unawaited(AutofillService().setAutoLockDuration(autoLockSeconds));
      }
    }
    if (clipboardClearSeconds != null) {
      _clipboardClearSeconds = clipboardClearSeconds;
    }
    try {
      final store = await _store();
      await _writeLock.synchronized(
        () => store.save(
          json.encode({
            'autoLockSeconds': _autoLockSeconds,
            'clipboardClearSeconds': _clipboardClearSeconds,
          }),
        ),
      );
    } catch (e, stack) {
      _logger.warning('Failed to save security settings: $e', e, stack);
    }
  }
}

const MethodChannel _miscChannel = MethodChannel('app.keynest/misc');

/// Session events sent by the Windows runner, see flutter_window.cpp.
const MethodChannel _systemChannel = MethodChannel('app.keynest/system');

/// Secure Clipboard helper that automatically clears sensitive secrets (passwords, TOTP, cards)
/// after a configured timeout (defaults to 30 seconds), matching industry standards.
class KeyNestClipboard {
  static Timer? _clearTimer;
  static int _copyGeneration = 0;

  /// Central method to copy sensitive content (passwords, TOTP, cards, CVV, PIN).
  /// Marks the clipboard content with ClipDescription.EXTRA_IS_SENSITIVE on Android 13+,
  /// sets an auto-clear timer, and clears ONLY if the clipboard still holds the exact copied secret.
  static Future<void> copySensitive(
    BuildContext? context,
    String text, {
    String label = 'Item',
    int? customSeconds,
    bool showToast = true,
  }) async {
    if (text.isEmpty) {
      return;
    }

    _clearTimer?.cancel();
    final currentGen = ++_copyGeneration;
    final clearSec =
        customSeconds ?? SecuritySettingsStore.instance.clipboardClearSeconds;

    bool nativeDone = false;
    if (KeyNestPlatform.isAndroid ||
        KeyNestPlatform.isIOS ||
        KeyNestPlatform.isMacOS ||
        KeyNestPlatform.isWindows) {
      try {
        final res = await _miscChannel.invokeMethod<bool>(
          'setSensitiveClipboard',
          {'text': text, 'label': label, 'clearSeconds': clearSec},
        );
        nativeDone = res == true;
      } catch (e) {
        _logger.fine(
          'Native sensitive clipboard channel failed/unavailable: $e',
        );
      }
    }
    if (!nativeDone) {
      await Clipboard.setData(ClipboardData(text: text));
    }

    if (context != null && showToast && context.mounted) {
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(
                KeyNestSymbols.checkCircleFilled,
                // Snack bars are dark in both themes.
                color: KeyNestTokens.primaryAccent,
                size: 20,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  clearSec > 0
                      ? appLoc.copiedAutoClear(label, clearSec)
                      : appLoc.copiedLabelToClipboard(label),
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
          duration: Duration(
            seconds: clearSec > 0 && clearSec < 4 ? clearSec : 3,
          ),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(KeyNestTokens.radiusCompact),
          ),
        ),
      );
    }

    if (clearSec > 0) {
      _clearTimer = Timer(Duration(seconds: clearSec), () async {
        try {
          if (_copyGeneration == currentGen) {
            final currentClip = await Clipboard.getData(Clipboard.kTextPlain);
            // Verify that the clipboard still holds the exact value we copied.
            // If the user copied something else in another app, do not wipe it!
            // Android 10+ returns no clip to an app without input focus, which
            // is the normal case here (the user switched away to paste). An
            // unreadable clipboard must still be cleared, otherwise the
            // secret stays there indefinitely despite the promised timeout.
            final unreadableInBackground =
                KeyNestPlatform.isAndroid && currentClip?.text == null;
            if (currentClip?.text == text || unreadableInBackground) {
              if (KeyNestPlatform.isAndroid) {
                try {
                  await _miscChannel.invokeMethod('clearClipboardIfMatches', {
                    'text': text,
                  });
                } catch (_) {}
              }
              await Clipboard.setData(const ClipboardData(text: ''));
              _logger.info(
                'Auto-cleared sensitive secret from clipboard after ${clearSec}s',
              );
            } else {
              _logger.fine(
                'Clipboard contents changed since sensitive copy, skipping auto-clear',
              );
            }
          }
        } catch (e) {
          _logger.warning('Failed to auto-clear clipboard: $e');
        }
      });
    }
  }

  /// Copies non-sensitive content (usernames, URLs) without auto-clearing or sensitive flags.
  static Future<void> copyNonSensitive(
    BuildContext? context,
    String text, {
    String label = 'Item',
    bool showToast = true,
  }) async {
    if (text.isEmpty) {
      return;
    }

    await Clipboard.setData(ClipboardData(text: text));

    if (context != null && showToast && context.mounted) {
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(
                KeyNestSymbols.checkCircleFilled,
                // Snack bars are dark in both themes.
                color: KeyNestTokens.primaryAccent,
                size: 20,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  appLoc.copiedLabelToClipboard(label),
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(KeyNestTokens.radiusCompact),
          ),
        ),
      );
    }
  }

  /// Default copy entry point preserving backwards compatibility.
  static Future<void> copy(
    BuildContext? context,
    String text, {
    String label = 'Item',
    int? customSeconds,
    bool showToast = true,
    bool isSensitive = true,
  }) {
    if (isSensitive) {
      return copySensitive(
        context,
        text,
        label: label,
        customSeconds: customSeconds,
        showToast: showToast,
      );
    } else {
      return copyNonSensitive(
        context,
        text,
        label: label,
        showToast: showToast,
      );
    }
  }

  static void clearNow() {
    _clearTimer?.cancel();
    _copyGeneration++;
    if (KeyNestPlatform.isAndroid) {
      unawaited(
        _miscChannel
            .invokeMethod<void>('clearClipboardIfMatches', {'text': null})
            .catchError((Object _) {}),
      );
    }
    Clipboard.setData(const ClipboardData(text: ''));
  }
}

/// Central facade for application security services.
class SecurityService {
  SecurityService._();

  /// Central method for copying sensitive secrets (passwords, TOTP, card details, PIN, CVV)
  /// to the clipboard. On Android 13+, marks the clip with ClipDescription.EXTRA_IS_SENSITIVE,
  /// auto-clears after a default 30 seconds, and only clears if the clipboard still holds
  /// the copied secret.
  static Future<void> copySensitive(
    BuildContext? context,
    String text, {
    String label = 'Item',
    int? customSeconds,
    bool showToast = true,
  }) => KeyNestClipboard.copySensitive(
    context,
    text,
    label: label,
    customSeconds: customSeconds,
    showToast: showToast,
  );

  /// Central method for copying non-sensitive text (usernames, URLs) without auto-clear
  /// or sensitive flags.
  static Future<void> copyNonSensitive(
    BuildContext? context,
    String text, {
    String label = 'Item',
    bool showToast = true,
  }) => KeyNestClipboard.copyNonSensitive(
    context,
    text,
    label: label,
    showToast: showToast,
  );
}

/// Manages app lifecycle events (backgrounding, pausing) and enforces vault auto-lock.
class SecurityLifecycleManager with WidgetsBindingObserver {
  SecurityLifecycleManager._();
  static final SecurityLifecycleManager instance = SecurityLifecycleManager._();

  DateTime? pausedAt;
  DateTime? lastInteractionAt;
  Timer? inactivityCheckTimer;
  Timer? _backgroundLockTimer;
  KdbxBloc? _kdbxBloc;
  GlobalKey<NavigatorState>? _navigatorKey;
  bool _initialized = false;

  void dispose() {
    inactivityCheckTimer?.cancel();
    inactivityCheckTimer = null;
    _backgroundLockTimer?.cancel();
    _backgroundLockTimer = null;
  }

  void init({
    required KdbxBloc kdbxBloc,
    required GlobalKey<NavigatorState> navigatorKey,
  }) {
    _kdbxBloc = kdbxBloc;
    _navigatorKey = navigatorKey;
    lastInteractionAt = DateTime.now();
    if (!_initialized) {
      WidgetsBinding.instance.addObserver(this);
      _initialized = true;
      SecuritySettingsStore.instance.load();
      if (KeyNestPlatform.isWindows) {
        _systemChannel.setMethodCallHandler(_handleSystemCall);
      }
    }
    _startIdleWatch();
  }

  /// Whether sitting idle in the foreground locks the vault.
  ///
  /// Enabled on desktop only: a desktop window can stay focused and unlocked
  /// for hours on an unattended machine, and never passes through the
  /// lifecycle states that drive locking on mobile. Mobile behaviour is
  /// unchanged (the vault locks only after the app was backgrounded).
  @visibleForTesting
  bool foregroundIdleLockEnabled = KeyNestPlatform.isDesktop;

  bool _idleWatchStarted = false;

  /// Set when "lock immediately" already locked the vault for the current
  /// background period, so resuming does not lock a second time.
  bool _lockedInBackground = false;

  void _noteInteraction([Object? _]) {
    lastInteractionAt = DateTime.now();
  }

  bool _noteKeyEvent(KeyEvent event) {
    lastInteractionAt = DateTime.now();
    return false; // never consume the event
  }

  /// Starts tracking pointer and keyboard activity and periodically checks
  /// whether the configured auto-lock time has passed without any.
  void _startIdleWatch() {
    if (_idleWatchStarted || !foregroundIdleLockEnabled) {
      return;
    }
    _idleWatchStarted = true;
    GestureBinding.instance.pointerRouter.addGlobalRoute(_noteInteraction);
    HardwareKeyboard.instance.addHandler(_noteKeyEvent);
    inactivityCheckTimer?.cancel();
    inactivityCheckTimer = Timer.periodic(
      const Duration(seconds: 5),
      (_) => _checkForegroundInactivity(),
    );
  }

  void _checkForegroundInactivity() {
    if (!foregroundIdleLockEnabled) {
      // Mobile: auto-lock applies strictly when the app has been backgrounded.
      return;
    }
    final timeout = SecuritySettingsStore.instance.autoLockSeconds;
    // 0 means "lock when leaving the app" and negative means "never": neither
    // describes an idle period.
    if (timeout <= 0) {
      return;
    }
    if (pausedAt != null) {
      // Unfocused or hidden: the background timer is in charge.
      return;
    }
    final last = lastInteractionAt;
    if (last == null) {
      return;
    }
    final kdbxBloc = _kdbxBloc;
    final hasOpenVault = kdbxBloc == null
        ? QuickUnlockStorage.hasSessionCredentials
        : kdbxBloc.openedFilesKdbx.isNotEmpty;
    if (!hasOpenVault) {
      return;
    }
    final idle = DateTime.now().difference(last).inSeconds;
    if (idle >= timeout) {
      _logger.info('Idle auto-lock triggered ($idle s >= $timeout s).');
      lastInteractionAt = DateTime.now();
      _lockVaultNow();
    }
  }

  @visibleForTesting
  void checkForegroundInactivityForTesting() => _checkForegroundInactivity();

  /// Evaluates whether the auto-lock timeout has elapsed since the app was paused/backgrounded.
  /// If expired, executes the lock operation and returns true.
  bool checkAutoLock({DateTime? nativeActiveTime}) {
    final paused = pausedAt;
    if (paused != null) {
      DateTime effectivePaused = paused;
      if (nativeActiveTime != null &&
          nativeActiveTime.isAfter(effectivePaused)) {
        effectivePaused = nativeActiveTime;
      }
      final timeout = SecuritySettingsStore.instance.autoLockSeconds;
      if (timeout >= 0) {
        final diff = DateTime.now().difference(effectivePaused).inSeconds;
        if (timeout == 0 || diff >= timeout) {
          _logger.info(
            'Vault auto-lock timeout triggered ($diff s >= $timeout s)',
          );
          pausedAt = null;
          _lockVaultNow();
          return true;
        }
      }
    }
    return false;
  }

  /// Asynchronous version of [checkAutoLock] that awaits vault closure and lock navigation
  /// so callers (such as incoming autofill requests) do not race against [_lockVaultNow].
  Future<bool> checkAutoLockAsync({DateTime? nativeActiveTime}) async {
    final paused = pausedAt;
    if (paused != null) {
      DateTime effectivePaused = paused;
      if (nativeActiveTime != null &&
          nativeActiveTime.isAfter(effectivePaused)) {
        effectivePaused = nativeActiveTime;
      }
      final timeout = SecuritySettingsStore.instance.autoLockSeconds;
      if (timeout >= 0) {
        final diff = DateTime.now().difference(effectivePaused).inSeconds;
        if (timeout == 0 || diff >= timeout) {
          _logger.info(
            'Vault auto-lock timeout triggered ($diff s >= $timeout s)',
          );
          pausedAt = null;
          await _lockVaultNow();
          return true;
        }
      }
    }
    return false;
  }

  void lockVault() => _lockVaultNow();

  /// The computer was locked, is going to sleep or switched to another user.
  ///
  /// Someone else may sit down at it next, so this locks without waiting for
  /// the idle time. Only "Never" keeps the vault open.
  void handleSystemLocked() {
    if (SecuritySettingsStore.instance.autoLockSeconds < 0) {
      return;
    }
    final kdbxBloc = _kdbxBloc;
    final hasOpenVault = kdbxBloc == null
        ? QuickUnlockStorage.hasSessionCredentials
        : kdbxBloc.openedFilesKdbx.isNotEmpty;
    if (!hasOpenVault) {
      return;
    }
    _logger.info('Session locked or suspended; locking vaults.');
    _lockVaultNow();
  }

  Future<void> _handleSystemCall(MethodCall call) async {
    if (call.method == 'systemLocked') {
      handleSystemLocked();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _logger.finer('AppLifecycleState changed: $state');
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive ||
        state == AppLifecycleState.hidden) {
      // Only record the pause timestamp if we were not already paused/inactive/hidden.
      // This prevents the foreground-entry `inactive` event from wiping out the background elapsed time!
      if (pausedAt == null) {
        pausedAt = DateTime.now();
        if (_kdbxBloc != null) {
          unawaited(
            KeyNestCloudSyncManager.instance.flushPendingSync(_kdbxBloc!),
          );
        }
        final timeout = SecuritySettingsStore.instance.autoLockSeconds;
        _backgroundLockTimer?.cancel();
        if (timeout > 0) {
          _backgroundLockTimer = Timer(Duration(seconds: timeout), () {
            if (pausedAt != null) {
              _logger.info(
                'Background auto-lock timer elapsed (${timeout}s); locking vaults in RAM.',
              );
              pausedAt = null;
              _lockVaultNow();
            }
          });
        }
      }
      // "Lock immediately": once the app is really in the background (not
      // merely `inactive`, which also covers system dialogs and biometric
      // prompts) lock now, so the decrypted vault does not stay in memory
      // until the next resume. Resuming would lock anyway, so what the user
      // sees is unchanged.
      if (pausedAt != null &&
          !_lockedInBackground &&
          state != AppLifecycleState.inactive &&
          SecuritySettingsStore.instance.autoLockSeconds == 0) {
        _logger.info('Immediate auto-lock: app moved to the background.');
        _lockedInBackground = true;
        _lockVaultNow();
      }
    } else if (state == AppLifecycleState.resumed) {
      _backgroundLockTimer?.cancel();
      _backgroundLockTimer = null;
      final paused = pausedAt;
      pausedAt = null;
      lastInteractionAt = DateTime.now();
      final alreadyLocked = _lockedInBackground;
      _lockedInBackground = false;
      if (paused != null && !alreadyLocked) {
        final timeout = SecuritySettingsStore.instance.autoLockSeconds;
        if (timeout >= 0) {
          final diff = DateTime.now().difference(paused).inSeconds;
          if (timeout == 0 || diff >= timeout) {
            _logger.info(
              'Vault auto-lock timeout triggered ($diff s >= $timeout s)',
            );
            _lockVaultNow();
            return;
          }
        }
      }
      if (_kdbxBloc != null) {
        unawaited(
          KeyNestCloudSyncManager.instance.recoverPendingSync(_kdbxBloc!),
        );
      }
      QuickUnlockStorage.touchSession();
      if (KeyNestPlatform.isAndroid) {
        unawaited(AutofillService().touchActive());
      }
    }
  }

  Future<void>? _locking;

  /// Several triggers can fire for one event (screen lock and lost focus, for
  /// example). They share one run, so there is one lock screen.
  Future<void> _lockVaultNow() => _locking ??= _lockVault().whenComplete(
    () => _locking = null,
  );

  Future<void> _lockVault() async {
    final kdbxBloc = _kdbxBloc;
    final navKey = _navigatorKey;

    _logger.info('Auto-locking vault due to security policy.');
    KeyNestClipboard.clearNow();
    QuickUnlockStorage.clearSession();
    KeyNestPendingLoginMemory.instance.clear();
    if (KeyNestPlatform.isAndroid) {
      unawaited(AutofillService().clearCredentials());
      unawaited(AutofillService().clearPendingSaveRequest());
    }
    // Starts writing what is pending. The lock screen does not wait for that:
    // on a slow drive the vault would stay readable. Unlocking waits instead.
    final closing = kdbxBloc?.closeAllFiles(clearQuickUnlock: false);
    closing?.ignore(); // Awaited below, after the lock screen is up.
    var isAutofill = false;
    if (KeyNestPlatform.isAndroid) {
      try {
        isAutofill = await AutofillService().hasPendingAutofillRequest();
      } catch (_) {}
    }
    navKey?.currentState?.pushAndRemoveUntil(
      LockedScreen.route(isAutofill: isAutofill),
      (_) => false,
    );
    await closing;
  }
}
