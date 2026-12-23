import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:keynest/env/_base.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/services/keynest_github_service.dart';
import 'package:keynest/services/keynest_support_service.dart';
import 'package:keynest/theme.dart';
import 'package:keynest/ui/design_system/design_system.dart';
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
  PackageInfo? _packageInfo;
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
          _packageInfo = info;
        });
      }
    } catch (_) {}
  }

  Future<void> _handleRefresh() async {
    setState(() {
      _isRefreshing = true;
      _aboutDataFuture = KeyNestGitHubService.fetchAboutData(forceRefresh: true);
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

    final accentColor = isDark
        ? KeyNestPalette.primaryDark
        : KeyNestPalette.primary;
    final bgColor = isDark
        ? KeyNestTokens.darkBackground
        : KeyNestTokens.lightBackground;
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: const Text(
          'About KeyNest',
        ),
        centerTitle: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: _isRefreshing
                ? SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(accentColor),
                    ),
                  )
                : const Icon(Icons.refresh_rounded),
            tooltip: 'Refresh Repository Info',
            onPressed: _isRefreshing ? null : _handleRefresh,
          ),
        ],
      ),
      body: RefreshIndicator(
        color: accentColor,
        onRefresh: _handleRefresh,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
                            _buildNoticeBanner(
                              icon: Icons.speed_rounded,
                              title: 'GitHub API Rate Limit',
                              message:
                                  'Showing cached repository details. Rate limit resets shortly.',
                              isDark: isDark,
                            ),
                            const SizedBox(height: 14),
                          ] else if (data.errorMessage != null) ...[
                            _buildNoticeBanner(
                              icon: Icons.wifi_off_rounded,
                              title: 'Offline / Cached View',
                              message: data.errorMessage!,
                              isDark: isDark,
                            ),
                            const SizedBox(height: 14),
                          ],

                          // Project Information
                          _buildProjectInfoCard(data.repo, isDark),
                          const SizedBox(height: 16),

                          // Latest Release
                          if (data.latestRelease != null) ...[
                            _buildReleaseCard(data.latestRelease!, isDark),
                            const SizedBox(height: 16),
                          ],

                          // Open-Source Licenses & Legal
                          _buildLicensesCard(data.repo, isDark),
                          const SizedBox(height: 16),

                          // Contact & Support
                          _buildSupportCard(isDark),
                          const SizedBox(height: 28),

                          // Footer
                          Center(
                            child: Text(
                              'KeyNest • Secure KeePass Password Manager\nZero-Knowledge Architecture',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 12,
                                height: 1.5,
                                color: isDark
                                    ? KeyNestPalette.textTertiaryDark
                                    : KeyNestPalette.textTertiaryLight,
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
    final versionStr = _packageInfo != null
        ? 'v${_packageInfo!.version} (Build ${_packageInfo!.buildNumber})'
        : 'v1.0.1 (Build 2)';

    final theme = Theme.of(context);
    final secondary = theme.textTheme.bodyMedium?.copyWith(
      color: KeyNestTokens.textSecondaryFor(isDark),
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        children: [
          Image.asset(
            'assets/images/logo_icon.png',
            width: 56,
            height: 56,
            filterQuality: FilterQuality.medium,
          ),
          const SizedBox(height: 12),
          Text('KeyNest', style: theme.textTheme.headlineSmall),
          const SizedBox(height: 2),
          Text(versionStr, style: secondary),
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

  Widget _buildNoticeBanner({
    required IconData icon,
    required String title,
    required String message,
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: (isDark ? const Color(0xFF262015) : const Color(0xFFFFF9E6)),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: (isDark ? Colors.amber.shade700 : Colors.amber.shade400).withValues(alpha: 0.35),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: Colors.amber.shade600),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.amber.shade200 : Colors.amber.shade900,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  message,
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark ? Colors.amber.shade100 : Colors.amber.shade800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProjectInfoCard(
    GitHubRepoInfo repo,
    bool isDark,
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
          icon: Icons.menu_book_rounded,
          title: 'User Guide & Documentation',
          subtitle: 'Read the official handbook',
          onTap: () => _safeLaunchUrl(KeyNestSupportService.officialUserGuideUrl),
        ),
        _buildListRow(
          icon: Icons.bug_report_outlined,
          title: 'Issue Tracker',
          subtitle: 'Report bugs and feature requests',
          onTap: () => _safeLaunchUrl('${repo.htmlUrl}/issues'),
        ),
        _buildListRow(
          icon: Icons.volunteer_activism_outlined,
          title: 'Contribution Guidelines',
          subtitle: 'Learn how to contribute to KeyNest',
          onTap: () => _safeLaunchUrl('${repo.htmlUrl}/blob/main/CONTRIBUTING.md'),
        ),
      ],
    );
  }

  Widget _buildReleaseCard(
    GitHubRelease release,
    bool isDark,
  ) {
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
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: KeyNestTokens.hover(isDark),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      release.tagName,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: KeyNestPalette.primaryColorFor(isDark),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                release.body.trim().isNotEmpty
                    ? release.body.split('\n').first.replaceAll(RegExp(r'^[#*\s]+'), '')
                    : 'Initial production release for Android and Desktop.',
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13,
                  height: 1.35,
                  color: isDark
                      ? KeyNestPalette.textSecondaryDark
                      : KeyNestPalette.textSecondaryLight,
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  OutlinedButton.icon(
                    icon: const Icon(Icons.open_in_new_rounded, size: 16),
                    label: const Text('Release Notes'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: KeyNestPalette.primaryColorFor(isDark),
                      side: BorderSide(
                        color: isDark ? Colors.white24 : Colors.black12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () => _safeLaunchUrl(release.htmlUrl),
                  ),
                  if (release.apkDownloadUrl != null) ...[
                    const SizedBox(width: 10),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.download_rounded, size: 16),
                      label: const Text('APK Asset'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: KeyNestPalette.primaryColorFor(isDark),
                        foregroundColor: isDark ? KeyNestPalette.onPrimaryDark : Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () => _safeLaunchUrl(release.apkDownloadUrl!),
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

  Widget _buildLicensesCard(
    GitHubRepoInfo repo,
    bool isDark,
  ) {
    return _buildSectionCard(
      title: 'Open-Source Licenses',
      children: [
        _buildListRow(
          icon: Icons.shield_outlined,
          title: 'Project License',
          subtitle: '${repo.licenseName} (GNU GPL v3.0)',
          onTap: () => _safeLaunchUrl('${repo.htmlUrl}/blob/main/LICENSE'),
        ),
        _buildListRow(
          icon: Icons.privacy_tip_outlined,
          title: 'Privacy Policy',
          subtitle: 'What KeyNest stores and what leaves your device',
          onTap: () => _safeLaunchUrl(
            'https://github.com/MoshiNop/keynest/blob/main/PRIVACY.md',
          ),
        ),
        _buildListRow(
          icon: Icons.source_outlined,
          title: 'Third-Party Dependency Licenses',
          subtitle: 'View bundled open-source package licenses',
          onTap: () {
            showLicensePage(
              context: context,
              applicationName: 'KeyNest',
              applicationVersion: _packageInfo != null
                  ? 'v${_packageInfo!.version} (Build ${_packageInfo!.buildNumber})'
                  : 'v1.0.1',
              applicationIcon: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Image.asset(
                  'assets/images/logo_icon.png',
                  width: 48,
                  height: 48,
                  errorBuilder: (_, _, _) => const Icon(
                    Icons.shield_rounded,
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

  Widget _buildSupportCard(bool isDark) {
    return _buildSectionCard(
      title: 'Help & Contact',
      children: [
        _buildListRow(
          icon: Icons.mail_outline_rounded,
          title: 'Email KeyNest Support',
          subtitle: KeyNestSupportService.supportEmail,
          onTap: () => KeyNestSupportService.contactSupport(context),
        ),
        _buildListRow(
          icon: Icons.article_outlined,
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
    return KeyNestFieldGroup(
      title: title,
      margin: EdgeInsets.zero,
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
    final accentColor = isDark
        ? KeyNestPalette.primaryDark
        : KeyNestPalette.primary;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Center(
        child: Column(
          children: [
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(accentColor),
              strokeWidth: 2.5,
            ),
            const SizedBox(height: 16),
            Text(
              'Loading KeyNest project data from GitHub...',
              style: TextStyle(
                fontSize: 13,
                color: isDark
                    ? KeyNestPalette.textSecondaryDark
                    : KeyNestPalette.textSecondaryLight,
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
        leading: const ImageIcon(AssetImage('assets/images/logo_icon.png')),
        title: Text(loc.menuItemAbout),
      ),
    );
  }
}
