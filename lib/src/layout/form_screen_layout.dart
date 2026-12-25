import 'package:material_ui/material_ui.dart';

import '../theme/responsive.dart';
import '../theme/theme_scope.dart';

/// Scrollable, centered form layout for auth and settings screens.
///
/// Combines [SafeArea], horizontal padding, a max content width, and optional
/// vertical centering — the pattern used across Mobintix sign-in flows.
///
/// ```dart
/// FormScreenLayout(
///   child: Column(
///     children: [
///       PageHeader(title: 'Sign in', subtitle: 'Enter your details'),
///       AppTextField(...),
///     ],
///   ),
/// )
/// ```
class FormScreenLayout extends StatelessWidget {
  const FormScreenLayout({
    super.key,
    required this.child,
    this.maxWidth = 400,
    this.padding,
    this.centerVertically = true,
  });

  final Widget child;
  final double maxWidth;
  final EdgeInsetsGeometry? padding;
  final bool centerVertically;

  @override
  Widget build(BuildContext context) {
    final spacing = context.appSpacing;

    final horizontalPadding = Responsive.value<double>(
      context,
      xs: spacing.lg,
      md: spacing.xl,
    );

    final resolvedPadding =
        padding ?? EdgeInsets.symmetric(horizontal: horizontalPadding);

    final constrainedChild = ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: child,
    );

    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: resolvedPadding,
            child: ConstrainedBox(
              constraints: centerVertically
                  ? BoxConstraints(minHeight: constraints.maxHeight)
                  : const BoxConstraints(),
              child: centerVertically
                  ? Center(child: constrainedChild)
                  : constrainedChild,
            ),
          );
        },
      ),
    );
  }
}
