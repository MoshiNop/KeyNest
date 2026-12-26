import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:keynest/l10n-generated/app_localizations.dart';
import 'package:keynest/ui/design_system/design_system.dart';
import 'package:keynest/utils/loc.dart';

/// Bottom navigation for phones and narrow desktop windows. A soft block in the
/// color of the tab holds icon and name and glides over to the next.
class KeyNestBottomNav extends StatelessWidget {
  const KeyNestBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.counts = const {},
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final Map<int, int> counts;

  static List<_NavItemData> _navItems(AppLocalizations loc) => [
    _NavItemData(
      KeyNestSymbols.key,
      KeyNestSymbols.keyFilled,
      loc.homeTabSecrets,
    ),
    _NavItemData(
      KeyNestSymbols.badge,
      KeyNestSymbols.badgeFilled,
      loc.homeTabRecords,
    ),
    _NavItemData(
      KeyNestSymbols.creditCard,
      KeyNestSymbols.creditCardFilled,
      loc.homeTabCards,
    ),
    _NavItemData(
      KeyNestSymbols.stickyNote2,
      KeyNestSymbols.stickyNote2Filled,
      loc.homeTabNotes,
    ),
    _NavItemData(
      KeyNestSymbols.shield,
      KeyNestSymbols.shieldFilled,
      loc.homeTab2fa,
    ),
  ];

  /// Fill behind the selected tab, softened towards the [surface] it lies on.
  static Color blockColor(int index, bool isDark, Color surface) => Color.lerp(
    surface,
    KeyNestHue.forTab(index).container(isDark),
    isDark ? 0.72 : 0.7,
  )!;

  static const _blockSize = Size(66, 54);
  static const _blockRadius = BorderRadius.all(Radius.circular(18));

  @override
  Widget build(BuildContext context) {
    final navItems = _navItems(context.loc);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final surface = KeyNestTokens.segment(isDark);
    const top = BorderRadius.vertical(
      top: Radius.circular(KeyNestTokens.radiusPane),
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: top,
        boxShadow: [
          BoxShadow(
            color: const Color(
              0xFF1B1B40,
            ).withValues(alpha: isDark ? 0.4 : 0.07),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Material(
        color: surface,
        borderRadius: top,
        clipBehavior: Clip.antiAlias,
        child: SafeArea(
          top: false,
          child: Center(
            heightFactor: 1,
            child: Container(
              height: 72,
              constraints: const BoxConstraints(maxWidth: 520),
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Stack(
                children: [
                  AnimatedAlign(
                    duration: KeyNestMotion.duration(
                      context,
                      KeyNestMotion.spatial,
                    ),
                    curve: KeyNestMotion.spatial.curve,
                    alignment: AlignmentDirectional(
                      -1 + currentIndex * 2 / (navItems.length - 1),
                      0,
                    ),
                    child: FractionallySizedBox(
                      widthFactor: 1 / navItems.length,
                      child: Center(
                        child: AnimatedContainer(
                          duration: KeyNestMotion.duration(
                            context,
                            KeyNestMotion.spatial,
                          ),
                          width: _blockSize.width,
                          height: _blockSize.height,
                          decoration: BoxDecoration(
                            color: blockColor(
                              currentIndex,
                              isDark,
                              surface,
                            ),
                            borderRadius: _blockRadius,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      for (var i = 0; i < navItems.length; i++)
                        Expanded(
                          child: _NavItem(
                            data: navItems[i],
                            isSelected: i == currentIndex,
                            isDark: isDark,
                            hue: KeyNestHue.forTab(i),
                            onTap: () {
                              if (i != currentIndex) {
                                HapticFeedback.selectionClick();
                              }
                              onTap(i);
                            },
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItemData {
  const _NavItemData(this.icon, this.selectedIcon, this.label);

  final IconData icon;
  final IconData selectedIcon;
  final String label;
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.data,
    required this.isSelected,
    required this.isDark,
    required this.hue,
    required this.onTap,
  });

  final _NavItemData data;
  final bool isSelected;
  final bool isDark;
  final KeyNestHue hue;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isSelected
        ? hue.content(isDark)
        : KeyNestTokens.textSecondaryFor(isDark);
    final fade = KeyNestMotion.duration(context, KeyNestMotion.effects);
    return Semantics(
      selected: isSelected,
      button: true,
      // The whole column can be tapped, the feedback stays within the block.
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        excludeFromSemantics: true,
        child: Center(
          child: SizedBox.fromSize(
            size: KeyNestBottomNav._blockSize,
            child: InkWell(
              onTap: onTap,
              borderRadius: KeyNestBottomNav._blockRadius,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AnimatedSwitcher(
                    duration: fade,
                    child: Icon(
                      isSelected ? data.selectedIcon : data.icon,
                      key: ValueKey(isSelected),
                      size: 22,
                      color: color,
                    ),
                  ),
                  const SizedBox(height: 4),
                  AnimatedDefaultTextStyle(
                    duration: fade,
                    style: Theme.of(context).textTheme.labelSmall!.copyWith(
                      fontSize: 12,
                      height: 1.2,
                      letterSpacing: 0.1,
                      color: color,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.w500,
                    ),
                    child: Text(
                      data.label,
                      maxLines: 1,
                      softWrap: false,
                      overflow: TextOverflow.fade,
                      textScaler: MediaQuery.textScalerOf(
                        context,
                      ).clamp(maxScaleFactor: 1.2),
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
}
