import 'package:flutter/material.dart';
import 'package:mobintix_ui_kit/mobintix_ui_kit.dart';

class FeedbackExample extends StatelessWidget {
  const FeedbackExample({super.key});

  @override
  Widget build(BuildContext context) {
    final spacing = context.appSpacing;

    return Scaffold(
      appBar: const AppAppBar(title: 'Feedback'),
      body: SafeContent(
        child: ListView(
          padding: EdgeInsets.all(spacing.lg),
          children: [
            _section(context, 'Loading Indicator'),
            const VSpace.md(),
            const Row(
              children: [
                LoadingIndicator(),
                HSpace.lg(),
                LoadingIndicator(size: 32),
                HSpace.lg(),
                LoadingIndicator(size: 48),
              ],
            ),
            const VSpace.xl(),
            _section(context, 'Loading Overlay'),
            const VSpace.md(),
            SizedBox(
              height: 200,
              child: Stack(
                children: [
                  AppCard(
                    child: Center(
                      child: AppText.bodyMedium(
                        'Content behind the overlay',
                        color: context.appColors.textSecondary,
                      ),
                    ),
                  ),
                  const LoadingOverlay(message: 'Processing...'),
                ],
              ),
            ),
            const VSpace.xl(),
            _section(context, 'Empty State'),
            const VSpace.md(),
            const EmptyState(
              icon: Icons.inbox_outlined,
              title: 'No Messages',
              description:
                  'You don\'t have any messages yet. Start a conversation!',
              actionLabel: 'Compose',
            ),
            const VSpace.xl(),
            _section(context, 'Error State'),
            const VSpace.md(),
            ErrorState(
              title: 'Connection Lost',
              description:
                  'Please check your internet connection and try again.',
              actionLabel: 'Retry',
              onAction: () {},
            ),
            const VSpace.xl(),
            _section(context, 'Toast Messages'),
            const VSpace.md(),
            Wrap(
              spacing: spacing.sm,
              runSpacing: spacing.sm,
              children: [
                AppButton.primary(
                  text: 'Info',
                  size: AppButtonSize.small,
                  onPressed: () => showAppToast(
                    context,
                    message: 'This is an info message',
                    type: ToastType.info,
                  ),
                ),
                AppButton(
                  text: 'Success',
                  size: AppButtonSize.small,
                  variant: AppButtonVariant.secondary,
                  onPressed: () => showAppToast(
                    context,
                    message: 'Operation completed successfully!',
                    type: ToastType.success,
                  ),
                ),
                AppButton.outline(
                  text: 'Warning',
                  size: AppButtonSize.small,
                  onPressed: () => showAppToast(
                    context,
                    message: 'Low disk space warning',
                    type: ToastType.warning,
                  ),
                ),
                AppButton.danger(
                  text: 'Error',
                  size: AppButtonSize.small,
                  onPressed: () => showAppToast(
                    context,
                    message: 'Something went wrong!',
                    type: ToastType.error,
                  ),
                ),
              ],
            ),
            const VSpace.md(),
            AppButton.outline(
              text: 'Toast with Action',
              onPressed: () => showAppToast(
                context,
                message: 'Item deleted',
                type: ToastType.info,
                actionLabel: 'Undo',
                onAction: () {},
              ),
            ),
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
