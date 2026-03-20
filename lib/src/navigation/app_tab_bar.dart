import 'package:flutter/material.dart';

import '../theme/theme_scope.dart';

/// A single tab definition for [AppTabBar].
class AppTab {
  final String label;
  final IconData? icon;

  const AppTab({required this.label, this.icon});
}

/// Themed tab bar that reads all visual tokens from [AppThemeScope].
///
/// Requires a [TabController] — typically created via [DefaultTabController]
/// or a [TickerProviderStateMixin].
///
/// ```dart
/// DefaultTabController(
///   length: 3,
///   child: Column(
///     children: [
///       AppTabBar(tabs: [
///         AppTab(label: 'Overview'),
///         AppTab(label: 'Activity'),
///         AppTab(label: 'Settings'),
///       ]),
///       Expanded(child: TabBarView(children: [...])),
///     ],
///   ),
/// )
/// ```
class AppTabBar extends StatelessWidget {
  final List<AppTab> tabs;
  final TabController? controller;
  final bool isScrollable;
  final ValueChanged<int>? onTap;
  final String? semanticLabel;

  const AppTabBar({
    super.key,
    required this.tabs,
    this.controller,
    this.isScrollable = false,
    this.onTap,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final radius = theme.radius;

    return Semantics(
      label: semanticLabel,
      child: TabBar(
        controller: controller,
        isScrollable: isScrollable,
        onTap: onTap,
        labelColor: colors.primary,
        unselectedLabelColor: colors.textSecondary,
        labelStyle: theme.typography.labelLargeStyle.copyWith(
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: theme.typography.labelLargeStyle,
        indicatorColor: colors.primary,
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: UnderlineTabIndicator(
          borderSide: BorderSide(
            color: colors.primary,
            width: theme.sizing.focusBorderWidth,
          ),
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(radius.xs),
          ),
        ),
        dividerColor: colors.divider,
        splashBorderRadius: BorderRadius.circular(radius.sm),
        tabs: tabs.map((tab) {
          if (tab.icon != null) {
            return Tab(icon: Icon(tab.icon), text: tab.label);
          }
          return Tab(text: tab.label);
        }).toList(),
      ),
    );
  }
}
