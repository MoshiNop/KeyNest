import 'dart:async';
import 'dart:math' as math;
import 'package:autofill_service/autofill_service.dart';
import 'package:autofill_shared/credential_matcher.dart';
import 'package:flutter/material.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/services/keynest_dynamic_icon_service.dart';
import 'package:keynest/services/keynest_pending_login_memory.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/locked_screen.dart';
import 'package:keynest/ui/screens/password_generator.dart';
import 'package:keynest/ui/screens/select_file_screen.dart';
import 'package:keynest/ui/widgets/keynest_destination_picker.dart';
import 'package:keynest/ui/widgets/keynest_popup_menu.dart';
import 'package:keynest/utils/dialog_utils.dart';
import 'package:keynest/utils/entry_totp_helper.dart';
import 'package:keynest/utils/item_type_helper.dart';
import 'package:keynest/utils/password_generator.dart';
import 'package:logging/logging.dart';
import 'package:provider/provider.dart';

final _logger = Logger('keynest_autofill_sheet');

enum _AutofillViewMode { suggested, allLogins }

/// Asks before a login is filled into a site it does not belong to. Pops true
/// if it should be filled in anyway.
class AutofillOriginWarningDialog extends StatelessWidget {
  const AutofillOriginWarningDialog({
    super.key,
    required this.entryUrl,
    required this.target,
  });

  final String entryUrl;
  final String target;

  @override
  Widget build(BuildContext context) => AlertDialog(
    insetPadding: KeyNestDialogDefaults.insetPadding,
    constraints: KeyNestDialogDefaults.constraints,
    icon: const Center(
      child: KeyNestShapeIcon(
        icon: KeyNestSymbols.warning,
        hue: KeyNestHue.amber,
        shape: KeyNestShape.gem,
        size: 64,
      ),
    ),
    title: const Text('Website Mismatch Warning'),
    scrollable: true,
    content: Text(
      'This login is saved for "$entryUrl", but you are currently filling into "$target".\n\n'
      'Filling credentials into an unrelated website may expose your password to phishing or unintended recipients.\n\n'
      'Are you sure you want to fill this credential into $target?',
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.of(context).pop(false),
        child: const Text('Cancel'),
      ),
      FilledButton(
        style: keyNestDangerButton,
        onPressed: () => Navigator.of(context).pop(true),
        child: const Text('Fill Anyway'),
      ),
    ],
  );
}

class KeyNestAutofillSheet extends StatefulWidget {
  const KeyNestAutofillSheet({
    super.key,
    required this.kdbxBloc,
    this.onClose,
  });

  final KdbxBloc kdbxBloc;
  final VoidCallback? onClose;

  static Route<void> route({required KdbxBloc kdbxBloc}) {
    return PageRouteBuilder<void>(
      opaque: false,
      barrierDismissible: true,
      barrierColor: Colors.black54,
      transitionDuration: KeyNestTokens.durationScreenEnter,
      reverseTransitionDuration: KeyNestTokens.durationNormal,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: KeyNestTokens.fastOutSlowIn,
          reverseCurve: Curves.easeInCubic,
        );
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.0, 0.06),
            end: Offset.zero,
          ).animate(curved),
          child: FadeTransition(
            opacity: curved,
            child: child,
          ),
        );
      },
      pageBuilder: (context, anim, secAnim) {
        return Provider<KdbxBloc>.value(
          value: kdbxBloc,
          child: KeyNestAutofillSheet(
            kdbxBloc: kdbxBloc,
            onClose: () {
              Navigator.of(context).pop();
            },
          ),
        );
      },
    );
  }

  @override
  State<KeyNestAutofillSheet> createState() => _KeyNestAutofillSheetState();
}

class _KeyNestAutofillSheetState extends State<KeyNestAutofillSheet> {
  AutofillMetadata? _metadata;
  List<CredentialRequest> _requests = [];
  bool _isLoading = true;
  bool _hasFilled = false;
  _AutofillViewMode _viewMode = _AutofillViewMode.suggested;
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  // Vault and Folder Navigation Filter (null = All Vaults / All Folders)
  KdbxFile? _selectedNavVault;
  KdbxGroup? _selectedNavGroup;

  // New Login Form State & Focus Management for Keyboard Resizing
  bool _isCreatingNewLogin = false;
  bool _isSavingNewLogin = false;
  String? _newLoginErrorMessage;
  final ScrollController _newLoginScrollController = ScrollController();
  final FocusNode _newTitleFocusNode = FocusNode();
  final FocusNode _newUrlFocusNode = FocusNode();
  final FocusNode _newUsernameFocusNode = FocusNode();
  final FocusNode _newPasswordFocusNode = FocusNode();
  final TextEditingController _newTitleController = TextEditingController();
  final TextEditingController _newUrlController = TextEditingController();
  final TextEditingController _newUsernameController = TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  bool _obscureNewPassword = true;
  KdbxFile? _newSelectedFile;
  KdbxGroup? _newSelectedGroup;
  Timer? _scrollDebounceTimer;

  // Caching to eliminate repeated database traversal during keyboard animations
  Set<String>? _cachedAllUsernames;
  List<String>? _cachedUsernameSuggestions;
  String? _lastQueryForSuggestions;
  KdbxFile? _cachedFolderOptionsFile;
  List<({KdbxGroup group, String name, int depth})>? _cachedFolderOptions;

  void _invalidateCaches() {
    _cachedAllUsernames = null;
    _cachedUsernameSuggestions = null;
    _lastQueryForSuggestions = null;
    _cachedFolderOptionsFile = null;
    _cachedFolderOptions = null;
  }

  @override
  void initState() {
    super.initState();
    _newTitleFocusNode.addListener(_onFieldFocused);
    _newUrlFocusNode.addListener(_onFieldFocused);
    _newPasswordFocusNode.addListener(_onFieldFocused);
    _newUsernameFocusNode.addListener(_onFieldFocused);
    _loadAutofillMetadata();
  }

  FocusNode? _getActiveFieldFocusNode() {
    if (_newTitleFocusNode.hasFocus) {
      return _newTitleFocusNode;
    }
    if (_newUrlFocusNode.hasFocus) {
      return _newUrlFocusNode;
    }
    if (_newUsernameFocusNode.hasFocus) {
      return _newUsernameFocusNode;
    }
    if (_newPasswordFocusNode.hasFocus) {
      return _newPasswordFocusNode;
    }
    return null;
  }

  void _onFieldFocused() {
    final activeNode = _getActiveFieldFocusNode();
    if (activeNode == null) {
      return;
    }

    _scrollDebounceTimer?.cancel();
    // Debounce ensureVisible to allow keyboard insets and AnimatedContainer to settle
    // smoothly without clashing animations or scroll controller fighting
    _scrollDebounceTimer = Timer(const Duration(milliseconds: 150), () {
      if (!mounted || !_newLoginScrollController.hasClients) {
        return;
      }
      final fieldContext = activeNode.context;
      if (fieldContext != null && fieldContext.mounted) {
        Scrollable.ensureVisible(
          fieldContext,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
        );
      }
    });
  }

  @override
  void dispose() {
    _scrollDebounceTimer?.cancel();
    _searchController.dispose();
    _newTitleFocusNode.removeListener(_onFieldFocused);
    _newUrlFocusNode.removeListener(_onFieldFocused);
    _newPasswordFocusNode.removeListener(_onFieldFocused);
    _newUsernameFocusNode.removeListener(_onFieldFocused);
    _newPasswordFocusNode.dispose();
    _newUsernameFocusNode.dispose();
    _newTitleFocusNode.dispose();
    _newUrlFocusNode.dispose();
    _newLoginScrollController.dispose();
    _newTitleController.dispose();
    _newUrlController.dispose();
    _newUsernameController.dispose();
    _newPasswordController.dispose();
    super.dispose();
  }

  Future<void> _loadAutofillMetadata() async {
    try {
      if (widget.kdbxBloc.autofillEnabledFilesKdbx.isEmpty &&
          widget.kdbxBloc.canSilentQuickUnlock() &&
          mounted) {
        final loc = AppLocalizations.of(context);
        await widget.kdbxBloc.reopenQuickUnlock(loc, null, true);
      }
      final reqInfo = await AutofillService().getAutofillRequestInfo();
      final meta = await AutofillService().getAutofillMetadata();
      final reqs = <CredentialRequest>[];

      if (meta != null) {
        for (final domain in meta.webDomains) {
          if (domain.domain.isNotEmpty) {
            final scheme =
                (domain.scheme != null && domain.scheme!.trim().isNotEmpty)
                ? domain.scheme!.trim().toLowerCase()
                : 'https';
            reqs.add(CredentialRequest.web('$scheme://${domain.domain}'));
          }
        }

        for (final pkg in meta.packageNames) {
          if (pkg.isNotEmpty) {
            reqs.add(CredentialRequest.application(pkg));
          }
        }
      }

      if (!reqInfo.forcePicker &&
          reqInfo.selectedEntryId != null &&
          widget.kdbxBloc.autofillEnabledFilesKdbx.isNotEmpty) {
        KdbxEntry? selectedEntry;
        for (final file in widget.kdbxBloc.autofillEnabledFilesKdbx) {
          for (final entry in file.body.rootGroup.getAllEntries()) {
            if (!entry.isInRecycleBin() &&
                entry.uuid.uuid == reqInfo.selectedEntryId) {
              selectedEntry = entry;
              break;
            }
          }
          if (selectedEntry != null) {
            break;
          }
        }
        if (selectedEntry != null && mounted) {
          _metadata = meta;
          _requests = reqs;
          await widget.kdbxBloc.syncAndroidAutofillStore(immediate: true);
          if (mounted) {
            await _fillEntry(selectedEntry);
          }
          return;
        }
      }

      if (mounted) {
        setState(() {
          _metadata = meta;
          _requests = reqs;
          _isLoading = false;
          if (reqInfo.forcePicker) {
            _viewMode = _AutofillViewMode.allLogins;
          }
        });
      }
    } catch (e, stack) {
      _logger.warning('Failed to load autofill metadata', e, stack);
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  List<
    ({
      KdbxEntry entry,
      CredentialMatchQuality? quality,
      int score,
      bool isCarryover,
    })
  >
  _getMatchingEntries() {
    final matcher = CredentialMatcher.instance;
    final results =
        <
          ({
            KdbxEntry entry,
            CredentialMatchQuality? quality,
            int score,
            bool isCarryover,
          })
        >[];

    final openFiles = widget.kdbxBloc.autofillEnabledFilesKdbx;
    final targetContext = _formatTargetTitle();
    final remembered = KeyNestPendingLoginMemory.instance.getRemembered(
      targetContext,
    );

    for (final file in openFiles) {
      if (_selectedNavVault != null && file != _selectedNavVault) {
        continue;
      }
      if (_selectedNavGroup != null && _selectedNavGroup!.file != file) {
        continue;
      }
      final entries = _selectedNavGroup != null
          ? _selectedNavGroup!.getAllEntries()
          : file.body.rootGroup.getAllEntries();
      for (final entry in entries) {
        if (entry.isInRecycleBin()) {
          continue;
        }

        final autofillUrls = entry.autofillUrls;
        final rawUrl = entry.getString(KdbxKeyCommon.URL)?.getText()?.trim();
        final allUrls = <String>[...autofillUrls.map((u) => u.toString())];
        if (rawUrl != null && rawUrl.isNotEmpty && !allUrls.contains(rawUrl)) {
          allUrls.add(rawUrl);
        }

        CredentialMatchQuality? matchQuality;
        if (_requests.isNotEmpty) {
          matchQuality = matcher.matchBest(_requests, allUrls);
        }

        final search = _searchQuery.trim().toLowerCase();
        final title = entry.label?.toLowerCase() ?? '';
        final username =
            entry
                .getString(KdbxKeyCommon.USER_NAME)
                ?.getText()
                ?.toLowerCase() ??
            '';
        final url =
            entry.getString(KdbxKeyCommon.URL)?.getText()?.toLowerCase() ?? '';

        final matchesSearch =
            search.isEmpty ||
            title.contains(search) ||
            username.contains(search) ||
            url.contains(search);

        if (!matchesSearch) {
          continue;
        }

        final isCarryover =
            remembered != null &&
            (entry.uuid.uuid == remembered.entryUuid ||
                (username.isNotEmpty &&
                    username == remembered.username.toLowerCase()));

        if (matchQuality != null || isCarryover) {
          int score = 0;
          if (isCarryover) {
            score += 1000; // Step 2 multi-step carryover takes highest priority
          }
          if (matchQuality != null) {
            score += 100 - (matchQuality.index * 20);
          }
          if (search.isNotEmpty && title.startsWith(search)) {
            score += 15;
          }
          results.add((
            entry: entry,
            quality: matchQuality,
            score: score,
            isCarryover: isCarryover,
          ));
        }
      }
    }

    results.sort((a, b) => b.score.compareTo(a.score));
    return results;
  }

  List<
    ({
      KdbxEntry entry,
      CredentialMatchQuality? quality,
      int score,
      bool isCarryover,
    })
  >
  _getAllVaultEntries() {
    final matcher = CredentialMatcher.instance;
    final results =
        <
          ({
            KdbxEntry entry,
            CredentialMatchQuality? quality,
            int score,
            bool isCarryover,
          })
        >[];

    final openFiles = widget.kdbxBloc.autofillEnabledFilesKdbx;
    final targetContext = _formatTargetTitle();
    final remembered = KeyNestPendingLoginMemory.instance.getRemembered(
      targetContext,
    );

    for (final file in openFiles) {
      if (_selectedNavVault != null && file != _selectedNavVault) {
        continue;
      }
      if (_selectedNavGroup != null && _selectedNavGroup!.file != file) {
        continue;
      }
      final entries = _selectedNavGroup != null
          ? _selectedNavGroup!.getAllEntries()
          : file.body.rootGroup.getAllEntries();
      for (final entry in entries) {
        if (entry.isInRecycleBin()) {
          continue;
        }

        final autofillUrls = entry.autofillUrls;
        final rawUrl = entry.getString(KdbxKeyCommon.URL)?.getText()?.trim();
        final allUrls = <String>[...autofillUrls.map((u) => u.toString())];
        if (rawUrl != null && rawUrl.isNotEmpty && !allUrls.contains(rawUrl)) {
          allUrls.add(rawUrl);
        }

        CredentialMatchQuality? matchQuality;
        if (_requests.isNotEmpty) {
          matchQuality = matcher.matchBest(_requests, allUrls);
        }

        final search = _searchQuery.trim().toLowerCase();
        final title = entry.label?.toLowerCase() ?? '';
        final username =
            entry
                .getString(KdbxKeyCommon.USER_NAME)
                ?.getText()
                ?.toLowerCase() ??
            '';
        final url =
            entry.getString(KdbxKeyCommon.URL)?.getText()?.toLowerCase() ?? '';

        final matchesSearch =
            search.isEmpty ||
            title.contains(search) ||
            username.contains(search) ||
            url.contains(search);

        if (!matchesSearch) {
          continue;
        }

        final isCarryover =
            remembered != null &&
            (entry.uuid.uuid == remembered.entryUuid ||
                (username.isNotEmpty &&
                    username == remembered.username.toLowerCase()));

        int score = 0;
        if (isCarryover) {
          score += 1000;
        }
        if (matchQuality != null) {
          score += 100 - (matchQuality.index * 20);
        }
        if (search.isNotEmpty && title.startsWith(search)) {
          score += 15;
        }

        results.add((
          entry: entry,
          quality: matchQuality,
          score: score,
          isCarryover: isCarryover,
        ));
      }
    }

    results.sort((a, b) {
      if (b.score != a.score) {
        return b.score.compareTo(a.score);
      }
      return (a.entry.label ?? '').toLowerCase().compareTo(
        (b.entry.label ?? '').toLowerCase(),
      );
    });
    return results;
  }

  Future<bool> _confirmOriginMismatch(KdbxEntry entry) async {
    final entryUrl =
        entry.getString(KdbxKeyCommon.URL)?.getText()?.trim() ??
        entry.label ??
        'this entry';
    final target = _formatTargetTitle();

    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) =>
          AutofillOriginWarningDialog(entryUrl: entryUrl, target: target),
    );
    return result == true;
  }

  Future<void> _fillEntry(KdbxEntry entry) async {
    // Check origin match: require explicit confirmation if credential belongs to a different website
    if (_requests.isNotEmpty) {
      final autofillUrls = entry.autofillUrls;
      final rawUrl = entry.getString(KdbxKeyCommon.URL)?.getText()?.trim();
      final allUrls = <String>[...autofillUrls];
      if (rawUrl != null && rawUrl.isNotEmpty && !allUrls.contains(rawUrl)) {
        allUrls.add(rawUrl);
      }

      final quality = CredentialMatcher.instance.matchBest(_requests, allUrls);
      final isMatchingOrigin =
          quality == CredentialMatchQuality.host ||
          quality == CredentialMatchQuality.registrableDomain ||
          quality == CredentialMatchQuality.application ||
          quality == CredentialMatchQuality.associatedApplication;

      if (!isMatchingOrigin) {
        final confirmed = await _confirmOriginMismatch(entry);
        if (!confirmed) {
          return;
        }
      }
    }

    final username = entry.getString(KdbxKeyCommon.USER_NAME)?.getText() ?? '';
    final email = entry.getString(KdbxKey('Email'))?.getText()?.trim() ?? '';
    final password = entry.getString(KdbxKeyCommon.PASSWORD)?.getText() ?? '';
    final otp = EntryTotpHelper.getLiveTotpCode(entry);

    final contextKey = _targetContextKey();
    final effectiveContext = contextKey.isNotEmpty
        ? contextKey
        : _formatTargetTitle();

    KeyNestPendingLoginMemory.instance.remember(
      entryUuid: entry.uuid.uuid,
      verifiedContext: effectiveContext,
      username: username.isNotEmpty ? username : email,
    );
    await AutofillService().rememberPendingLogin(
      entryId: entry.uuid.uuid,
      verifiedContext: effectiveContext,
      username: username.isNotEmpty ? username : email,
    );

    try {
      _hasFilled = true;
      QuickUnlockStorage.touchSession();
      unawaited(AutofillService().touchActive());
      await AutofillService().resultWithDataset(
        id: entry.uuid.uuid,
        label: entry.label,
        username: username,
        email: email.isNotEmpty ? email : null,
        password: password,
        otp: otp,
      );
    } catch (e, stack) {
      _logger.warning('Failed to fill credentials', e, stack);
      _hasFilled = false;
    } finally {
      if (mounted) {
        if (!_hasFilled) {
          widget.onClose?.call();
        } else if (Navigator.of(context).canPop()) {
          Navigator.of(context).pop();
        }
      }
    }
  }

  Future<void> _fillCredentialsDirect(
    String username,
    String password, [
    String? otp,
  ]) async {
    try {
      _hasFilled = true;
      QuickUnlockStorage.touchSession();
      unawaited(AutofillService().touchActive());
      await AutofillService().resultWithDataset(
        username: username,
        password: password,
        otp: otp,
      );
    } catch (e, stack) {
      _logger.warning('Failed to fill credentials direct', e, stack);
      _hasFilled = false;
    } finally {
      if (mounted) {
        if (!_hasFilled) {
          widget.onClose?.call();
        } else if (Navigator.of(context).canPop()) {
          Navigator.of(context).pop();
        }
      }
    }
  }

  String _formatTargetTitle() {
    final meta = _metadata;
    if (meta == null) {
      return 'KeyNest Autofill';
    }
    if (meta.webDomains.isNotEmpty) {
      final domain = meta.webDomains.first.domain;
      if (domain.isNotEmpty) {
        return domain;
      }
    }
    if (meta.packageNames.isNotEmpty) {
      final pkg = meta.packageNames.first;
      if (pkg.isNotEmpty) {
        final parts = pkg.split('.');
        if (parts.length >= 2) {
          final candidate = parts.last;
          return candidate[0].toUpperCase() + candidate.substring(1);
        }
        return pkg;
      }
    }
    return 'KeyNest Autofill';
  }

  String _targetContextKey() {
    final meta = _metadata;
    if (meta == null) {
      return '';
    }
    if (meta.webDomains.isNotEmpty) {
      final domain = meta.webDomains.first.domain;
      if (domain.isNotEmpty) {
        return domain;
      }
    }
    if (meta.packageNames.isNotEmpty) {
      final pkg = meta.packageNames.first;
      if (pkg.isNotEmpty) {
        return pkg;
      }
    }
    return '';
  }

  bool _isUnverifiedContext(
    List<
      ({
        KdbxEntry entry,
        CredentialMatchQuality? quality,
        int score,
        bool isCarryover,
      })
    >
    matches,
  ) {
    final meta = _metadata;
    if (meta == null) {
      return false;
    }
    if (meta.webDomains.isNotEmpty && matches.isNotEmpty) {
      final hasExactOrDomain = matches.any(
        (m) =>
            m.quality == CredentialMatchQuality.host ||
            m.quality == CredentialMatchQuality.registrableDomain,
      );
      return !hasExactOrDomain;
    }
    return false;
  }

  String _qualityLabel(CredentialMatchQuality? quality, bool isCarryover) {
    if (isCarryover) {
      return 'Continue Login';
    }
    switch (quality) {
      case CredentialMatchQuality.host:
        return 'Exact Match';
      case CredentialMatchQuality.registrableDomain:
        return 'Domain Match';
      case CredentialMatchQuality.application:
        return 'App Match';
      case CredentialMatchQuality.associatedApplication:
        return 'Associated App';
      case null:
        return 'Vault Login';
    }
  }

  Color _qualityColor(CredentialMatchQuality? quality, bool isCarryover) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return quality == CredentialMatchQuality.host && !isCarryover
        ? KeyNestTokens.successColorFor(isDark)
        : KeyNestTokens.primaryColorFor(isDark);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final suggestedMatches = _isCreatingNewLogin
        ? const <
            ({
              KdbxEntry entry,
              CredentialMatchQuality? quality,
              int score,
              bool isCarryover,
            })
          >[]
        : _getMatchingEntries();
    final allLogins = _isCreatingNewLogin
        ? const <
            ({
              KdbxEntry entry,
              CredentialMatchQuality? quality,
              int score,
              bool isCarryover,
            })
          >[]
        : _getAllVaultEntries();
    final targetTitle = _formatTargetTitle();
    final openedFiles = widget.kdbxBloc.autofillEnabledFilesKdbx;
    final isUnverified =
        !_isCreatingNewLogin && _isUnverifiedContext(suggestedMatches);

    final hasDirectMatches = suggestedMatches.isNotEmpty;
    final effectiveMode = (hasDirectMatches && _searchQuery.isEmpty)
        ? _viewMode
        : _AutofillViewMode.allLogins;
    final displayEntries = effectiveMode == _AutofillViewMode.suggested
        ? suggestedMatches
        : allLogins;

    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop && !_hasFilled) {
          AutofillService().cancelAutofill();
        }
      },
      child: Scaffold(
        backgroundColor: Colors.transparent,
        resizeToAvoidBottomInset: true,
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final availableHeight = constraints.maxHeight;
              final dialogMaxHeight = math.min(
                680.0,
                math.max(260.0, availableHeight - 24.0),
              );

              return Center(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeOutCubic,
                  constraints: BoxConstraints(
                    maxWidth: 520,
                    maxHeight: dialogMaxHeight,
                  ),
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  child: RepaintBoundary(
                    child: Material(
                      color: theme.scaffoldBackgroundColor,
                      elevation: 16,
                      shadowColor: theme.dialogTheme.shadowColor,
                      clipBehavior: Clip.antiAlias,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          KeyNestTokens.radiusDialog,
                        ),
                        side: isDark
                            ? BorderSide(color: KeyNestTokens.hairline(isDark))
                            : BorderSide.none,
                      ),
                      child: AnimatedSize(
                        duration: const Duration(milliseconds: 240),
                        curve: KeyNestTokens.fastOutSlowIn,
                        alignment: Alignment.topCenter,
                        child: AnimatedSwitcher(
                          duration: KeyNestTokens.durationScreenEnter,
                          reverseDuration: KeyNestTokens.durationNormal,
                          switchInCurve: KeyNestTokens.fastOutSlowIn,
                          switchOutCurve: Curves.easeInCubic,
                          layoutBuilder: (currentChild, previousChildren) =>
                              Stack(
                                alignment: Alignment.topCenter,
                                children: <Widget>[
                                  ...previousChildren,
                                  ?currentChild,
                                ],
                              ),
                          transitionBuilder: (child, animation) {
                            return KeyNestScreenTransition(
                              animation: animation,
                              child: child,
                            );
                          },
                          child: _isCreatingNewLogin
                              ? KeyedSubtree(
                                  key: const ValueKey('new_login_view'),
                                  child: _buildNewLoginView(isDark, theme),
                                )
                              : KeyedSubtree(
                                  key: const ValueKey('sheet_main_view'),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      _buildHeader(
                                        theme,
                                        title: targetTitle,
                                        subtitle: openedFiles.isEmpty
                                            ? 'No vaults unlocked'
                                            : (hasDirectMatches
                                                  ? '${suggestedMatches.length} matching account${suggestedMatches.length == 1 ? '' : 's'}'
                                                  : '${allLogins.length} vault credential${allLogins.length == 1 ? '' : 's'}'),
                                      ),
                                      if (isUnverified)
                                        _buildNotice(
                                          theme,
                                          icon: KeyNestSymbols.warning,
                                          color: KeyNestTokens.warningColorFor(
                                            isDark,
                                          ),
                                          text:
                                              'Unverified origin: Please verify website before filling.',
                                        ),
                                      _buildSearchField(),
                                      if (hasDirectMatches &&
                                          _searchQuery.isEmpty)
                                        _buildModeSelector(
                                          suggestedCount:
                                              suggestedMatches.length,
                                          allCount: allLogins.length,
                                        )
                                      else if (!hasDirectMatches &&
                                          _searchQuery.isEmpty &&
                                          allLogins.isNotEmpty)
                                        _buildNotice(
                                          theme,
                                          icon: KeyNestSymbols.info,
                                          color:
                                              KeyNestTokens.textSecondaryFor(
                                                isDark,
                                              ),
                                          text:
                                              'No direct match for "$targetTitle". Select any credential from your vault below:',
                                        ),
                                      _buildVaultAndFolderNavBar(
                                        isDark: isDark,
                                        theme: theme,
                                        openedFiles: openedFiles,
                                      ),
                                      Flexible(
                                        child: _isLoading
                                            ? const Center(
                                                child: Padding(
                                                  padding: EdgeInsets.all(32),
                                                  child: KeyNestLoader(),
                                                ),
                                              )
                                            : openedFiles.isEmpty
                                            ? _buildLockedVaultsView(
                                                isDark,
                                                theme,
                                              )
                                            : displayEntries.isEmpty
                                            ? _buildNoMatchesView(
                                                isDark,
                                                theme,
                                              )
                                            : ListView.builder(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      vertical: 8,
                                                      horizontal: 2,
                                                    ),
                                                itemCount:
                                                    displayEntries.length,
                                                itemBuilder: (context, index) {
                                                  final item =
                                                      displayEntries[index];
                                                  return _buildEntryRow(
                                                    theme,
                                                    entry: item.entry,
                                                    quality: item.quality,
                                                    isCarryover:
                                                        item.isCarryover,
                                                    segment: KeyNestSegment.of(
                                                      index,
                                                      displayEntries.length,
                                                    ),
                                                  );
                                                },
                                              ),
                                      ),
                                      const Divider(height: 1),
                                      _buildBottomActions(openedFiles),
                                    ],
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(
    ThemeData theme, {
    required String title,
    required String subtitle,
  }) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 16, 8, 12),
    child: Row(
      children: [
        Image.asset(
          'assets/images/logo_icon.png',
          width: 40,
          height: 40,
          excludeFromSemantics: true,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.titleLarge,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 1),
              Row(
                children: [
                  Text(
                    'KeyNest',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      subtitle,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: 4),
        IconButton(
          icon: const Icon(KeyNestSymbols.close, size: 22),
          onPressed: () {
            if (!_hasFilled) {
              AutofillService().cancelAutofill();
            }
            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            } else {
              final appData = widget.kdbxBloc.appDataBloc.store.cachedValue;
              final hasPreviousFiles =
                  appData != null && appData.previousFiles.isNotEmpty;
              final baseRoute =
                  (hasPreviousFiles
                          ? LockedScreen.route()
                          : SelectFileScreen.route())
                      as Route<dynamic>;
              Navigator.of(context).pushReplacement(baseRoute);
            }
          },
          tooltip: 'Cancel',
        ),
      ],
    ),
  );

  /// One line of guidance above the list.
  Widget _buildNotice(
    ThemeData theme, {
    required IconData icon,
    required Color color,
    required String text,
  }) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    ),
  );

  Widget _buildSearchField() => Padding(
    padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
    child: TextField(
      controller: _searchController,
      decoration: InputDecoration(
        hintText: 'Search all logins...',
        prefixIcon: const Icon(KeyNestSymbols.search, size: 22),
        suffixIcon: _searchQuery.isNotEmpty
            ? IconButton(
                tooltip: 'Clear',
                icon: const Icon(KeyNestSymbols.close, size: 20),
                onPressed: () {
                  setState(() {
                    _searchController.clear();
                    _searchQuery = '';
                  });
                },
              )
            : null,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
      ),
      onChanged: (val) {
        setState(() {
          _searchQuery = val;
        });
      },
    ),
  );

  Widget _buildEntryRow(
    ThemeData theme, {
    required KdbxEntry entry,
    required CredentialMatchQuality? quality,
    required bool isCarryover,
    required KeyNestSegment segment,
  }) {
    final username = entry.getString(KdbxKeyCommon.USER_NAME)?.getText() ?? '';
    final matchColor = _qualityColor(quality, isCarryover);
    return KeyNestListRow(
      segment: segment,
      onTap: () => _fillEntry(entry),
      leading: _buildEntryLeadingIcon(entry),
      title: Row(
        children: [
          Flexible(
            child: Text(
              entry.label ?? 'Entry',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (quality != null || isCarryover) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: ShapeDecoration(
                color: matchColor.withValues(alpha: 0.1),
                shape: const StadiumBorder(),
              ),
              child: Text(
                _qualityLabel(quality, isCarryover),
                style: theme.textTheme.labelSmall?.copyWith(color: matchColor),
              ),
            ),
          ],
        ],
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(username.isNotEmpty ? username : 'No username'),
          if (EntryTotpHelper.hasTotp(entry))
            Padding(
              padding: const EdgeInsets.only(top: 3),
              child: Row(
                children: [
                  Icon(
                    KeyNestSymbols.timer,
                    size: 16,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      '2FA Code ready',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
      trailing: Icon(
        KeyNestSymbols.chevronRight,
        size: 20,
        color: KeyNestTokens.textTertiaryFor(
          theme.brightness == Brightness.dark,
        ),
      ),
    );
  }

  Widget _buildBottomActions(List<KdbxFile> openedFiles) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
    child: Row(
      spacing: 12,
      children: [
        Expanded(
          child: OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 12),
            ),
            icon: const Icon(KeyNestSymbols.password, size: 18),
            label: const Text('Generate'),
            onPressed: () async {
              final generated = await Navigator.of(context).push<String>(
                PasswordGeneratorScreen.route(
                  finishButton: FinishButtonStyle.done,
                ),
              );
              if (generated != null && generated.isNotEmpty) {
                await _fillCredentialsDirect('', generated);
              }
            },
          ),
        ),
        Expanded(
          child: FilledButton.icon(
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 12),
            ),
            icon: const Icon(KeyNestSymbols.add, size: 18),
            label: const Text('New Login'),
            onPressed: openedFiles.isEmpty ? null : _startNewLoginFlow,
          ),
        ),
      ],
    ),
  );

  void _startNewLoginFlow() {
    final openedFiles = widget.kdbxBloc.autofillEnabledFilesKdbx;
    if (openedFiles.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please unlock your KeyNest vault first to create a new login.',
          ),
        ),
      );
      return;
    }

    final meta = _metadata;
    String detectedUrl = '';
    String defaultTitle = '';
    if (meta != null &&
        meta.webDomains.isNotEmpty &&
        meta.webDomains.first.domain.isNotEmpty) {
      final domain = meta.webDomains.first.domain;
      detectedUrl = 'https://$domain';
      defaultTitle = domain;
    } else if (meta != null &&
        meta.packageNames.isNotEmpty &&
        meta.packageNames.first.isNotEmpty) {
      final pkg = meta.packageNames.first;
      detectedUrl = 'androidapp://$pkg';
      final parts = pkg.split('.');
      defaultTitle = parts.length >= 2
          ? parts.last[0].toUpperCase() + parts.last.substring(1)
          : pkg;
    } else {
      defaultTitle = _formatTargetTitle();
      detectedUrl = '';
    }

    _invalidateCaches();
    _newSelectedFile = _selectedNavVault ?? openedFiles.firstOrNull;
    _newSelectedGroup = _selectedNavGroup ?? _newSelectedFile?.body.rootGroup;
    _newTitleController.text = defaultTitle;
    _newUrlController.text = detectedUrl;
    _newUsernameController.clear();
    _newPasswordController.clear();
    _obscureNewPassword = true;
    _newLoginErrorMessage = null;
    setState(() {
      _isCreatingNewLogin = true;
    });
  }

  void _generateNewPassword() {
    const chars = CharacterSetCollection([
      CharacterSet.alphaNumeric,
      CharacterSet.specialCharacters,
    ]);
    final pass = PasswordGenerator.singleton().generatePassword(chars, 20);
    setState(() {
      _newPasswordController.text = pass;
      _obscureNewPassword = false;
    });
  }

  Set<String> _getAllUsernames() {
    if (_cachedAllUsernames != null) {
      return _cachedAllUsernames!;
    }
    final allUsernames = <String>{};
    for (final f in widget.kdbxBloc.autofillEnabledFilesKdbx) {
      for (final e in f.body.rootGroup.getAllEntries()) {
        if (e.isInRecycleBin()) {
          continue;
        }
        final u = e.getString(KdbxKeyCommon.USER_NAME)?.getText()?.trim();
        if (u != null && u.isNotEmpty) {
          allUsernames.add(u);
        }
      }
    }
    _cachedAllUsernames = allUsernames;
    return allUsernames;
  }

  List<String> _getUsernameSuggestions(String query) {
    if (_cachedUsernameSuggestions != null &&
        _lastQueryForSuggestions == query) {
      return _cachedUsernameSuggestions!;
    }
    final allUsernames = _getAllUsernames();
    final q = query.trim().toLowerCase();
    if (q.isEmpty) {
      final list = allUsernames.take(5).toList();
      _cachedUsernameSuggestions = list;
      _lastQueryForSuggestions = query;
      return list;
    }
    final matches = <String>[];
    for (final u in allUsernames) {
      if (u.toLowerCase() == q) {
        continue;
      }
      if (_fuzzyMatch(u, q)) {
        matches.add(u);
      }
    }
    matches.sort((a, b) {
      final aLower = a.toLowerCase();
      final bLower = b.toLowerCase();
      final aContains = aLower.contains(q);
      final bContains = bLower.contains(q);
      if (aContains && !bContains) {
        return -1;
      }
      if (!aContains && bContains) {
        return 1;
      }
      final aStarts = aLower.startsWith(q);
      final bStarts = bLower.startsWith(q);
      if (aStarts && !bStarts) {
        return -1;
      }
      if (!aStarts && bStarts) {
        return 1;
      }
      return aLower.compareTo(bLower);
    });
    final list = matches.take(5).toList();
    _cachedUsernameSuggestions = list;
    _lastQueryForSuggestions = query;
    return list;
  }

  bool _fuzzyMatch(String text, String query) {
    final t = text.toLowerCase();
    final q = query.toLowerCase();
    if (t.contains(q)) {
      return true;
    }
    int ti = 0;
    for (int qi = 0; qi < q.length; qi++) {
      final idx = t.indexOf(q[qi], ti);
      if (idx == -1) {
        return false;
      }
      ti = idx + 1;
    }
    return true;
  }

  List<({KdbxGroup group, String name, int depth})> _getFolderOptions(
    KdbxFile? file,
  ) {
    if (file == null) {
      return const [];
    }
    if (_cachedFolderOptionsFile == file && _cachedFolderOptions != null) {
      return _cachedFolderOptions!;
    }
    final results = <({KdbxGroup group, String name, int depth})>[];

    void traverse(KdbxGroup group, int depth) {
      if (KeyNestItemTypeHelper.isTrashOrRecycleBin(group)) {
        return;
      }
      final rawName = group.name.get()?.trim();
      final name = (rawName != null && rawName.isNotEmpty)
          ? rawName
          : (depth == 0
                ? (file.body.meta.databaseName.get() ?? 'Root')
                : 'Folder');
      results.add((group: group, name: name, depth: depth));

      final sortedChildren = KeyNestItemTypeHelper.sortGroupsWithTrashLast(
        group.groups,
      );
      for (final child in sortedChildren) {
        traverse(child, depth + 1);
      }
    }

    traverse(file.body.rootGroup, 0);
    _cachedFolderOptionsFile = file;
    _cachedFolderOptions = results;
    return results;
  }

  Widget _buildModeSelector({
    required int suggestedCount,
    required int allCount,
  }) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
    child: KeyNestSegmentedControl<_AutofillViewMode>(
      selected: _viewMode,
      onChanged: (mode) => setState(() => _viewMode = mode),
      options: [
        (
          value: _AutofillViewMode.suggested,
          label: 'Suggested ($suggestedCount)',
          icon: KeyNestSymbols.autoAwesome,
        ),
        (
          value: _AutofillViewMode.allLogins,
          label: 'All Credentials ($allCount)',
          icon: KeyNestSymbols.listAlt,
        ),
      ],
    ),
  );

  /// Opens a menu; tinted while its filter is on.
  Widget _buildNavPill({
    required IconData icon,
    required String label,
    required bool isOn,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final color = isOn
        ? KeyNestTokens.onSelection(isDark)
        : KeyNestTokens.textSecondaryFor(isDark);
    return Container(
      constraints: const BoxConstraints(minHeight: 36),
      padding: const EdgeInsets.fromLTRB(12, 6, 8, 6),
      decoration: ShapeDecoration(
        color: isOn
            ? KeyNestTokens.selection(isDark)
            : KeyNestTokens.segment(isDark),
        shape: const StadiumBorder(),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 8),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 120),
            child: Text(
              label,
              style: theme.textTheme.labelMedium?.copyWith(color: color),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 2),
          Icon(KeyNestSymbols.arrowDropDown, size: 20, color: color),
        ],
      ),
    );
  }

  Widget _buildNavMenuRow({
    required IconData icon,
    required String label,
    required bool isOn,
    int depth = 0,
  }) {
    final color = isOn ? Theme.of(context).colorScheme.primary : null;
    return Row(
      children: [
        SizedBox(width: 16.0 * math.min(depth, 6)),
        Icon(
          icon,
          size: 20,
          color: color ?? Theme.of(context).colorScheme.onSurfaceVariant,
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Text(
            label,
            style: TextStyle(color: color),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildVaultAndFolderNavBar({
    required bool isDark,
    required ThemeData theme,
    required List<KdbxFile> openedFiles,
  }) {
    if (openedFiles.isEmpty) {
      return const SizedBox.shrink();
    }

    final currentVaultName = _selectedNavVault != null
        ? KeyNestVaultScope.cleanVaultName(widget.kdbxBloc, _selectedNavVault!)
        : 'All Vaults';
    final currentFolderName = _selectedNavGroup != null
        ? (_selectedNavGroup!.name.get() ?? 'Folder')
        : 'All Folders';
    final isFiltered = _selectedNavVault != null || _selectedNavGroup != null;

    final targetFileForFolders = _selectedNavVault ?? openedFiles.firstOrNull;
    final folderOptions = _getFolderOptions(targetFileForFolders);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 8, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              // Both pills scroll when long folder names need the room.
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      KeyNestPopupMenuButton<KdbxFile?>(
                        tooltip: 'Select Vault',
                        position: PopupMenuPosition.under,
                        onSelected: (file) {
                          setState(() {
                            _selectedNavVault = file;
                            _selectedNavGroup = null;
                          });
                        },
                        itemBuilder: (ctx) => [
                          PopupMenuItem<KdbxFile?>(
                            // Null also means that the menu was closed.
                            onTap: () => setState(() {
                              _selectedNavVault = null;
                              _selectedNavGroup = null;
                            }),
                            child: _buildNavMenuRow(
                              icon: KeyNestSymbols.allInbox,
                              label: 'All Vaults',
                              isOn: _selectedNavVault == null,
                            ),
                          ),
                          const PopupMenuDivider(),
                          ...openedFiles.map(
                            (f) => PopupMenuItem<KdbxFile?>(
                              value: f,
                              child: _buildNavMenuRow(
                                icon: KeyNestSymbols.inventory2,
                                label: KeyNestVaultScope.cleanVaultName(
                                  widget.kdbxBloc,
                                  f,
                                ),
                                isOn: _selectedNavVault == f,
                              ),
                            ),
                          ),
                        ],
                        child: _buildNavPill(
                          icon: KeyNestSymbols.inventory2,
                          label: currentVaultName,
                          isOn: _selectedNavVault != null,
                        ),
                      ),
                      const SizedBox(width: 8),
                      KeyNestPopupMenuButton<KdbxGroup?>(
                        tooltip: 'Select Folder',
                        position: PopupMenuPosition.under,
                        onSelected: (group) {
                          setState(() {
                            _selectedNavGroup = group;
                          });
                        },
                        itemBuilder: (ctx) => [
                          PopupMenuItem<KdbxGroup?>(
                            onTap: () =>
                                setState(() => _selectedNavGroup = null),
                            child: _buildNavMenuRow(
                              icon: KeyNestSymbols.folderCopy,
                              label: 'All Folders',
                              isOn: _selectedNavGroup == null,
                            ),
                          ),
                          const PopupMenuDivider(),
                          ...folderOptions.map(
                            (opt) => PopupMenuItem<KdbxGroup?>(
                              value: opt.group,
                              child: _buildNavMenuRow(
                                icon: KeyNestSymbols.folder,
                                label: opt.name,
                                depth: opt.depth,
                                isOn: _selectedNavGroup == opt.group,
                              ),
                            ),
                          ),
                        ],
                        child: _buildNavPill(
                          icon: KeyNestSymbols.folder,
                          label: currentFolderName,
                          isOn: _selectedNavGroup != null,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(KeyNestSymbols.accountTree, size: 20),
                tooltip: 'Browse Folder Hierarchy',
                onPressed: () async {
                  final initialF = _selectedNavVault ?? openedFiles.firstOrNull;
                  final initialG =
                      _selectedNavGroup ?? initialF?.body.rootGroup;
                  final dest = await KeyNestDestinationPickerSheet.show(
                    context,
                    initialFile: initialF,
                    initialGroup: initialG,
                  );
                  if (dest != null && mounted) {
                    setState(() {
                      _selectedNavVault = dest.file;
                      _selectedNavGroup = dest.group;
                    });
                  }
                },
              ),
              if (isFiltered)
                IconButton(
                  icon: const Icon(KeyNestSymbols.close, size: 20),
                  tooltip: 'Reset to All Credentials',
                  onPressed: () {
                    setState(() {
                      _selectedNavVault = null;
                      _selectedNavGroup = null;
                    });
                  },
                ),
            ],
          ),
          if (isFiltered)
            Padding(
              padding: const EdgeInsets.only(left: 4),
              child: Row(
                children: [
                  Icon(
                    KeyNestSymbols.filterList,
                    size: 18,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Browsing: $currentVaultName • $currentFolderName',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  TextButton(
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      textStyle: theme.textTheme.labelMedium,
                    ),
                    onPressed: () {
                      setState(() {
                        _selectedNavVault = null;
                        _selectedNavGroup = null;
                      });
                    },
                    child: const Text('Show All'),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildEntryLeadingIcon(KdbxEntry entry) {
    final rawUrl = entry.getString(KdbxKeyCommon.URL)?.getText()?.trim();
    final cachedBytes =
        entry.customIcon?.data ??
        KeyNestDynamicIconService.instance.getCachedIconSync(rawUrl) ??
        KeyNestDynamicIconService.instance.getCachedIconSync(entry.label);
    final monogram = KeyNestItemAvatar(monogram: entry.label);

    if (cachedBytes != null && cachedBytes.isNotEmpty) {
      final size = KeyNestItemAvatar.defaultSize;
      return ClipRRect(
        borderRadius: BorderRadius.circular(size * 0.32),
        child: Image.memory(
          cachedBytes,
          width: size,
          height: size,
          fit: BoxFit.contain,
          errorBuilder: (_, _, _) => monogram,
        ),
      );
    }
    return monogram;
  }

  Widget _buildDestinationSection(
    bool isDark,
    ThemeData theme,
    List<KdbxFile> openedFiles,
  ) {
    final currentFile = _newSelectedFile ?? openedFiles.firstOrNull;
    final currentGroup = _newSelectedGroup ?? currentFile?.body.rootGroup;
    final currentVaultName = currentFile != null
        ? KeyNestVaultScope.cleanVaultName(widget.kdbxBloc, currentFile)
        : 'Default Vault';
    final currentFolderName = (currentGroup?.parent == null)
        ? 'Root Folder'
        : (currentGroup?.name.get() ?? 'Root Folder');

    final folderOptions = _getFolderOptions(currentFile);
    final selectedGroupValue = folderOptions.any((f) => f.group == currentGroup)
        ? currentGroup
        : folderOptions.firstOrNull?.group;

    Future<void> browse() async {
      final dest = await KeyNestDestinationPickerSheet.show(
        context,
        initialFile: currentFile,
        initialGroup: currentGroup,
      );
      if (dest != null && mounted) {
        setState(() {
          _newSelectedFile = dest.file;
          _newSelectedGroup = dest.group;
        });
      }
    }

    final secondary = theme.colorScheme.onSurfaceVariant;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Save Destination',
                style: theme.textTheme.labelMedium?.copyWith(color: secondary),
              ),
            ),
            TextButton.icon(
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                textStyle: theme.textTheme.labelMedium,
              ),
              icon: const Icon(KeyNestSymbols.createNewFolder, size: 18),
              label: const Text('Browse / New'),
              onPressed: browse,
            ),
          ],
        ),
        Material(
          color: KeyNestTokens.segment(isDark),
          borderRadius: BorderRadius.circular(KeyNestTokens.radiusCompact),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: browse,
            child: Container(
              constraints: const BoxConstraints(
                minHeight: KeyNestTokens.minTouchTarget,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              child: Row(
                children: [
                  Icon(KeyNestSymbols.inventory2, size: 20, color: secondary),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Row(
                      children: [
                        Flexible(
                          child: Text(
                            currentVaultName,
                            style: theme.textTheme.titleSmall,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          child: Icon(
                            KeyNestSymbols.chevronRight,
                            size: 16,
                            color: KeyNestTokens.textTertiaryFor(isDark),
                          ),
                        ),
                        Flexible(
                          child: Text(
                            currentFolderName,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: secondary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Icon(KeyNestSymbols.edit, size: 18, color: secondary),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Vault Selector (if multiple vaults available)
        if (openedFiles.length > 1) ...[
          DropdownButtonFormField<KdbxFile>(
            initialValue: currentFile,
            isExpanded: true,
            borderRadius: BorderRadius.circular(KeyNestTokens.radiusCard),
            icon: const Icon(KeyNestSymbols.expandMore, size: 20),
            decoration: const InputDecoration(
              labelText: 'Vault',
              prefixIcon: Icon(KeyNestSymbols.inventory2, size: 20),
            ),
            items: openedFiles.map((file) {
              final name = KeyNestVaultScope.cleanVaultName(
                widget.kdbxBloc,
                file,
              );
              return DropdownMenuItem<KdbxFile>(
                value: file,
                child: Text(
                  name,
                  style: theme.textTheme.bodyLarge,
                  overflow: TextOverflow.ellipsis,
                ),
              );
            }).toList(),
            onChanged: (val) {
              if (val != null) {
                setState(() {
                  _newSelectedFile = val;
                  _newSelectedGroup = val.body.rootGroup;
                });
              }
            },
          ),
          const SizedBox(height: 16),
        ],

        DropdownButtonFormField<KdbxGroup>(
          initialValue: selectedGroupValue,
          borderRadius: BorderRadius.circular(KeyNestTokens.radiusCard),
          icon: const Icon(KeyNestSymbols.expandMore, size: 20),
          decoration: const InputDecoration(
            labelText: 'Folder',
            prefixIcon: Icon(KeyNestSymbols.folder, size: 20),
          ),
          isExpanded: true,
          selectedItemBuilder: (context) => [
            for (final opt in folderOptions)
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  opt.name,
                  style: theme.textTheme.bodyLarge,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
          ],
          items: folderOptions.map((opt) {
            return DropdownMenuItem<KdbxGroup>(
              value: opt.group,
              child: Padding(
                padding: EdgeInsets.only(left: 16.0 * math.min(opt.depth, 6)),
                child: Text(
                  opt.name,
                  style: theme.textTheme.bodyLarge,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            );
          }).toList(),
          onChanged: (group) {
            if (group != null) {
              setState(() {
                _newSelectedGroup = group;
              });
            }
          },
        ),
      ],
    );
  }

  Future<void> _saveAndAutofillNewLogin() async {
    if (_isSavingNewLogin) {
      return;
    }

    final title = _newTitleController.text.trim();
    final username = _newUsernameController.text.trim();
    final password = _newPasswordController.text;
    final url = _newUrlController.text.trim();

    if (username.isEmpty && password.isEmpty && title.isEmpty) {
      setState(() {
        _newLoginErrorMessage = 'Please enter at least a username or password.';
      });
      return;
    }

    final targetFile =
        _newSelectedFile ?? widget.kdbxBloc.autofillEnabledFilesKdbx.firstOrNull;
    if (targetFile == null) {
      setState(() {
        _newLoginErrorMessage =
            'No unlocked vault available to save credential.';
      });
      return;
    }

    final targetGroup = _newSelectedGroup ?? targetFile.body.rootGroup;

    setState(() {
      _isSavingNewLogin = true;
      _newLoginErrorMessage = null;
    });

    KdbxEntry? newEntry;
    var isStored = false;
    try {
      newEntry = widget.kdbxBloc.createEntry(
        file: targetFile,
        group: targetGroup,
      );

      if (title.isNotEmpty) {
        newEntry.setString(KdbxKeyCommon.TITLE, PlainValue(title));
      } else if (url.isNotEmpty) {
        newEntry.setString(KdbxKeyCommon.TITLE, PlainValue(url));
      } else {
        newEntry.setString(KdbxKeyCommon.TITLE, PlainValue('New Login'));
      }

      if (username.isNotEmpty) {
        newEntry.setString(KdbxKeyCommon.USER_NAME, PlainValue(username));
      }
      if (password.isNotEmpty) {
        newEntry.setString(
          KdbxKeyCommon.PASSWORD,
          ProtectedValue.fromString(password),
        );
      }
      if (url.isNotEmpty) {
        newEntry.setString(KdbxKeyCommon.URL, PlainValue(url));
      }

      newEntry.times.creationTime.set(DateTime.now().toUtc());
      newEntry.times.lastModificationTime.set(DateTime.now().toUtc());

      // 1. Persist to KDBX
      await widget.kdbxBloc.saveFile(targetFile);
      isStored = true;

      // Pre-cache website icon for autofill suggestion (only if website icon fetching is enabled)
      if (url.isNotEmpty &&
          KeyNestDynamicIconService.instance.networkFetchEnabled) {
        try {
          await KeyNestDynamicIconService.instance.getOrFetchIcon(url);
        } catch (_) {}
      }

      // 2. Sync immediately to Android native AutofillCredentialStore
      await widget.kdbxBloc.syncAndroidAutofillStore(immediate: true);

      // 3. Fill the newly created entry into the browser form
      await _fillEntry(newEntry);
    } catch (e, stack) {
      _logger.warning('Failed to save and autofill new login', e, stack);
      // Clean up in-memory entry if saving to disk failed to prevent phantom entries
      if (newEntry != null && !isStored) {
        try {
          targetFile.deleteEntry(newEntry);
        } catch (_) {}
      }
      if (mounted) {
        setState(() {
          _isSavingNewLogin = false;
          _newLoginErrorMessage = isStored
              ? 'The login was saved, but could not be filled in: $e'
              : 'Error saving credential: $e';
        });
      }
    } finally {
      // Also when filling was declined, which is not an error.
      if (mounted && _isSavingNewLogin) {
        setState(() {
          _isSavingNewLogin = false;
          if (isStored) {
            _isCreatingNewLogin = false;
          }
        });
      }
    }
  }

  Widget _buildNewLoginView(bool isDark, ThemeData theme) {
    final openedFiles = widget.kdbxBloc.autofillEnabledFilesKdbx;
    final usernameSuggestions = _getUsernameSuggestions(
      _newUsernameController.text,
    );

    final secondary = theme.colorScheme.onSurfaceVariant;
    const fieldGap = SizedBox(height: 16);
    const scrollPadding = EdgeInsets.only(bottom: 72, top: 20);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 14, 8, 12),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(KeyNestSymbols.arrowBack, size: 22),
                onPressed: () {
                  setState(() {
                    _isCreatingNewLogin = false;
                    _newLoginErrorMessage = null;
                  });
                },
                tooltip: 'Back to logins',
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('New Login', style: theme.textTheme.titleLarge),
                    const SizedBox(height: 1),
                    Text(
                      'Create and autofill into browser',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: secondary,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(KeyNestSymbols.close, size: 22),
                onPressed: () {
                  if (!_hasFilled) {
                    AutofillService().cancelAutofill();
                  }
                  Navigator.of(context).pop();
                },
                tooltip: 'Cancel',
              ),
            ],
          ),
        ),
        const Divider(height: 1),

        // Form Body with Keyboard Insets & Auto-Scrolling
        Flexible(
          child: RepaintBoundary(
            child: SingleChildScrollView(
              controller: _newLoginScrollController,
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (_newLoginErrorMessage != null)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(4, 8, 4, 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            KeyNestSymbols.error,
                            color: theme.colorScheme.error,
                            size: 20,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              _newLoginErrorMessage!,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.colorScheme.error,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                  _buildDestinationSection(isDark, theme, openedFiles),
                  const SizedBox(height: 28),

                  // Pre-filled from the detected request.
                  TextField(
                    controller: _newUrlController,
                    focusNode: _newUrlFocusNode,
                    scrollPadding: scrollPadding,
                    decoration: const InputDecoration(
                      labelText: 'Website / Domain',
                      hintText: 'https://example.com',
                      prefixIcon: Icon(KeyNestSymbols.language, size: 20),
                    ),
                  ),
                  fieldGap,
                  TextField(
                    controller: _newTitleController,
                    focusNode: _newTitleFocusNode,
                    scrollPadding: scrollPadding,
                    decoration: const InputDecoration(
                      labelText: 'Title / Service Name',
                      hintText: 'e.g. Google, GitHub, Proton',
                      prefixIcon: Icon(KeyNestSymbols.badge, size: 20),
                    ),
                  ),
                  fieldGap,
                  TextField(
                    controller: _newUsernameController,
                    focusNode: _newUsernameFocusNode,
                    scrollPadding: scrollPadding,
                    decoration: const InputDecoration(
                      labelText: 'Username or Email',
                      hintText: 'name@example.com',
                      prefixIcon: Icon(KeyNestSymbols.person, size: 20),
                    ),
                    onChanged: (_) {
                      setState(() {});
                    },
                  ),

                  // Username suggestions (dynamic fuzzy matching)
                  if (usernameSuggestions.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Wrap(
                      spacing: 8,
                      children: usernameSuggestions.map((suggestion) {
                        return ActionChip(
                          shape: const StadiumBorder(),
                          side: BorderSide.none,
                          backgroundColor: KeyNestTokens.segment(isDark),
                          avatar: Icon(
                            KeyNestSymbols.alternateEmail,
                            size: 16,
                            color: secondary,
                          ),
                          label: Text(
                            suggestion,
                            style: theme.textTheme.labelMedium,
                          ),
                          onPressed: () {
                            setState(() {
                              _newUsernameController.text = suggestion;
                              _newUsernameController.selection =
                                  TextSelection.fromPosition(
                                    TextPosition(offset: suggestion.length),
                                  );
                            });
                          },
                        );
                      }).toList(),
                    ),
                  ],
                  fieldGap,
                  TextField(
                    controller: _newPasswordController,
                    focusNode: _newPasswordFocusNode,
                    scrollPadding: scrollPadding,
                    obscureText: _obscureNewPassword,
                    enableSuggestions: false,
                    autocorrect: false,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      hintText: 'Enter or generate password',
                      prefixIcon: const Icon(KeyNestSymbols.lock, size: 20),
                      suffixIcon: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(
                              _obscureNewPassword
                                  ? KeyNestSymbols.visibility
                                  : KeyNestSymbols.visibilityOff,
                              size: 20,
                            ),
                            onPressed: () {
                              setState(() {
                                _obscureNewPassword = !_obscureNewPassword;
                              });
                            },
                            tooltip: _obscureNewPassword ? 'Show' : 'Hide',
                          ),
                          IconButton(
                            icon: Icon(
                              KeyNestSymbols.autoAwesome,
                              size: 20,
                              color: theme.colorScheme.primary,
                            ),
                            tooltip: 'Generate Strong Password',
                            onPressed: _generateNewPassword,
                          ),
                          const SizedBox(width: 4),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        const Divider(height: 1),

        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          child: Row(
            children: [
              TextButton(
                onPressed: _isSavingNewLogin
                    ? null
                    : () {
                        setState(() {
                          _isCreatingNewLogin = false;
                          _newLoginErrorMessage = null;
                        });
                      },
                child: const Text('Cancel'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: FilledButton.icon(
                    style: _isSavingNewLogin
                        ? keyNestBusyButton(context)
                        : null,
                    icon: _isSavingNewLogin
                        ? const KeyNestButtonLoader()
                        : const Icon(KeyNestSymbols.check, size: 18),
                    label: Text(
                      _isSavingNewLogin ? 'Saving...' : 'Save & Autofill',
                    ),
                    onPressed: _isSavingNewLogin
                        ? null
                        : _saveAndAutofillNewLogin,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Heading, explanation and one button, in the place of the list.
  Widget _buildMessage(
    ThemeData theme, {
    required Widget shape,
    required String title,
    required String text,
    Widget? action,
  }) => SingleChildScrollView(
    padding: const EdgeInsets.fromLTRB(32, 28, 32, 36),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        shape,
        const SizedBox(height: 20),
        Text(
          title,
          textAlign: TextAlign.center,
          style: theme.textTheme.titleLarge,
        ),
        const SizedBox(height: 8),
        Text(
          text,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        if (action != null) ...[const SizedBox(height: 24), action],
      ],
    ),
  );

  Widget _buildLockedVaultsView(bool isDark, ThemeData theme) => _buildMessage(
    theme,
    shape: const KeyNestShapeIcon(
      icon: KeyNestSymbols.lock,
      shape: KeyNestShape.cookie,
    ),
    title: 'Vault is Locked',
    text: 'Unlock your KeyNest vault to access credentials for autofill.',
    action: FilledButton.icon(
      icon: const Icon(KeyNestSymbols.lockOpen, size: 18),
      label: const Text('Unlock KeyNest'),
      onPressed: () {
        // Fills the waiting form once unlocked.
        Navigator.of(context).pushReplacement(
          LockedScreen.route(isAutofill: true),
        );
      },
    ),
  );

  Widget _buildNoMatchesView(bool isDark, ThemeData theme) {
    final targetTitle = _formatTargetTitle();
    return _buildMessage(
      theme,
      shape: const KeyNestShapeIcon(
        icon: KeyNestSymbols.searchOff,
        hue: KeyNestHue.neutral,
        shape: KeyNestShape.circle,
      ),
      title: _searchQuery.isEmpty
          ? 'No credentials in vault'
          : 'No results found',
      text: _searchQuery.isEmpty
          ? 'Your unlocked vault has no credentials to display.'
          : 'No logins found matching "$_searchQuery".',
      action: widget.kdbxBloc.autofillEnabledFilesKdbx.isEmpty
          ? null
          : OutlinedButton.icon(
              icon: const Icon(KeyNestSymbols.add, size: 18),
              label: Text(
                targetTitle != 'KeyNest Autofill'
                    ? 'New Login for $targetTitle'
                    : 'New Login',
                overflow: TextOverflow.ellipsis,
              ),
              onPressed: _startNewLoginFlow,
            ),
    );
  }
}
