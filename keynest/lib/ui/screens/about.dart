import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:keynest/env/_base.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/services/keynest_github_service.dart';
import 'package:keynest/services/keynest_support_service.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/ui/widgets/keynest_notice.dart';
import 'package:keynest/ui/widgets/keynest_settings_tile.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

/// Redesigned, dynamic, GitHub-powered About screen for KeyNest.
class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  static MaterialPageRoute<void> route() => MaterialPageRoute(
    settings: const RouteSettings(name: '/about'),
    builder: (context) => const AboutScreen(),
  );

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  late Future<KeyNestAboutData> _aboutDataFuture;
  String _version = '';
  bool _isRefreshing = false;

  @override
  void initState() {
    super.initState();
    _loadPackageInfo();
    _aboutDataFuture = KeyNestGitHubService.fetchAboutData();
  }

  Future<void> _loadPackageInfo() async {
    try {
      final info = await PackageInfo.fromPlatform();
      if (mounted) {
        setState(() {
          _version = 'v${info.version}';
        });
      }
    } catch (_) {}
  }

  Future<void> _handleRefresh() async {
    setState(() {
      _isRefreshing = true;
      _aboutDataFuture = KeyNestGitHubService.fetchAboutData(
        forceRefresh: true,
      );
    });
    try {
      await _aboutDataFuture;
    } finally {
      if (mounted) {
        setState(() {
          _isRefreshing = false;
        });
      }
    }
  }

  Future<void> _safeLaunchUrl(String url) async {
    final uri = Uri.parse(url);
    try {
      final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!ok) {
        await launchUrl(uri);
      }
    } catch (_) {
      if (mounted) {
        await Clipboard.setData(ClipboardData(text: url));
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Could not open browser. Link copied: $url'),
              duration: const Duration(seconds: 2),
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('About KeyNest'),
        actions: [
          IconButton(
            icon: _isRefreshing
                ? const KeyNestLoader(size: 26)
                : const Icon(KeyNestSymbols.refresh),
            tooltip: 'Refresh Repository Info',
            onPressed: _isRefreshing ? null : _handleRefresh,
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _handleRefresh,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: keyNestPageInset),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // App Identity Card
                  _buildAppIdentityCard(isDark),
                  const SizedBox(height: 16),

                  // Dynamic GitHub Content
                  FutureBuilder<KeyNestAboutData>(
                    future: _aboutDataFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting &&
                          !snapshot.hasData) {
                        return _buildLoadingState(isDark);
                      }

                      final data = snapshot.data ?? KeyNestAboutData.fallback;

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (data.isRateLimited) ...[
                            KeyNestNotice(
                              tone: KeyNestSemanticTone.warning,
                              icon: KeyNestSymbols.speed,
                              title: 'GitHub API Rate Limit',
                              message:
                                  'Showing cached repository details. Rate limit resets shortly.',
                            ),
                            const SizedBox(height: 24),
                          ] else if (data.errorMessage != null) ...[
                            KeyNestNotice(
                              tone: KeyNestSemanticTone.warning,
                              icon: KeyNestSymbols.wifiOff,
                              title: 'Offline / Cached View',
                              message: data.errorMessage!,
                            ),
                            const SizedBox(height: 24),
                          ],

                          // Project Information
                          _buildProjectInfoCard(data.repo),

                          // Latest Release
                          if (data.latestRelease != null) ...[
                            _buildReleaseCard(data.latestRelease!, isDark),
                          ],

                          // Open-Source Licenses & Legal
                          _buildLicensesCard(data.repo),

                          // Contact & Support
                          _buildSupportCard(),
                          const SizedBox(height: 4),

                          // Footer
                          Center(
                            child: Text(
                              'KeyNest • Secure KeePass Password Manager\nZero-Knowledge Architecture',
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: KeyNestTokens.textTertiaryFor(isDark),
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAppIdentityCard(bool isDark) {
    final theme = Theme.of(context);
    final secondary = theme.textTheme.bodyMedium?.copyWith(
      color: KeyNestTokens.textSecondaryFor(isDark),
    );
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
      child: Column(
        children: [
          KeyNestEntrance(
            child: Image.asset(
              'assets/images/logo_icon.png',
              width: 88,
              height: 88,
              filterQuality: FilterQuality.medium,
            ),
          ),
          const SizedBox(height: 12),
          Text('KeyNest', style: theme.textTheme.headlineSmall),
          const SizedBox(height: 2),
          Text(_version, style: secondary),
          const SizedBox(height: 10),
          Text(
            'Free, open-source, cross-platform password manager built on the KeePass KDBX format.',
            textAlign: TextAlign.center,
            style: secondary,
          ),
          const SizedBox(height: 4),
          TextButton.icon(
            onPressed: () => _safeLaunchUrl('https://github.com/MoshiNop'),
            icon: const FaIcon(FontAwesomeIcons.github, size: 14),
            label: const Text('Moshiur Rahman'),
          ),
        ],
      ),
    );
  }

  Widget _buildProjectInfoCard(
    GitHubRepoInfo repo,
  ) {
    return _buildSectionCard(
      title: 'Project Information',
      children: [
        _buildListRow(
          icon: FontAwesomeIcons.github,
          title: 'GitHub Repository',
          subtitle: repo.fullName,
          onTap: () => _safeLaunchUrl(repo.htmlUrl),
        ),
        _buildListRow(
          icon: KeyNestSymbols.menuBook,
          title: 'User Guide & Documentation',
          subtitle: 'Read the official handbook',
          onTap: () =>
              _safeLaunchUrl(KeyNestSupportService.officialUserGuideUrl),
        ),
        _buildListRow(
          icon: KeyNestSymbols.bugReport,
          title: 'Issue Tracker',
          subtitle: 'Report bugs and feature requests',
          onTap: () => _safeLaunchUrl('${repo.htmlUrl}/issues'),
        ),
        _buildListRow(
          icon: KeyNestSymbols.volunteerActivism,
          title: 'Contribution Guidelines',
          subtitle: 'Learn how to contribute to KeyNest',
          onTap: () =>
              _safeLaunchUrl('${repo.htmlUrl}/blob/main/CONTRIBUTING.md'),
        ),
      ],
    );
  }

  Widget _buildReleaseCard(
    GitHubRelease release,
    bool isDark,
  ) {
    final theme = Theme.of(context);
    return _buildSectionCard(
      title: 'Latest Release',
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      release.name.isNotEmpty ? release.name : release.tagName,
                      style: theme.textTheme.titleMedium,
                    ),
                  ),
                  if (!release.name.contains(release.tagName)) ...[
                    const SizedBox(width: 12),
                    Text(
                      release.tagName,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: KeyNestTokens.textSecondaryFor(isDark),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 4),
              Text(
                release.body.trim().isNotEmpty
                    ? release.body
                          .split('\n')
                          .first
                          .replaceAll(RegExp(r'^[#*\s]+'), '')
                    : 'Initial production release for Android and Desktop.',
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: KeyNestTokens.textSecondaryFor(isDark),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  // Shares follow the length of the labels.
                  Expanded(
                    flex: 6,
                    child: _buildReleaseButton(
                      icon: KeyNestSymbols.openInNew,
                      label: 'Release Notes',
                      style: keyNestTonalButton(context),
                      url: release.htmlUrl,
                    ),
                  ),
                  if (release.apkDownloadUrl case final apkUrl?
                      when KeyNestSupportService.offersApkDownload()) ...[
                    const SizedBox(width: 8),
                    Expanded(
                      flex: 5,
                      child: _buildReleaseButton(
                        icon: KeyNestSymbols.download,
                        label: 'APK Asset',
                        url: apkUrl,
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// One of the buttons that share a line. The label shrinks before it wraps.
  Widget _buildReleaseButton({
    required IconData icon,
    required String label,
    required String url,
    ButtonStyle style = const ButtonStyle(),
  }) => FilledButton.icon(
    style: style.copyWith(
      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: 8),
      ),
    ),
    icon: Icon(icon, size: 18),
    label: FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(label, maxLines: 1),
    ),
    onPressed: () => _safeLaunchUrl(url),
  );

  Widget _buildLicensesCard(
    GitHubRepoInfo repo,
  ) {
    return _buildSectionCard(
      title: 'Open-Source Licenses',
      children: [
        _buildListRow(
          icon: KeyNestSymbols.shield,
          title: 'Project License',
          subtitle: '${repo.licenseName} (GNU GPL v3.0)',
          onTap: () => _safeLaunchUrl('${repo.htmlUrl}/blob/main/LICENSE'),
        ),
        _buildListRow(
          icon: KeyNestSymbols.privacyTip,
          title: 'Privacy Policy',
          subtitle: 'What KeyNest stores and what leaves your device',
          onTap: () => _safeLaunchUrl(
            'https://github.com/MoshiNop/keynest/blob/main/PRIVACY.md',
          ),
        ),
        _buildListRow(
          icon: KeyNestSymbols.source,
          title: 'Third-Party Dependency Licenses',
          subtitle: 'View bundled open-source package licenses',
          onTap: () {
            showLicensePage(
              context: context,
              applicationName: 'KeyNest',
              applicationVersion: _version,
              applicationIcon: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Image.asset(
                  'assets/images/logo_icon.png',
                  width: 48,
                  height: 48,
                  errorBuilder: (_, _, _) => const Icon(
                    KeyNestSymbols.shield,
                    size: 36,
                    color: KeyNestPalette.primary,
                  ),
                ),
              ),
              applicationLegalese: '© KeyNest • GPL-3.0',
            );
          },
        ),
      ],
    );
  }

  Widget _buildSupportCard() {
    return _buildSectionCard(
      title: 'Help & Contact',
      children: [
        _buildListRow(
          icon: KeyNestSymbols.mail,
          title: 'Email KeyNest Support',
          subtitle: KeyNestSupportService.supportEmail,
          onTap: () => KeyNestSupportService.contactSupport(context),
        ),
        _buildListRow(
          icon: KeyNestSymbols.article,
          title: 'Send Diagnostic Logs',
          subtitle: 'Safely prepare and share diagnostic info',
          onTap: () => KeyNestSupportService.sendLogs(context),
        ),
      ],
    );
  }

  Widget _buildSectionCard({
    required String title,
    required List<Widget> children,
  }) {
    return KeyNestSettingsGroup(
      header: title,
      margin: const EdgeInsets.only(bottom: 24),
      children: children,
    );
  }

  Widget _buildListRow({
    required dynamic icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return KeyNestSettingsTile(
      icon: icon,
      title: title,
      subtitle: subtitle,
      onTap: onTap,
    );
  }

  Widget _buildLoadingState(bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Center(
        child: Column(
          children: [
            const KeyNestLoader(size: 56),
            const SizedBox(height: 20),
            Text(
              'Loading KeyNest project data from GitHub...',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: KeyNestTokens.textSecondaryFor(isDark),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Backwards-compatibility wrapper for any legacy callers of KeyNestAboutDialog.
class KeyNestAboutDialog extends StatelessWidget {
  const KeyNestAboutDialog({super.key, required this.env});

  final Env env;

  @override
  Widget build(BuildContext context) {
    return const AboutScreen();
  }

  static void openDialog(BuildContext context) {
    KeyNestSupportService.openAbout(context);
  }

  static PopupMenuItem<VoidCallback> createAboutMenuItem(BuildContext context) {
    final loc = AppLocalizations.of(context);
    return PopupMenuItem<VoidCallback>(
      value: () {
        KeyNestSupportService.openAbout(context);
      },
      child: ListTile(
        leading: const ImageIcon(AssetImage('assets/images/logo_mark.png')),
        title: Text(loc.menuItemAbout),
      ),
    );
  }
}
