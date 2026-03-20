import 'package:flutter/material.dart';
import 'package:mobintix_ui_kit/mobintix_ui_kit.dart';

class AdvancedExample extends StatefulWidget {
  const AdvancedExample({super.key});

  @override
  State<AdvancedExample> createState() => _AdvancedExampleState();
}

class _AdvancedExampleState extends State<AdvancedExample> {
  int _stepperIndex = 1;
  int _counter = 42;
  bool _bannerVisible = true;
  bool _warningVisible = true;

  @override
  Widget build(BuildContext context) {
    final spacing = context.appSpacing;
    final colors = context.appColors;

    return Scaffold(
      appBar: const AppAppBar(title: 'Advanced Components'),
      body: SafeContent(
        child: ListView(
          padding: EdgeInsets.all(spacing.lg),
          children: [
            // Stepper
            SectionHeader(title: 'Step Progress'),
            const VSpace.md(),
            AppStepper(
              currentStep: _stepperIndex,
              steps: const [
                AppStepItem(label: 'Details'),
                AppStepItem(label: 'Payment'),
                AppStepItem(label: 'Review'),
                AppStepItem(label: 'Done'),
              ],
            ),
            const VSpace.md(),
            Row(
              children: [
                AppButton.outline(
                  text: 'Back',
                  size: AppButtonSize.small,
                  onPressed: _stepperIndex > 0
                      ? () => setState(() => _stepperIndex--)
                      : null,
                ),
                SizedBox(width: spacing.sm),
                AppButton.primary(
                  text: 'Next',
                  size: AppButtonSize.small,
                  onPressed: _stepperIndex < 3
                      ? () => setState(() => _stepperIndex++)
                      : null,
                ),
              ],
            ),

            const VSpace.xl(),
            SectionHeader(title: 'Banners'),
            const VSpace.md(),
            if (_bannerVisible)
              AppBanner(
                message: 'Your trial expires in 3 days. Upgrade now to keep access.',
                variant: AppBannerVariant.info,
                onDismiss: () => setState(() => _bannerVisible = false),
                action: GestureDetector(
                  onTap: () {},
                  child: Text(
                    'Upgrade',
                    style: context.labelLargeStyle.copyWith(
                      color: colors.info,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            if (_bannerVisible) const VSpace.sm(),
            const AppBanner(
              message: 'Payment processed successfully!',
              variant: AppBannerVariant.success,
            ),
            const VSpace.sm(),
            if (_warningVisible)
              AppBanner(
                message: 'Your password will expire soon.',
                variant: AppBannerVariant.warning,
                onDismiss: () => setState(() => _warningVisible = false),
              ),
            if (_warningVisible) const VSpace.sm(),
            const AppBanner(
              message: 'Unable to connect to server.',
              variant: AppBannerVariant.error,
            ),

            const VSpace.xl(),
            SectionHeader(title: 'Animated Counter'),
            const VSpace.md(),
            Row(
              children: [
                AnimatedCounter(value: _counter, prefix: '\$'),
                const Spacer(),
                AppButton.outline(
                  text: '-10',
                  size: AppButtonSize.small,
                  onPressed: () => setState(() => _counter -= 10),
                ),
                SizedBox(width: spacing.sm),
                AppButton.primary(
                  text: '+10',
                  size: AppButtonSize.small,
                  onPressed: () => setState(() => _counter += 10),
                ),
              ],
            ),

            const VSpace.xl(),
            SectionHeader(title: 'Status Indicators'),
            const VSpace.md(),
            Wrap(
              spacing: spacing.lg,
              runSpacing: spacing.sm,
              children: const [
                AppStatusIndicator(status: AppStatus.online, showLabel: true),
                AppStatusIndicator(status: AppStatus.away, showLabel: true),
                AppStatusIndicator(status: AppStatus.busy, showLabel: true),
                AppStatusIndicator(status: AppStatus.offline, showLabel: true),
                AppStatusIndicator.custom(
                  customColor: Colors.purple,
                  customLabel: 'In meeting',
                ),
              ],
            ),

            const VSpace.xl(),
            SectionHeader(title: 'Countdown Timer'),
            const VSpace.md(),
            Row(
              children: [
                const AppCountdownTimer(
                  duration: Duration(minutes: 2, seconds: 30),
                ),
                SizedBox(width: spacing.lg),
                AppText.bodySmall('OTP expires in', color: colors.textSecondary),
              ],
            ),

            const VSpace.xl(),
            SectionHeader(title: 'Clipboard Copy'),
            const VSpace.md(),
            const AppClipboardCopy(
              text: 'REF-2026-ABCDEF',
              label: 'Referral Code',
            ),
            const VSpace.md(),
            const AppClipboardCopy(
              text: 'sk_live_4eC39HqLyjWDarjtT1zdp7dc',
              label: 'API Key',
            ),

            const VSpace.xl(),
            SectionHeader(title: 'Tooltip'),
            const VSpace.md(),
            Wrap(
              spacing: spacing.md,
              children: [
                AppTooltip(
                  message: 'Add to favorites',
                  child: AppIconButton(
                    icon: Icons.favorite_border,
                    tooltip: 'Favorite',
                    onPressed: () {},
                  ),
                ),
                AppTooltip(
                  message: 'Share this item with others',
                  child: AppIconButton(
                    icon: Icons.share,
                    tooltip: 'Share',
                    onPressed: () {},
                  ),
                ),
              ],
            ),

            const VSpace.xl(),
            SectionHeader(title: 'Popup Menu'),
            const VSpace.md(),
            Row(
              children: [
                AppPopupMenu<String>(
                  items: const [
                    AppPopupMenuItem(value: 'edit', label: 'Edit', icon: Icons.edit),
                    AppPopupMenuItem(value: 'duplicate', label: 'Duplicate', icon: Icons.copy),
                    AppPopupMenuItem(value: 'archive', label: 'Archive', icon: Icons.archive),
                    AppPopupMenuItem(value: 'delete', label: 'Delete', icon: Icons.delete, destructive: true),
                  ],
                  onSelected: (v) {
                    AppSnackBar.show(context, message: 'Selected: $v');
                  },
                  tooltip: 'Actions',
                ),
                SizedBox(width: spacing.md),
                AppText.bodySmall('Tap the menu icon', color: colors.textSecondary),
              ],
            ),

            const VSpace.xl(),
            SectionHeader(title: 'Gradient Container'),
            const VSpace.md(),
            GradientContainer(
              padding: EdgeInsets.all(spacing.xl),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome Back!',
                    style: context.titleLargeStyle.copyWith(color: Colors.white),
                  ),
                  SizedBox(height: spacing.xs),
                  Text(
                    'Your dashboard is ready.',
                    style: context.bodyMediumStyle.copyWith(
                      color: Colors.white.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ),
            ),
            const VSpace.md(),
            GradientContainer(
              colors: [colors.secondary, colors.secondaryDark],
              padding: EdgeInsets.all(spacing.lg),
              child: Row(
                children: [
                  Icon(Icons.local_offer, color: Colors.white, size: 24),
                  SizedBox(width: spacing.md),
                  Expanded(
                    child: Text(
                      '50% off — Limited time offer!',
                      style: context.bodyLargeStyle.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const VSpace.xl(),
            SectionHeader(title: 'Expansion Tile'),
            const VSpace.md(),
            Container(
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(context.appRadius.lg),
                border: Border.all(color: colors.border),
              ),
              child: Column(
                children: [
                  AppExpansionTile(
                    title: 'What is this UI Kit?',
                    children: [
                      Text(
                        'A complete, themed, reusable Flutter design system '
                        'that you can drop into any project. All components '
                        'read styling from design tokens.',
                        style: context.bodyMediumStyle.copyWith(
                          color: colors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  Divider(height: 1, color: colors.divider),
                  AppExpansionTile(
                    title: 'How do I customize the theme?',
                    children: [
                      Text(
                        'Wrap your app with AppThemeScope and pass an '
                        'AppTheme instance. Use AppTheme.fromJson() to load '
                        'from a remote config or local JSON.',
                        style: context.bodyMediumStyle.copyWith(
                          color: colors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  Divider(height: 1, color: colors.divider),
                  AppExpansionTile(
                    title: 'Is it production-ready?',
                    initiallyExpanded: true,
                    children: [
                      Text(
                        'Yes — all components have widget tests, support '
                        'light/dark themes, and follow accessibility best practices.',
                        style: context.bodyMediumStyle.copyWith(
                          color: colors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const VSpace.xl(),
            SectionHeader(title: 'Skeleton Loading'),
            const VSpace.md(),
            Container(
              padding: EdgeInsets.all(spacing.lg),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(context.appRadius.lg),
                border: Border.all(color: colors.border),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AppSkeleton.circle(size: 48),
                  SizedBox(width: spacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const AppSkeleton(width: 160, height: 16),
                        SizedBox(height: spacing.sm),
                        const AppSkeleton(width: 100, height: 12),
                        SizedBox(height: spacing.md),
                        const AppSkeletonParagraph(lines: 3),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const VSpace.xxl(),
          ],
        ),
      ),
    );
  }
}
