import 'package:flutter/widgets.dart';
import 'package:keynest/bloc/analytics.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/services/keynest_pending_login_memory.dart';
import 'package:keynest/services/security_service.dart';
import 'package:keynest/ui/screens/locked_screen.dart';
import 'package:provider/provider.dart';

/// Locks all vaults: the one path behind every "Lock" button, so that none of
/// them leaves a copied password or a running save behind.
Future<void> keyNestLockVaults(BuildContext context) async {
  context.read<Analytics>().events.trackActionPressed(action: 'lockFiles');
  final navigator = Navigator.of(context, rootNavigator: true);
  final kdbxBloc = context.read<KdbxBloc>();
  KeyNestClipboard.clearNow();
  QuickUnlockStorage.clearSession();
  KeyNestPendingLoginMemory.instance.clear();
  if (kdbxBloc.isSaving) {
    try {
      await kdbxBloc.waitForPendingSaves();
    } catch (_) {
      // Reported by the save itself. Locking must go ahead.
    }
  }
  await kdbxBloc.closeAllFiles(clearQuickUnlock: false);
  await navigator.pushAndRemoveUntil(LockedScreen.route(), (_) => false);
}
