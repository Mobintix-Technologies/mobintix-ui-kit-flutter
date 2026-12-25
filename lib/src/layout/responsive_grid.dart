import 'package:material_ui/material_ui.dart';

import '../theme/responsive.dart';
import '../theme/theme_scope.dart';

/// Responsive grid that adapts column count based on screen breakpoints.
///
/// ```dart
/// ResponsiveGrid(
///   children: products.map((p) => ProductCard(p)).toList(),
///   xsColumns: 1,
///   smColumns: 2,
///   mdColumns: 3,
///   lgColumns: 4,
/// )
/// ```
class ResponsiveGrid extends StatelessWidget {
  final List<Widget> children;
  final int xsColumns;
  final int? smColumns;
  final int? mdColumns;
  final int? lgColumns;
  final int? xlColumns;
  final double? spacing;
  final double? runSpacing;
  final double? childAspectRatio;
  final String? semanticLabel;

  const ResponsiveGrid({
    super.key,
    required this.children,
    this.xsColumns = 1,
    this.smColumns,
    this.mdColumns,
    this.lgColumns,
    this.xlColumns,
    this.spacing,
    this.runSpacing,
    this.childAspectRatio,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final gap = spacing ?? theme.spacing.md;
    final run = runSpacing ?? gap;

    final columns = Responsive.value<int>(
      context,
      xs: xsColumns,
      sm: smColumns,
      md: mdColumns,
      lg: lgColumns,
      xl: xlColumns,
    );

    return Semantics(
      label: semanticLabel,
      child: GridView.count(
        crossAxisCount: columns,
        mainAxisSpacing: run,
        crossAxisSpacing: gap,
        childAspectRatio: childAspectRatio ?? 1.0,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        children: children,
      ),
    );
  }
}
