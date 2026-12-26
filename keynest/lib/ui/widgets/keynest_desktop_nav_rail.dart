import 'package:flutter/material.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/services/keynest_preferences_service.dart';
import 'package:keynest/ui/design_system/design_tokens.dart';
import 'package:keynest/ui/design_system/motion.dart';
import 'package:keynest/ui/design_system/shapes.dart';
import 'package:keynest/ui/design_system/symbols.dart';
import 'package:keynest/ui/screens/keynest_vault_manager_screen.dart';
import 'package:keynest/ui/screens/preferences.dart';
import 'package:keynest/ui/widgets/keynest_lock.dart';
import 'package:keynest/ui/widgets/keynest_nav_bar.dart';
import 'package:keynest/utils/constants.dart';
import 'package:keynest/utils/loc.dart';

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

  static const double width = 224;
  static const double compactWidth = 72;

  static List<_RailItemData> _navItems(AppLocalizations loc) => [
    _RailItemData(
      icon: KeyNestSymbols.key,
      selectedIcon: KeyNestSymbols.keyFilled,
      label: loc.homeTabSecrets,
      tooltip: loc.navRailTooltipSecrets,
    ),
    _RailItemData(
      icon: KeyNestSymbols.badge,
      selectedIcon: KeyNestSymbols.badgeFilled,
      label: loc.homeTabRecords,
      tooltip: loc.navRailTooltipRecords,
    ),
    _RailItemData(
      icon: KeyNestSymbols.creditCard,
      selectedIcon: KeyNestSymbols.creditCardFilled,
      label: loc.homeTabCards,
      tooltip: loc.navRailTooltipCards,
    ),
    _RailItemData(
      icon: KeyNestSymbols.stickyNote2,
      selectedIcon: KeyNestSymbols.stickyNote2Filled,
      label: loc.homeTabNotes,
      tooltip: loc.navRailTooltipNotes,
    ),
    _RailItemData(
      icon: KeyNestSymbols.shield,
      selectedIcon: KeyNestSymbols.shieldFilled,
      label: loc.homeTab2fa,
      tooltip: loc.navRailTooltip2fa,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final loc = context.loc;
    final navItems = _navItems(loc);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: isCompact ? compactWidth : width,
      color: KeyNestTokens.sidebar(isDark),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 64,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
              children: [
                Stack(
                  children: [
                    // One block for all types, so that it can travel.
                    AnimatedPositioned(
                      duration: KeyNestMotion.duration(
                        context,
                        KeyNestMotion.spatial,
                      ),
                      curve: KeyNestMotion.spatial.curve,
                      top: currentIndex * _RailTile.extent(isCompact) + 2,
                      left: 0,
                      right: 0,
                      height: _RailTile.extent(isCompact) - 4,
                      child: AnimatedContainer(
                        duration: KeyNestMotion.effects.duration,
                        decoration: BoxDecoration(
                          color: KeyNestBottomNav.blockColor(
                            currentIndex,
                            isDark,
                            // In light mode lighter than the sidebar, like
                            // everything else that is raised from it.
                            isDark
                                ? KeyNestTokens.sidebarDark
                                : KeyNestTokens.lightSurface,
                          ),
                          borderRadius: _RailTile.radius,
                        ),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (var i = 0; i < navItems.length; i++)
                          _RailTile(
                            icon: currentIndex == i
                                ? navItems[i].selectedIcon
                                : navItems[i].icon,
                            hue: KeyNestHue.forTab(i),
                            label: navItems[i].label,
                            tooltip: navItems[i].tooltip,
                            isSelected: currentIndex == i,
                            count: counts[i] ?? 0,
                            isDark: isDark,
                            isCompact: isCompact,
                            onTap: () {
                              onTap(i);
                              KeyNestVaultScope.instance.setActiveTab(i);
                            },
                          ),
                      ],
                    ),
                  ],
                ),
                if (!isCompact && folders.isNotEmpty) ...[
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 24, 12, 8),
                    child: Text(
                      loc.navRailFolders,
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: KeyNestTokens.textTertiaryFor(isDark),
                      ),
                    ),
                  ),
                  for (final folder in folders)
                    _RailTile(
                      icon: folder.isTrash
                          ? KeyNestSymbols.delete
                          : KeyNestSymbols.folder,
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
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _RailTile(
                  icon: KeyNestSymbols.inventory2,
                  label: loc.navRailVaults,
                  tooltip: loc.homeManageVaults,
                  isDark: isDark,
                  isCompact: isCompact,
                  onTap: () => Navigator.of(
                    context,
                  ).push(KeyNestVaultManagerScreen.route()),
                ),
                _RailTile(
                  icon: KeyNestSymbols.settings,
                  label: loc.preferenceTitle,
                  tooltip: loc.preferenceTitle,
                  isDark: isDark,
                  isCompact: isCompact,
                  onTap: () =>
                      Navigator.of(context).push(PreferencesScreen.route()),
                ),
                _RailTile(
                  icon: KeyNestSymbols.lock,
                  label: loc.navRailLock,
                  tooltip: loc.homeLockVault,
                  isDark: isDark,
                  isCompact: isCompact,
                  onTap: () => keyNestLockVaults(context),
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
    required this.selectedIcon,
    required this.label,
    required this.tooltip,
  });

  final IconData icon;
  final IconData selectedIcon;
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
      width: 32,
      height: 32,
      filterQuality: FilterQuality.medium,
    );
    return Tooltip(
      message: onTap == null
          ? AppConstants.keyNest
          : context.loc.homeSwitchVault,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: _RailTile.radius,
          onTap: onTap == null ? null : () => onTap!(context),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(6, 0, 10, 0),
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
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                                color: KeyNestTokens.textPrimaryFor(isDark),
                              ),
                        ),
                      ),
                      if (onTap != null)
                        Icon(
                          KeyNestSymbols.unfoldMore,
                          size: 18,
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
    this.hue,
  });

  static const radius = BorderRadius.all(
    Radius.circular(KeyNestTokens.radiusCompact),
  );

  /// Set for item types, whose selection block is drawn behind the tiles.
  final KeyNestHue? hue;

  static double extent(bool isCompact) => isCompact ? 52 : 44;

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
    final foreground = isSelected
        ? (hue?.content(isDark) ?? KeyNestTokens.textPrimaryFor(isDark))
        : KeyNestTokens.textSecondaryFor(isDark);
    final labelColor = isSelected
        ? foreground
        : KeyNestTokens.textPrimaryFor(isDark);
    final fill = isSelected && hue == null
        ? KeyNestTokens.segment(isDark)
        : Colors.transparent;

    final tile = Padding(
      padding: EdgeInsets.symmetric(vertical: isQuiet ? 1 : 2),
      child: Material(
        color: fill,
        borderRadius: radius,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: SizedBox(
            height: isQuiet ? 36 : extent(isCompact) - 4,
            child: isCompact
                ? Center(child: Icon(icon, size: 22, color: foreground))
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                      children: [
                        Icon(icon, size: 20, color: foreground),
                        const SizedBox(width: 12),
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
