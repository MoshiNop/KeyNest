import 'dart:async';

import 'package:autofill_service/autofill_service.dart';
import 'package:flutter/material.dart';
import 'package:keynest/bloc/app_data.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/cloud_storage/cloud_storage_bloc.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/services/autofill_resume_helper.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/main_app_scaffold.dart';
import 'package:keynest/ui/screens/onboarding/onboarding.dart';
import 'package:keynest/ui/screens/select_file_screen.dart';
import 'package:keynest/ui/widgets/keynest_notice.dart';
import 'package:keynest/ui/widgets/primary_button.dart';
import 'package:keynest/utils/biometric_lifecycle_tracker.dart';
import 'package:keynest/utils/platform.dart';
import 'package:logging/logging.dart';
import 'package:provider/provider.dart';

final _logger = Logger('locked_screen');

class LockedScreen extends StatefulWidget {
  const LockedScreen({super.key, this.isAutofill = false});

  final bool isAutofill;

  static MaterialPageRoute<void> route({bool isAutofill = false}) =>
      MaterialPageRoute<void>(
        settings: const RouteSettings(name: '/lock'),
        builder: (context) => LockedScreen(isAutofill: isAutofill),
      );

  @override
  State<LockedScreen> createState() => _LockedScreenState();
}

class _LockedScreenState extends State<LockedScreen> {
  bool _isUnlocking = false;
  bool _hasFilled = false;
  String? _errorMessage;
  bool _supportsBiometrics = false;

  /// Whether any vault can be opened with biometrics at all.
  bool _isEnrolled = false;

  @override
  void initState() {
    super.initState();
    final kdbxBloc = context.read<KdbxBloc>();
    final appData = kdbxBloc.appDataBloc.store.cachedValue;
    if (appData != null && appData.previousFiles.isEmpty) {
      _logger.warning(
        'LockedScreen opened with no previous files. Redirecting to onboarding.',
      );
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          Navigator.of(context).pushReplacement(
            OnboardingScreen.route(),
          );
        }
      });
      return;
    }

    kdbxBloc.quickUnlockStorage.supportsBiometricKeyStore().then((supported) {
      if (mounted) {
        setState(() => _supportsBiometrics = supported);
      }
    });

    final hasBiometricsEnrolled = KdbxBloc.hasVaultWithBiometricsEnrolled(
      appData,
    );
    _isEnrolled = hasBiometricsEnrolled;

    if (hasBiometricsEnrolled) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _attemptQuickUnlock();
        }
      });
    }
  }

  Future<void> _attemptQuickUnlock() async {
    if (_isUnlocking) {
      return;
    }
    final loc = AppLocalizations.of(context);
    final kdbxBloc = context.read<KdbxBloc>();
    final appData =
        kdbxBloc.appDataBloc.store.cachedValue ??
        await kdbxBloc.appDataBloc.store.load();
    if (!mounted) {
      return;
    }
    if (appData.previousFiles.isEmpty) {
      _logger.info('No existing previous files. Redirecting to onboarding.');
      if (mounted) {
        Navigator.of(context).pushReplacement(
          OnboardingScreen.route(),
        );
      }
      return;
    }
    if (!KdbxBloc.hasVaultWithBiometricsEnrolled(appData)) {
      _logger.fine('No vaults have biometric quick unlock enrolled.');
      return;
    }
    setState(() {
      _isUnlocking = true;
      _errorMessage = null;
    });

    BiometricLifecycleTracker.instance.start('post_auth_entry');
    BiometricLifecycleTracker.instance.mark(
      'post_auth_entry',
      'biometric_prompt_start',
    );

    var navigatedAway = false;
    try {
      // This screen appears while the vaults are still being written. They
      // count as open until then.
      if (kdbxBloc.isClosingAllFiles) {
        await kdbxBloc.waitUntilFilesClosed();
      }
      final hasPendingAutofill =
          widget.isAutofill ||
          (KeyNestPlatform.isAndroid &&
              await AutofillService().hasPendingAutofillRequest());
      var isSilentValid = kdbxBloc.canSilentQuickUnlock();
      if (!isSilentValid && KeyNestPlatform.isAndroid && hasPendingAutofill) {
        await kdbxBloc.trySilentRestoreAndUnlock(loc);
        isSilentValid =
            kdbxBloc.canSilentQuickUnlock() ||
            kdbxBloc.openedFilesKdbx.isNotEmpty;
      }
      final opened = kdbxBloc.openedFilesKdbx.isNotEmpty
          ? kdbxBloc.openedFilesKdbx.length
          : await kdbxBloc.reopenQuickUnlock(loc, null, isSilentValid);
      _logger.info(
        'Quick unlock completed: opened=$opened, silent=$isSilentValid, hasOpenedFiles=${kdbxBloc.openedFilesKdbx.isNotEmpty}',
      );
      if ((opened > 0 || kdbxBloc.openedFilesKdbx.isNotEmpty) && mounted) {
        navigatedAway = true;
        BiometricLifecycleTracker.instance.mark(
          'post_auth_entry',
          'navigation_start',
        );
        if (hasPendingAutofill && mounted) {
          _hasFilled = true;
          await AutofillResumeHelper.resumeAutofill(context, kdbxBloc);
          return;
        }
        if (mounted) {
          unawaited(
            Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(
              MainAppScaffold.route(),
              (_) => false,
            ),
          );
        }
        return;
      }
      if (mounted) {
        setState(
          () => _errorMessage =
              'That did not unlock KeyNest. Try again, or enter your master password.',
        );
      }
    } catch (e) {
      _logger.warning('Quick unlock failed: $e');
      if (mounted) {
        setState(() {
          _errorMessage = 'Biometric authentication was cancelled or failed.';
        });
      }
    } finally {
      if (mounted && !navigatedAway) {
        setState(() => _isUnlocking = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final hasQuickUnlock = context.select<KdbxBloc, bool>(
      (bloc) => bloc.hasQuickUnlockOpen(),
    );
    final hasQuick = hasQuickUnlock || (_supportsBiometrics && _isEnrolled);

    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop && widget.isAutofill && !_hasFilled) {
          AutofillService().cancelAutofill();
        }
      },
      child: Scaffold(
        backgroundColor: isDark
            ? KeyNestTokens.darkBackground
            : KeyNestTokens.lightBackground,
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 360),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: Center(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 16,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            KeyNestEntrance(
                              child: KeyNestShapeIcon(
                                size: 124,
                                shape: KeyNestShape.cookie,
                                // Loader and padlock take up the same room, so
                                // nothing jumps when one replaces the other.
                                child: AnimatedSwitcher(
                                  duration: KeyNestMotion.duration(
                                    context,
                                    KeyNestMotion.effects,
                                  ),
                                  child: _isUnlocking
                                      ? const KeyNestLoader(size: 44)
                                      : Icon(
                                          KeyNestSymbols.lock,
                                          size: 48,
                                          color: KeyNestHue.indigo.content(
                                            isDark,
                                          ),
                                        ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 32),
                            Text(
                              'KeyNest is locked',
                              textAlign: TextAlign.center,
                              style: theme.textTheme.headlineMedium,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Unlock to see your passwords and items.',
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodyLarge?.copyWith(
                                color: KeyNestTokens.textSecondaryFor(isDark),
                              ),
                            ),
                            if (_errorMessage != null) ...[
                              const SizedBox(height: 24),
                              KeyNestNotice(
                                message: _errorMessage!,
                                tone: KeyNestSemanticTone.error,
                              ),
                            ],
                            SizedBox(height: _errorMessage == null ? 40 : 24),
                            // Action buttons
                            if (hasQuick) ...[
                              SizedBox(
                                width: double.infinity,
                                child: PrimaryButton(
                                  onPressed: _isUnlocking
                                      ? null
                                      : _attemptQuickUnlock,
                                  icon: const Icon(
                                    KeyNestSymbols.fingerprint,
                                    size: 22,
                                  ),
                                  child: const Text('Unlock with Biometrics'),
                                ),
                              ),
                              const SizedBox(height: 12),
                              SizedBox(
                                width: double.infinity,
                                child: OutlinedButton.icon(
                                  onPressed: _openMasterPassword,
                                  icon: const Icon(
                                    KeyNestSymbols.key,
                                    size: 20,
                                  ),
                                  label: const Text('Enter Master Password'),
                                ),
                              ),
                            ] else ...[
                              SizedBox(
                                width: double.infinity,
                                child: PrimaryButton(
                                  onPressed: _openMasterPassword,
                                  icon: const Icon(KeyNestSymbols.lockOpen),
                                  child: Text(loc.unlock),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
                    child: Center(
                      child: TextButton(
                        onPressed: () async {
                          final bloc = context.read<KdbxBloc>();
                          // Biometric unlock of the other vaults stays set up.
                          await bloc.closeAllFiles(clearQuickUnlock: false);
                          if (context.mounted) {
                            await SelectFileScreen.navigate(
                              context,
                              skipQuickUnlock: true,
                            );
                          }
                        },
                        child: const Text('Open a different vault'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _openMasterPassword() {
    final appData = context.read<AppData>();
    final cloudBloc = context.read<CloudStorageBloc>();
    if (appData.previousFiles.isNotEmpty) {
      final mostRecent = appData.previousFiles.last.toFileSource(cloudBloc);
      Navigator.of(context).push(CredentialsScreen.route(mostRecent));
    } else {
      SelectFileScreen.navigate(context, skipQuickUnlock: true);
    }
  }
}
