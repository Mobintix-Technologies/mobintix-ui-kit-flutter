import 'package:material_ui/material_ui.dart';

import '../theme/theme_scope.dart';

/// A single item for [AppBottomNavBar].
class AppBottomNavItem {
  final IconData icon;
  final IconData? activeIcon;
  final String label;

  const AppBottomNavItem({
    required this.icon,
    this.activeIcon,
    required this.label,
  });
}

/// Themed bottom navigation bar.
///
/// ```dart
/// AppBottomNavBar(
///   currentIndex: _index,
///   onTap: (i) => setState(() => _index = i),
///   items: const [
///     AppBottomNavItem(icon: Icons.home_outlined, activeIcon: Icons.home, label: 'Home'),
///     AppBottomNavItem(icon: Icons.search, label: 'Search'),
///     AppBottomNavItem(icon: Icons.person_outline, activeIcon: Icons.person, label: 'Profile'),
///   ],
/// )
/// ```
class AppBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int>? onTap;
  final List<AppBottomNavItem> items;
  final bool showLabels;
  final String? semanticLabel;

  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.items,
    this.onTap,
    this.showLabels = true,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;

    return Semantics(
      label: semanticLabel,
      child: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: onTap,
        type: BottomNavigationBarType.fixed,
        backgroundColor: colors.surface,
        selectedItemColor: colors.primary,
        unselectedItemColor: colors.textSecondary,
        selectedLabelStyle: theme.typography.labelSmallStyle.copyWith(
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: theme.typography.labelSmallStyle,
        showSelectedLabels: showLabels,
        showUnselectedLabels: showLabels,
        elevation: 8,
        items: items.map((item) {
          return BottomNavigationBarItem(
            icon: Icon(item.icon),
            activeIcon: Icon(item.activeIcon ?? item.icon),
            label: item.label,
          );
        }).toList(),
      ),
    );
  }
}
