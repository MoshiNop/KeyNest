import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:keynest/ui/design_system/design_tokens.dart';

/// Bottom navigation for phones and narrow desktop windows.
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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: KeyNestTokens.listPane(isDark),
        border: Border(
          top: BorderSide(color: KeyNestTokens.hairline(isDark)),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 60,
          child: Row(
            children: [
              for (var i = 0; i < _navItems.length; i++)
                Expanded(
                  child: _NavItem(
                    data: _navItems[i],
                    isSelected: i == currentIndex,
                    isDark: isDark,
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
    required this.onTap,
  });

  final _NavItemData data;
  final bool isSelected;
  final bool isDark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isSelected
        ? KeyNestTokens.primaryColorFor(isDark)
        : KeyNestTokens.textSecondaryFor(isDark);
    return Semantics(
      selected: isSelected,
      button: true,
      child: InkResponse(
        onTap: onTap,
        containedInkWell: true,
        highlightShape: BoxShape.rectangle,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isSelected ? data.selectedIcon : data.icon,
              size: 23,
              color: color,
            ),
            const SizedBox(height: 3),
            Text(
              data.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textScaler: MediaQuery.textScalerOf(
                context,
              ).clamp(maxScaleFactor: 1.2),
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: color,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
