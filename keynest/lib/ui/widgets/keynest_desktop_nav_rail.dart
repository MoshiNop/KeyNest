import 'package:flutter/material.dart';
import 'package:keynest/bloc/analytics.dart';
import 'package:keynest/bloc/kdbx_bloc.dart';
import 'package:keynest/services/keynest_pending_login_memory.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/services/security_service.dart';
import 'package:keynest/ui/design_system/design_tokens.dart';
import 'package:keynest/ui/screens/keynest_vault_manager_screen.dart';
import 'package:keynest/ui/screens/locked_screen.dart';
import 'package:keynest/ui/screens/preferences.dart';
import 'package:keynest/utils/constants.dart';
import 'package:provider/provider.dart';

/// A folder shown in the sidebar.
class KeyNestSidebarFolder {
  const KeyNestSidebarFolder({
    required this.name,
    required this.onTap,
    this.isSelected = false,
    this.isTrash = false,
  });

  final String name;
  final VoidCallback onTap;
  final bool isSelected;
  final bool isTrash;
}

/// Desktop sidebar: vault switcher, item types, folders and app actions.
///
/// With [isCompact] it folds down to an icon rail for mid-sized windows.
class KeyNestDesktopNavRail extends StatelessWidget {
  const KeyNestDesktopNavRail({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.counts = const {},
    this.isCompact = false,
    this.vaultName,
    this.onVaultTap,
    this.folders = const [],
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final Map<int, int> counts;
  final bool isCompact;

  /// Name shown in the vault switcher.
  final String? vaultName;

  /// Opens the vault picker, anchored to the given context.
  final ValueChanged<BuildContext>? onVaultTap;
  final List<KeyNestSidebarFolder> folders;

  static const double width = 212;
  static const double compactWidth = 60;

  static const _navItems = [
    _RailItemData(
      icon: Icons.key_outlined,
      label: 'Secrets',
      tooltip: 'Secrets / Passwords (Ctrl+1)',
    ),
    _RailItemData(
      icon: Icons.badge_outlined,
      label: 'Records',
      tooltip: 'Personal Records & IDs (Ctrl+2)',
    ),
    _RailItemData(
      icon: Icons.credit_card_outlined,
      label: 'Cards',
      tooltip: 'Payment Cards (Ctrl+3)',
    ),
    _RailItemData(
      icon: Icons.sticky_note_2_outlined,
      label: 'Notes',
      tooltip: 'Encrypted Notes (Ctrl+4)',
    ),
    _RailItemData(
      icon: Icons.shield_outlined,
      label: '2FA',
      tooltip: 'Authenticator Codes (Ctrl+5)',
    ),
  ];

  Future<void> _lock(BuildContext context) async {
    context.read<Analytics>().events.trackActionPressed(action: 'lockFiles');
    final nav = Navigator.of(context, rootNavigator: true);
    final kdbxBloc = context.read<KdbxBloc>();
    KeyNestClipboard.clearNow();
    QuickUnlockStorage.clearSession();
    KeyNestPendingLoginMemory.instance.clear();
    if (kdbxBloc.isSaving) {
      try {
        await kdbxBloc.waitForPendingSaves();
      } catch (_) {}
    }
    await kdbxBloc.closeAllFiles(clearQuickUnlock: false);
    nav.pushAndRemoveUntil(LockedScreen.route(), (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: isCompact ? compactWidth : width,
      color: KeyNestTokens.sidebar(isDark),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 56,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 10, 10, 6),
              child: _VaultSwitcher(
                name: vaultName ?? AppConstants.keyNest,
                isCompact: isCompact,
                isDark: isDark,
                onTap: onVaultTap,
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(10, 6, 10, 12),
              children: [
                for (var i = 0; i < _navItems.length; i++)
                  _RailTile(
                    icon: _navItems[i].icon,
                    label: _navItems[i].label,
                    tooltip: _navItems[i].tooltip,
                    isSelected: currentIndex == i,
                    count: counts[i] ?? 0,
                    isDark: isDark,
                    isCompact: isCompact,
                    onTap: () {
                      onTap(i);
                      KeyNestVaultScope.instance.setActiveTab(i);
                    },
                  ),
                if (!isCompact && folders.isNotEmpty) ...[
                  Padding(
                    padding: const EdgeInsets.fromLTRB(10, 20, 10, 6),
                    child: Text(
                      'Folders',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: KeyNestTokens.textTertiaryFor(isDark),
                      ),
                    ),
                  ),
                  for (final folder in folders)
                    _RailTile(
                      icon: folder.isTrash
                          ? Icons.delete_outline_rounded
                          : Icons.folder_outlined,
                      label: folder.name,
                      isSelected: folder.isSelected,
                      isQuiet: true,
                      isDark: isDark,
                      isCompact: false,
                      onTap: folder.onTap,
                    ),
                ],
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 6, 10, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _RailTile(
                  icon: Icons.inventory_2_outlined,
                  label: 'Vaults',
                  tooltip: 'Manage Vaults',
                  isDark: isDark,
                  isCompact: isCompact,
                  onTap: () => Navigator.of(
                    context,
                  ).push(KeyNestVaultManagerScreen.route()),
                ),
                _RailTile(
                  icon: Icons.settings_outlined,
                  label: 'Settings',
                  tooltip: 'Settings',
                  isDark: isDark,
                  isCompact: isCompact,
                  onTap: () =>
                      Navigator.of(context).push(PreferencesScreen.route()),
                ),
                _RailTile(
                  icon: Icons.lock_outline_rounded,
                  label: 'Lock',
                  tooltip: 'Lock Vault',
                  isDark: isDark,
                  isCompact: isCompact,
                  onTap: () => _lock(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RailItemData {
  const _RailItemData({
    required this.icon,
    required this.label,
    required this.tooltip,
  });

  final IconData icon;
  final String label;
  final String tooltip;
}

class _VaultSwitcher extends StatelessWidget {
  const _VaultSwitcher({
    required this.name,
    required this.isCompact,
    required this.isDark,
    this.onTap,
  });

  final String name;
  final bool isCompact;
  final bool isDark;
  final ValueChanged<BuildContext>? onTap;

  @override
  Widget build(BuildContext context) {
    final logo = Image.asset(
      AssetConstants.logoIcon,
      width: 24,
      height: 24,
      filterQuality: FilterQuality.medium,
    );
    return Tooltip(
      message: onTap == null ? AppConstants.keyNest : 'Switch vault',
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(KeyNestTokens.radiusCompact),
          onTap: onTap == null ? null : () => onTap!(context),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: isCompact
                ? Center(child: logo)
                : Row(
                    children: [
                      logo,
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(
                                color: KeyNestTokens.textPrimaryFor(isDark),
                              ),
                        ),
                      ),
                      if (onTap != null)
                        Icon(
                          Icons.unfold_more_rounded,
                          size: 16,
                          color: KeyNestTokens.textTertiaryFor(isDark),
                        ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _RailTile extends StatelessWidget {
  const _RailTile({
    required this.icon,
    required this.label,
    required this.isDark,
    required this.isCompact,
    required this.onTap,
    this.tooltip,
    this.isSelected = false,
    this.isQuiet = false,
    this.count = 0,
  });

  final IconData icon;
  final String label;
  final String? tooltip;
  final bool isDark;
  final bool isCompact;
  final bool isSelected;

  /// Folders: marked by a neutral fill, so the accent stays on the item type.
  final bool isQuiet;
  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final primary = KeyNestTokens.primaryColorFor(isDark);
    final foreground = isSelected
        ? (isQuiet ? KeyNestTokens.textPrimaryFor(isDark) : primary)
        : KeyNestTokens.textSecondaryFor(isDark);
    final labelColor = isSelected
        ? foreground
        : KeyNestTokens.textPrimaryFor(isDark);
    final fill = !isSelected
        ? Colors.transparent
        : (isDark
              ? Colors.white.withValues(alpha: isQuiet ? 0.07 : 0.09)
              : (isQuiet
                    ? Colors.black.withValues(alpha: 0.05)
                    : Colors.white));
    final radius = BorderRadius.circular(KeyNestTokens.radiusCompact);

    final tile = Padding(
      padding: const EdgeInsets.symmetric(vertical: 1),
      child: Material(
        color: fill,
        borderRadius: radius,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: SizedBox(
            height: isCompact ? 38 : 32,
            child: isCompact
                ? Center(child: Icon(icon, size: 19, color: foreground))
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      children: [
                        Icon(icon, size: 17, color: foreground),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.titleSmall
                                ?.copyWith(
                                  color: labelColor,
                                  fontWeight: isSelected
                                      ? FontWeight.w600
                                      : FontWeight.w500,
                                ),
                          ),
                        ),
                        if (count > 0)
                          Text(
                            count.toString(),
                            style: Theme.of(context).textTheme.labelMedium
                                ?.copyWith(
                                  color: isSelected
                                      ? foreground
                                      : KeyNestTokens.textTertiaryFor(isDark),
                                  fontFeatures: const [
                                    FontFeature.tabularFigures(),
                                  ],
                                ),
                          ),
                      ],
                    ),
                  ),
          ),
        ),
      ),
    );

    return tooltip == null
        ? tile
        : Tooltip(
            message: tooltip,
            waitDuration: Duration(milliseconds: isCompact ? 300 : 900),
            child: tile,
          );
  }
}
