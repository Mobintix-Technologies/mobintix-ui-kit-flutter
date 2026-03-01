import 'package:flutter/material.dart';
import 'package:mobintix_ui_kit/mobintix_ui_kit.dart';

class MiscExample extends StatelessWidget {
  const MiscExample({super.key});

  @override
  Widget build(BuildContext context) {
    final spacing = context.appSpacing;

    return Scaffold(
      appBar: const AppAppBar(title: 'Misc'),
      body: SafeContent(
        child: ListView(
          padding: EdgeInsets.all(spacing.lg),
          children: [
            _section(context, 'Badge Variants'),
            const VSpace.md(),
            const Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                AppBadge(text: 'Primary', variant: BadgeVariant.primary),
                AppBadge(text: 'Secondary', variant: BadgeVariant.secondary),
                AppBadge(text: 'Success', variant: BadgeVariant.success),
                AppBadge(text: 'Warning', variant: BadgeVariant.warning),
                AppBadge(text: 'Error', variant: BadgeVariant.error),
                AppBadge(text: 'Info', variant: BadgeVariant.info),
                AppBadge(text: 'Neutral', variant: BadgeVariant.neutral),
              ],
            ),
            const VSpace.lg(),
            _section(context, 'Outlined Badges'),
            const VSpace.md(),
            const Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                AppBadge(
                    text: 'Primary',
                    variant: BadgeVariant.primary,
                    outlined: true),
                AppBadge(
                    text: 'Success',
                    variant: BadgeVariant.success,
                    outlined: true),
                AppBadge(
                    text: 'Error', variant: BadgeVariant.error, outlined: true),
              ],
            ),
            const VSpace.lg(),
            _section(context, 'Badge Sizes'),
            const VSpace.md(),
            const Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                AppBadge(text: 'Small', size: BadgeSize.small),
                AppBadge(text: 'Medium', size: BadgeSize.medium),
                AppBadge(text: 'Large', size: BadgeSize.large),
              ],
            ),
            const VSpace.lg(),
            _section(context, 'Badges with Icons'),
            const VSpace.md(),
            const Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                AppBadge(
                  text: 'Active',
                  variant: BadgeVariant.success,
                  icon: Icons.check_circle,
                ),
                AppBadge(
                  text: 'Pending',
                  variant: BadgeVariant.warning,
                  icon: Icons.schedule,
                ),
                AppBadge(
                  text: 'Failed',
                  variant: BadgeVariant.error,
                  icon: Icons.cancel,
                ),
              ],
            ),
            const VSpace.xl(),
            _section(context, 'Notification Badge'),
            const VSpace.md(),
            Wrap(
              spacing: spacing.xl,
              runSpacing: spacing.md,
              children: [
                NotificationBadge(
                  count: 3,
                  child: AppIconButton(
                    icon: Icons.notifications_outlined,
                    tooltip: 'Notifications',
                    onPressed: () {},
                  ),
                ),
                NotificationBadge(
                  count: 99,
                  child: AppIconButton(
                    icon: Icons.mail_outline,
                    tooltip: 'Messages',
                    onPressed: () {},
                  ),
                ),
                NotificationBadge(
                  count: 150,
                  child: AppIconButton(
                    icon: Icons.chat_bubble_outline,
                    tooltip: 'Chat',
                    onPressed: () {},
                  ),
                ),
                NotificationBadge(
                  showDot: true,
                  child: AppIconButton(
                    icon: Icons.person_outline,
                    tooltip: 'Profile',
                    onPressed: () {},
                  ),
                ),
              ],
            ),
            const VSpace.xl(),
            _section(context, 'Dividers'),
            const VSpace.md(),
            const AppText.bodySmall('Horizontal Divider'),
            const AppDivider(),
            const VSpace.sm(),
            const AppText.bodySmall('With Indent'),
            const AppDivider(indent: 16, endIndent: 16),
            const VSpace.sm(),
            const AppText.bodySmall('Divider with Text'),
            const DividerWithText(text: 'OR'),
            const VSpace.md(),
            SizedBox(
              height: 60,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const AppText.bodyMedium('Left'),
                  const AppVerticalDivider(),
                  const AppText.bodyMedium('Right'),
                ],
              ),
            ),
            const VSpace.xl(),
            _section(context, 'Shimmer Loading'),
            const VSpace.md(),
            const ShimmerText(lines: 3),
            const VSpace.lg(),
            const ShimmerListItem(),
            const VSpace.sm(),
            const ShimmerListItem(),
            const VSpace.sm(),
            const ShimmerListItem(showAvatar: false, showSubtitle: false),
            const VSpace.lg(),
            const ShimmerCard(),
            const VSpace.xxl(),
          ],
        ),
      ),
    );
  }

  Widget _section(BuildContext context, String title) {
    return AppText.titleMedium(
      title,
      color: context.appColors.textSecondary,
    );
  }
}
