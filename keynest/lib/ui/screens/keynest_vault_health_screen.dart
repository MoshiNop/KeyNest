// ignore_for_file: always_put_control_body_on_new_line
import 'package:flutter/material.dart';
import 'package:kdbx/kdbx.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/screens/card_details.dart';
import 'package:keynest/ui/screens/entry_details.dart';
import 'package:keynest/ui/screens/keynest_duplicates_screen.dart';
import 'package:keynest/ui/widgets/keynest_settings_tile.dart';
import 'package:keynest/utils/entry_totp_helper.dart';
import 'package:keynest/utils/item_type_helper.dart';
import 'package:keynest/utils/loc.dart';
import 'package:keynest/utils/platform.dart';
import 'package:provider/provider.dart';
import 'package:zxcvbn/zxcvbn.dart';

/// Item representing a weak password finding without holding plaintext secrets.
class WeakPasswordFinding {
  WeakPasswordFinding({
    required this.entry,
    required this.score,
    this.hasPassword = true,
  });

  final KdbxEntry entry;
  final int score;
  final bool hasPassword;
}

/// Cluster of entries sharing the same password without holding plaintext secrets.
class ReusedPasswordFinding {
  ReusedPasswordFinding({required this.entries});

  final List<KdbxEntry> entries;
  int get count => entries.length;
}

/// Item representing an expired payment card finding.
class ExpiredCardFinding {
  ExpiredCardFinding({
    required this.entry,
    required this.expiryString,
  });

  final KdbxEntry entry;
  final String expiryString;
}

/// Complete report of vault security health metrics.
class VaultHealthReport {
  VaultHealthReport({
    required this.totalEntries,
    required this.totalLogins,
    required this.totalCards,
    required this.weakPasswords,
    required this.reusedPasswordClusters,
    required this.missing2FaEntries,
    required this.expiredCardEntries,
    required this.healthScore,
  });

  final int totalEntries;
  final int totalLogins;
  final int totalCards;
  final List<WeakPasswordFinding> weakPasswords;
  final List<ReusedPasswordFinding> reusedPasswordClusters;
  final List<KdbxEntry> missing2FaEntries;
  final List<ExpiredCardFinding> expiredCardEntries;
  final int healthScore;

  int get totalIssues =>
      weakPasswords.length +
      reusedPasswordClusters.length +
      missing2FaEntries.length +
      expiredCardEntries.length;

  /// Items with at least one finding. One that is weak, reused and without a
  /// second factor is still a single item to look at.
  int get itemsNeedingAttention => {
    for (final weak in weakPasswords) weak.entry,
    for (final cluster in reusedPasswordClusters) ...cluster.entries,
    ...missing2FaEntries,
    for (final card in expiredCardEntries) card.entry,
  }.length;
}

/// Asynchronous scanner engine for computing vault health metrics.
/// Reuses existing strength, TOTP, duplicate, and card expiry heuristics.
/// Operates in non-blocking asynchronous chunks and never retains plaintext secrets.
class KeyNestVaultHealthScanner {
  KeyNestVaultHealthScanner._();

  static final _zxcvbn = Zxcvbn();

  /// Longest password prefix handed to zxcvbn.
  static const _maxStrengthInputLength = 100;

  /// Work done between two yields to the event loop, about half a frame.
  static const _yieldBudgetMs = 8;

  static Future<VaultHealthReport> scanVaultAsync(
    KdbxFile file, {
    void Function(double progress)? onProgress,
    DateTime? currentTime,
  }) async {
    final allEntries = file.body.rootGroup
        .getAllEntries()
        .where((e) => !KeyNestItemTypeHelper.isEntryInTrash(e))
        .toList();

    if (allEntries.isEmpty) {
      onProgress?.call(1.0);
      return VaultHealthReport(
        totalEntries: 0,
        totalLogins: 0,
        totalCards: 0,
        weakPasswords: const [],
        reusedPasswordClusters: const [],
        missing2FaEntries: const [],
        expiredCardEntries: const [],
        healthScore: 100,
      );
    }

    final weakPasswords = <WeakPasswordFinding>[];
    final passwordBuckets = <String, List<KdbxEntry>>{};
    final missing2Fa = <KdbxEntry>[];
    final expiredCards = <ExpiredCardFinding>[];
    final now = currentTime ?? DateTime.now();
    var loginsCount = 0;
    var cardsCount = 0;
    // zxcvbn runs on the UI isolate: hand the event loop back whenever a
    // frame's worth of work has been done, however few entries that took.
    final sinceLastYield = Stopwatch()..start();

    for (int i = 0; i < allEntries.length; i++) {
      final entry = allEntries[i];
      final itemType = KeyNestItemTypeHelper.getItemType(entry);

      if (itemType == KeyNestItemType.login ||
          itemType == KeyNestItemType.twoFactor) {
        loginsCount++;
        final pass = entry.getString(KdbxKeyCommon.PASSWORD)?.getText() ?? '';
        if (pass.isEmpty) {
          // An authenticator entry holds a code and needs no password.
          if (itemType == KeyNestItemType.login) {
            weakPasswords.add(
              WeakPasswordFinding(
                entry: entry,
                score: 0,
                hasPassword: false,
              ),
            );
          }
        } else {
          // zxcvbn's cost grows steeply with length and the score of a
          // long password is settled well within its first characters.
          final res = _zxcvbn.evaluate(
            pass.length > _maxStrengthInputLength
                ? pass.substring(0, _maxStrengthInputLength)
                : pass,
          );
          final score = res.score?.toInt() ?? 0;
          if (score <= 2) {
            weakPasswords.add(
              WeakPasswordFinding(
                entry: entry,
                score: score,
              ),
            );
          }
          passwordBuckets.putIfAbsent(pass, () => []).add(entry);
        }

        if (itemType == KeyNestItemType.login &&
            !EntryTotpHelper.hasTotp(entry)) {
          missing2Fa.add(entry);
        }
      } else if (itemType == KeyNestItemType.card) {
        cardsCount++;
        final expiryStr = entry.getString(KdbxKey('Expiry'))?.getText()?.trim();
        if (expiryStr != null && expiryStr.isNotEmpty) {
          if (isCardExpired(expiryStr, now: now)) {
            expiredCards.add(
              ExpiredCardFinding(
                entry: entry,
                expiryString: expiryStr,
              ),
            );
          }
        }
      }

      // Yield UI event loop on a time budget to prevent frame drops on large vaults
      if (sinceLastYield.elapsedMilliseconds >= _yieldBudgetMs) {
        onProgress?.call((i / allEntries.length) * 0.9);
        await Future<void>.delayed(Duration.zero);
        sinceLastYield.reset();
      }
    }

    final reusedClusters = <ReusedPasswordFinding>[];
    for (final cluster in passwordBuckets.values) {
      if (cluster.length > 1) {
        reusedClusters.add(ReusedPasswordFinding(entries: cluster));
      }
    }
    // Clean up local password bucket immediately to ensure zero plaintext secrets remain
    passwordBuckets.clear();

    // Calculate overall health score: 100 baseline minus penalties
    final weakPenalty = (weakPasswords.length * 6).clamp(0, 40);
    final reusePenalty = (reusedClusters.length * 8).clamp(0, 30);
    final twoFaPenalty = (missing2Fa.length * 2).clamp(0, 20);
    final cardPenalty = (expiredCards.length * 5).clamp(0, 10);
    final score =
        (100 - weakPenalty - reusePenalty - twoFaPenalty - cardPenalty).clamp(
          0,
          100,
        );

    onProgress?.call(1.0);

    return VaultHealthReport(
      totalEntries: allEntries.length,
      totalLogins: loginsCount,
      totalCards: cardsCount,
      weakPasswords: weakPasswords,
      reusedPasswordClusters: reusedClusters,
      missing2FaEntries: missing2Fa,
      expiredCardEntries: expiredCards,
      healthScore: score,
    );
  }

  /// Parses card expiration date in MM/YY, MM/YYYY, or YYYY-MM format
  /// and checks if it is strictly before the current month/year.
  static bool isCardExpired(String raw, {DateTime? now}) {
    final current = now ?? DateTime.now();
    final clean = raw.trim();
    if (clean.isEmpty) return false;

    // Handle YYYY-MM format
    if (clean.contains('-') && clean.length >= 7) {
      final parts = clean.split('-');
      final y = int.tryParse(parts[0]);
      final m = int.tryParse(parts[1]);
      if (y != null && m != null && m >= 1 && m <= 12) {
        final fullYear = y < 100 ? 2000 + y : y;
        if (fullYear < current.year) return true;
        if (fullYear == current.year && m < current.month) return true;
        return false;
      }
    }

    // Handle MM/YY, MM.YY, MM-YY format
    final separator = clean.contains('/')
        ? '/'
        : (clean.contains('.') ? '.' : (clean.contains('-') ? '-' : null));
    if (separator != null) {
      final parts = clean.split(separator);
      if (parts.length >= 2) {
        final m = int.tryParse(parts[0].trim());
        var y = int.tryParse(parts[1].trim());
        if (m != null && y != null && m >= 1 && m <= 12) {
          if (y < 100) y = 2000 + y;
          if (y < current.year) return true;
          if (y == current.year && m < current.month) return true;
        }
      }
    }

    return false;
  }
}

/// Unified Vault Health Screen providing actionable overview of:
/// - Weak passwords
/// - Reused/duplicate credentials
/// - Missing two-factor authentication (2FA)
/// - Expired payment cards
class KeyNestVaultHealthScreen extends StatefulWidget {
  const KeyNestVaultHealthScreen({super.key});

  static Route<void> route() {
    if (KeyNestPlatform.isDesktopOrWeb) {
      return KeyNestDesktopDialogRoute<void>(
        settings: const RouteSettings(name: '/vaultHealth'),
        maxWidth: 540,
        maxHeight: 620,
        builder: (context) => const KeyNestVaultHealthScreen(),
      );
    }
    return MaterialPageRoute(
      settings: const RouteSettings(name: '/vaultHealth'),
      builder: (context) => const KeyNestVaultHealthScreen(),
    );
  }

  @override
  State<KeyNestVaultHealthScreen> createState() =>
      _KeyNestVaultHealthScreenState();
}

class _KeyNestVaultHealthScreenState extends State<KeyNestVaultHealthScreen> {
  bool _isScanning = false;
  double _scanProgress = 0.0;
  VaultHealthReport? _report;
  KdbxFile? _scannedFile;
  KdbxFile? _selectedVaultFile;
  int _scanSessionId = 0;

  // Expanded categories state
  final Set<String> _expandedSections = <String>{};

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final kdbxBloc = context.read<KdbxBloc>();
    final openedFiles = kdbxBloc.openedFilesKdbx;
    if (openedFiles.isNotEmpty) {
      final defaultVault =
          KeyNestVaultScope.instance.getSelectedVault(kdbxBloc) ??
          openedFiles.first;
      final targetFile =
          (_selectedVaultFile != null &&
              openedFiles.contains(_selectedVaultFile))
          ? _selectedVaultFile!
          : defaultVault;

      if (_scannedFile != targetFile && !_isScanning) {
        _startScan(targetFile);
      }
    }
  }

  Future<void> _startScan(KdbxFile file) async {
    final currentSession = ++_scanSessionId;
    setState(() {
      _isScanning = true;
      _scanProgress = 0.0;
      _scannedFile = file;
    });

    try {
      final report = await KeyNestVaultHealthScanner.scanVaultAsync(
        file,
        onProgress: (p) {
          if (mounted && _scanSessionId == currentSession) {
            setState(() => _scanProgress = p);
          }
        },
      );
      if (mounted && _scanSessionId == currentSession) {
        setState(() {
          _report = report;
          _isScanning = false;
          _scanProgress = 1.0;
        });
      }
    } catch (e) {
      if (mounted && _scanSessionId == currentSession) {
        setState(() => _isScanning = false);
      }
    }
  }

  void _toggleSection(String key) {
    setState(() {
      if (_expandedSections.contains(key)) {
        _expandedSections.remove(key);
      } else {
        _expandedSections.add(key);
      }
    });
  }

  Color _scoreColor(int score, bool isDark) {
    if (score >= 80) {
      return KeyNestPalette.successColorFor(isDark);
    }
    if (score >= 60) {
      return KeyNestPalette.primaryColorFor(isDark);
    }
    if (score >= 40) {
      return KeyNestPalette.warningColorFor(isDark);
    }
    return KeyNestPalette.errorColorFor(isDark);
  }

  String _strengthLabel(AppLocalizations loc, WeakPasswordFinding finding) {
    if (!finding.hasPassword) return loc.vaultHealthNoPassword;
    return switch (finding.score) {
      0 => loc.vaultHealthVeryWeak,
      1 => loc.vaultHealthWeak,
      _ => loc.vaultHealthFair,
    };
  }

  String _scoreRating(AppLocalizations loc, int score) {
    if (score >= 80) return loc.vaultHealthRatingStrong;
    if (score >= 60) return loc.vaultHealthRatingModerate;
    if (score >= 40) return loc.vaultHealthRatingAttention;
    return loc.vaultHealthRatingAction;
  }

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final kdbxBloc = context.watch<KdbxBloc>();
    final openedFiles = kdbxBloc.openedFilesKdbx;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(loc.vaultHealthTitle),
        actions: [
          IconButton(
            icon: _isScanning && _report != null
                ? const KeyNestLoader(size: 26)
                : const Icon(KeyNestSymbols.refresh),
            tooltip: loc.vaultHealthRescan,
            onPressed: (_scannedFile != null && !_isScanning)
                ? () => _startScan(_scannedFile!)
                : null,
          ),
          if (KeyNestPlatform.isDesktopOrWeb)
            IconButton(
              icon: const Icon(KeyNestSymbols.close),
              tooltip: loc.close,
              onPressed: () => Navigator.of(context).pop(),
            ),
        ],
      ),
      body: _buildBody(openedFiles, isDark),
    );
  }

  Widget _buildBody(List<KdbxFile> openedFiles, bool isDark) {
    final loc = context.loc;
    if (openedFiles.isEmpty) {
      return KeyNestPlaceholder(
        icon: KeyNestSymbols.healthAndSafety,
        title: loc.vaultHealthNoVaultTitle,
        message: loc.vaultHealthNoVaultMessage,
      );
    }

    if (_isScanning && _report == null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const KeyNestLoader(size: 56),
            const SizedBox(height: 20),
            Text(
              loc.vaultHealthAnalyzing((_scanProgress * 100).toInt()),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: KeyNestTokens.textSecondaryFor(isDark),
              ),
            ),
          ],
        ),
      );
    }

    final report = _report;
    if (report == null) {
      return KeyNestPlaceholder(
        icon: KeyNestSymbols.healthAndSafety,
        title: loc.vaultHealthNoDataTitle,
        message: loc.vaultHealthNoDataMessage,
      );
    }

    return ListView(
      padding: EdgeInsets.fromLTRB(keyNestPageInset, 8, keyNestPageInset, 24),
      children: [
        // Vault Selector (if multiple vaults open)
        if (openedFiles.length > 1) ...[
          _buildVaultSelector(openedFiles, isDark),
          const SizedBox(height: 16),
        ],

        // Health Score Summary Hero Card
        _buildHeroScoreCard(report, isDark),
        // The bar takes the place of the gap, so nothing moves.
        SizedBox(
          height: 24,
          child: _isScanning
              ? Center(
                  child: LinearProgressIndicator(
                    value: _scanProgress,
                    minHeight: 4,
                    borderRadius: BorderRadius.circular(2),
                  ),
                )
              : null,
        ),

        KeyNestFieldGroup(
          margin: EdgeInsets.zero,
          children: [
            // Section 1: Weak Passwords
            _buildCategoryCard(
              categoryKey: 'weak',
              title: loc.vaultHealthWeakTitle,
              subtitle: report.weakPasswords.isEmpty
                  ? loc.vaultHealthWeakNone
                  : loc.vaultHealthWeakCount(report.weakPasswords.length),
              count: report.weakPasswords.length,
              icon: KeyNestSymbols.shield,
              badgeColor: report.weakPasswords.isEmpty
                  ? KeyNestPalette.successColorFor(isDark)
                  : KeyNestPalette.errorColorFor(isDark),
              isExpanded: _expandedSections.contains('weak'),
              onToggle: () => _toggleSection('weak'),
              children: report.weakPasswords.map((item) {
                final title =
                    item.entry.getString(KdbxKeyCommon.TITLE)?.getText() ??
                    loc.categoryDetailUntitled;
                final user =
                    item.entry.getString(KdbxKeyCommon.USER_NAME)?.getText() ??
                    '';
                return _buildEntryRow(
                  title: title,
                  subtitle: user.isNotEmpty ? user : loc.vaultHealthNoUsername,
                  trailingBadge: _strengthLabel(loc, item),
                  badgeColor: item.score == 0
                      ? KeyNestPalette.errorColorFor(isDark)
                      : KeyNestPalette.warningColorFor(isDark),
                  onTap: () async {
                    await Navigator.of(
                      context,
                    ).push(EntryDetailsScreen.route(entry: item.entry));
                    if (mounted && _scannedFile != null) {
                      await _startScan(_scannedFile!);
                    }
                  },
                );
              }).toList(),
            ),
            // Section 2: Reused Passwords
            _buildCategoryCard(
              categoryKey: 'reused',
              title: loc.vaultHealthReusedTitle,
              subtitle: report.reusedPasswordClusters.isEmpty
                  ? loc.vaultHealthReusedNone
                  : loc.vaultHealthReusedCount(
                      report.reusedPasswordClusters.length,
                    ),
              count: report.reusedPasswordClusters.length,
              icon: KeyNestSymbols.repeat,
              badgeColor: report.reusedPasswordClusters.isEmpty
                  ? KeyNestPalette.successColorFor(isDark)
                  : KeyNestPalette.warningColorFor(isDark),
              isExpanded: _expandedSections.contains('reused'),
              onToggle: () => _toggleSection('reused'),
              extraAction: report.reusedPasswordClusters.isNotEmpty
                  ? TextButton.icon(
                      onPressed: () => Navigator.of(
                        context,
                      ).push(KeyNestDuplicatesScreen.route()),
                      icon: const Icon(KeyNestSymbols.copyAll, size: 18),
                      label: Text(loc.vaultHealthOpenDuplicateCleaner),
                    )
                  : null,
              children: report.reusedPasswordClusters.expand((cluster) {
                return cluster.entries.map((entry) {
                  final title =
                      entry.getString(KdbxKeyCommon.TITLE)?.getText() ??
                      loc.categoryDetailUntitled;
                  final user =
                      entry.getString(KdbxKeyCommon.USER_NAME)?.getText() ?? '';
                  return _buildEntryRow(
                    title: title,
                    subtitle: user.isNotEmpty
                        ? user
                        : loc.vaultHealthNoUsername,
                    trailingBadge: loc.vaultHealthReusedBadge(cluster.count),
                    badgeColor: KeyNestPalette.warningColorFor(isDark),
                    onTap: () async {
                      await Navigator.of(
                        context,
                      ).push(EntryDetailsScreen.route(entry: entry));
                      if (mounted && _scannedFile != null) {
                        await _startScan(_scannedFile!);
                      }
                    },
                  );
                });
              }).toList(),
            ),
            // Section 3: Missing 2FA
            _buildCategoryCard(
              categoryKey: 'twoFa',
              title: loc.vaultHealthMissing2faTitle,
              subtitle: report.missing2FaEntries.isEmpty
                  ? loc.vaultHealthMissing2faNone
                  : loc.vaultHealthMissing2faCount(
                      report.missing2FaEntries.length,
                    ),
              count: report.missing2FaEntries.length,
              icon: KeyNestSymbols.phonelinkLock,
              badgeColor: report.missing2FaEntries.isEmpty
                  ? KeyNestPalette.successColorFor(isDark)
                  : KeyNestPalette.warningColorFor(isDark),
              isExpanded: _expandedSections.contains('twoFa'),
              onToggle: () => _toggleSection('twoFa'),
              children: report.missing2FaEntries.map((entry) {
                final title =
                    entry.getString(KdbxKeyCommon.TITLE)?.getText() ??
                    loc.categoryDetailUntitled;
                final user =
                    entry.getString(KdbxKeyCommon.USER_NAME)?.getText() ?? '';
                return _buildEntryRow(
                  title: title,
                  subtitle: user.isNotEmpty ? user : loc.vaultHealthNoUsername,
                  trailingBadge: loc.vaultHealthNo2faBadge,
                  badgeColor: KeyNestPalette.warningColorFor(isDark),
                  onTap: () async {
                    await Navigator.of(
                      context,
                    ).push(EntryDetailsScreen.route(entry: entry));
                    if (mounted && _scannedFile != null) {
                      await _startScan(_scannedFile!);
                    }
                  },
                );
              }).toList(),
            ),
            // Section 4: Expired Cards
            _buildCategoryCard(
              categoryKey: 'cards',
              title: loc.vaultHealthExpiredTitle,
              subtitle: report.expiredCardEntries.isEmpty
                  ? loc.vaultHealthExpiredNone
                  : loc.vaultHealthExpiredCount(
                      report.expiredCardEntries.length,
                    ),
              count: report.expiredCardEntries.length,
              icon: KeyNestSymbols.creditCardOff,
              badgeColor: report.expiredCardEntries.isEmpty
                  ? KeyNestPalette.successColorFor(isDark)
                  : KeyNestPalette.errorColorFor(isDark),
              isExpanded: _expandedSections.contains('cards'),
              onToggle: () => _toggleSection('cards'),
              children: report.expiredCardEntries.map((item) {
                final title =
                    item.entry.getString(KdbxKeyCommon.TITLE)?.getText() ??
                    loc.vaultHealthPaymentCardFallback;
                final holder =
                    item.entry.getString(KdbxKey('Cardholder'))?.getText() ??
                    '';
                return _buildEntryRow(
                  title: title,
                  subtitle: holder.isNotEmpty
                      ? loc.vaultHealthCardHolderAndExpiry(
                          holder,
                          item.expiryString,
                        )
                      : loc.vaultHealthCardExpiry(item.expiryString),
                  trailingBadge: loc.vaultHealthExpiredBadge,
                  badgeColor: KeyNestPalette.errorColorFor(isDark),
                  onTap: () async {
                    await Navigator.of(
                      context,
                    ).push(CardDetailsScreen.route(entry: item.entry));
                    if (mounted && _scannedFile != null) {
                      await _startScan(_scannedFile!);
                    }
                  },
                );
              }).toList(),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildVaultSelector(List<KdbxFile> openedFiles, bool isDark) {
    return KeyNestFieldGroup(
      margin: EdgeInsets.zero,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<KdbxFile>(
              isExpanded: true,
              value: _selectedVaultFile ?? _scannedFile,
              items: openedFiles.map((file) {
                final name =
                    file.body.meta.customData['keynest_display_name'] ??
                    file.body.meta.databaseName.get() ??
                    context.loc.commonVault;
                return DropdownMenuItem<KdbxFile>(
                  value: file,
                  child: Text(
                    name,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                );
              }).toList(),
              onChanged: (newFile) {
                if (newFile != null && newFile != _selectedVaultFile) {
                  setState(() {
                    _selectedVaultFile = newFile;
                  });
                  _startScan(newFile);
                }
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeroScoreCard(VaultHealthReport report, bool isDark) {
    final scoreColor = _scoreColor(report.healthScore, isDark);
    final loc = context.loc;
    final rating = _scoreRating(loc, report.healthScore);

    final theme = Theme.of(context);
    return KeyNestSurfaceCard(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          KeyNestWavyRing(
            value: report.healthScore / 100,
            color: scoreColor,
            trackColor: scoreColor.withValues(alpha: 0.18),
            size: 84,
            strokeWidth: 7,
            waves: 12,
            child: Text(
              '${report.healthScore}',
              style: theme.textTheme.headlineSmall,
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(rating, style: theme.textTheme.titleLarge),
                const SizedBox(height: 2),
                Text(
                  report.totalIssues == 0
                      ? loc.vaultHealthNoIssues(report.totalEntries)
                      : loc.vaultHealthNeedAttention(
                          report.itemsNeedingAttention,
                          report.totalEntries,
                        ),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: KeyNestTokens.textSecondaryFor(isDark),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryCard({
    required String categoryKey,
    required String title,
    required String subtitle,
    required int count,
    required IconData icon,
    required Color badgeColor,
    required bool isExpanded,
    required VoidCallback onToggle,
    required List<Widget> children,
    Widget? extraAction,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        InkWell(
          onTap: count > 0 ? onToggle : null,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 11,
            ),
            child: Row(
              children: [
                count == 0
                    ? KeyNestTileIcon(icon: icon, hue: KeyNestHue.neutral)
                    : KeyNestTileIcon(icon: icon, color: badgeColor),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: KeyNestTokens.textSecondaryFor(isDark),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                if (count == 0)
                  Icon(
                    KeyNestSymbols.check,
                    size: 20,
                    color: KeyNestPalette.successColorFor(isDark),
                  )
                else ...[
                  Text(
                    '$count',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: badgeColor,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Tooltip(
                    message: isExpanded
                        ? context.loc.vaultHealthCollapse
                        : context.loc.vaultHealthExpand,
                    child: Icon(
                      isExpanded
                          ? KeyNestSymbols.expandLess
                          : KeyNestSymbols.expandMore,
                      size: 20,
                      color: KeyNestTokens.textSecondaryFor(isDark),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        if (extraAction != null)
          Padding(
            padding: EdgeInsets.fromLTRB(_titleInset - 12, 0, 16, 8),
            child: Align(alignment: Alignment.centerLeft, child: extraAction),
          ),
        if (isExpanded && count > 0) ...[
          const Divider(height: 1),
          ...children,
        ],
      ],
    );
  }

  /// Where the titles of the categories start.
  static double get _titleInset => 16 + KeyNestTileIcon.size + 14;

  Widget _buildEntryRow({
    required String title,
    required String subtitle,
    required String trailingBadge,
    required Color badgeColor,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: ListTile(
        dense: true,
        contentPadding: EdgeInsets.only(left: _titleInset, right: 16),
        title: Text(
          title,
          style: Theme.of(context).textTheme.bodyLarge,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          subtitle,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              trailingBadge,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: badgeColor),
            ),
            const SizedBox(width: 6),
            const KeyNestTileChevron(),
          ],
        ),
        onTap: onTap,
      ),
    );
  }
}
