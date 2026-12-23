import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:keynest/ui/design_system/design_tokens.dart';
import 'package:keynest/ui/design_system/motion.dart';
import 'package:keynest/ui/design_system/shapes.dart';

/// Bottom navigation for phones and narrow desktop windows. One pill marks the
/// current tab and springs over to the next.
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

  static const _navItems = [
    _NavItemData(Icons.key_outlined, Icons.key_rounded, 'Secrets'),
    _NavItemData(Icons.badge_outlined, Icons.badge_rounded, 'Records'),
    _NavItemData(
      Icons.credit_card_outlined,
      Icons.credit_card_rounded,
      'Cards',
    ),
    _NavItemData(
      Icons.sticky_note_2_outlined,
      Icons.sticky_note_2_rounded,
      'Notes',
    ),
    _NavItemData(Icons.shield_outlined, Icons.shield_rounded, '2FA'),
  ];

  static const _pillHeight = 32.0;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final hue = KeyNestHue.forTab(currentIndex);
    return ColoredBox(
      color: KeyNestTokens.sidebar(isDark),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 72,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Stack(
                children: [
                  AnimatedAlign(
                    duration: KeyNestMotion.duration(
                      context,
                      KeyNestMotion.spatial,
                    ),
                    curve: KeyNestMotion.spatial.curve,
                    alignment: AlignmentDirectional(
                      -1 + currentIndex * 2 / (_navItems.length - 1),
                      -1,
                    ),
                    child: FractionallySizedBox(
                      widthFactor: 1 / _navItems.length,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Center(
                          heightFactor: 1,
                          child: AnimatedContainer(
                            duration: KeyNestMotion.effects.duration,
                            width: 60,
                            height: _pillHeight,
                            decoration: BoxDecoration(
                              color: hue.container(isDark),
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (var i = 0; i < _navItems.length; i++)
                        Expanded(
                          child: _NavItem(
                            data: _navItems[i],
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
    final secondary = KeyNestTokens.textSecondaryFor(isDark);
    return Semantics(
      selected: isSelected,
      button: true,
      child: InkResponse(
        onTap: onTap,
        radius: 40,
        child: Column(
          children: [
            const SizedBox(height: 10),
            SizedBox(
              height: KeyNestBottomNav._pillHeight,
              child: AnimatedScale(
                scale: isSelected ? 1 : 0.92,
                duration: KeyNestMotion.duration(
                  context,
                  KeyNestMotion.spatialFast,
                ),
                curve: KeyNestMotion.spatialFast.curve,
                child: Icon(
                  isSelected ? data.selectedIcon : data.icon,
                  size: 25,
                  color: isSelected ? hue.content(isDark) : secondary,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              data.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textScaler: MediaQuery.textScalerOf(
                context,
              ).clamp(maxScaleFactor: 1.2),
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontSize: 12.5,
                color: isSelected
                    ? KeyNestTokens.textPrimaryFor(isDark)
                    : secondary,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
