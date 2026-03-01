import 'package:flutter/material.dart';
import 'package:mobintix_ui_kit/mobintix_ui_kit.dart';

class DialogsExample extends StatelessWidget {
  const DialogsExample({super.key});

  @override
  Widget build(BuildContext context) {
    final spacing = context.appSpacing;

    return Scaffold(
      appBar: const AppAppBar(title: 'Dialogs & Sheets'),
      body: SafeContent(
        child: ListView(
          padding: EdgeInsets.all(spacing.lg),
          children: [
            _section(context, 'App Dialog'),
            const VSpace.md(),
            AppButton.primary(
              text: 'Show Dialog',
              leadingIcon: Icons.open_in_new,
              onPressed: () => _showBasicDialog(context),
            ),
            const VSpace.xl(),
            _section(context, 'Confirm Dialog'),
            const VSpace.md(),
            AppButton.outline(
              text: 'Show Confirmation',
              leadingIcon: Icons.help_outline,
              onPressed: () => _showConfirmation(context),
            ),
            const VSpace.sm(),
            AppButton.danger(
              text: 'Dangerous Action',
              leadingIcon: Icons.delete_outline,
              onPressed: () => _showDangerConfirmation(context),
            ),
            const VSpace.xl(),
            _section(context, 'Bottom Sheet'),
            const VSpace.md(),
            AppButton.secondary(
              text: 'Show Bottom Sheet',
              leadingIcon: Icons.vertical_align_bottom,
              onPressed: () => _showSheet(context),
            ),
            const VSpace.sm(),
            AppButton.outline(
              text: 'Sheet with Options',
              leadingIcon: Icons.list,
              onPressed: () => _showOptionsSheet(context),
            ),
            const VSpace.xxl(),
          ],
        ),
      ),
    );
  }

  void _showBasicDialog(BuildContext context) {
    showAppDialog(
      context: context,
      title: 'Welcome!',
      message: 'Your account has been created successfully. '
          'You can now explore all the features.',
      primaryActionLabel: 'Get Started',
      onPrimaryAction: () {},
      secondaryActionLabel: 'Later',
    );
  }

  void _showConfirmation(BuildContext context) async {
    final confirmed = await showConfirmDialog(
      context: context,
      title: 'Save Changes?',
      message:
          'You have unsaved changes. Would you like to save them before leaving?',
      confirmLabel: 'Save',
      cancelLabel: 'Discard',
    );
    if (context.mounted && confirmed) {
      showAppToast(context, message: 'Changes saved!', type: ToastType.success);
    }
  }

  void _showDangerConfirmation(BuildContext context) async {
    final confirmed = await showConfirmDialog(
      context: context,
      title: 'Delete Account?',
      message: 'This action is permanent and cannot be undone. '
          'All your data will be lost.',
      confirmLabel: 'Delete',
      cancelLabel: 'Cancel',
      isDangerous: true,
    );
    if (context.mounted && confirmed) {
      showAppToast(context, message: 'Account deleted', type: ToastType.error);
    }
  }

  void _showSheet(BuildContext context) {
    showAppBottomSheet(
      context: context,
      title: 'Select Option',
      child: Padding(
        padding: EdgeInsets.all(context.appSpacing.lg),
        child: const AppText.bodyMedium(
          'Bottom sheets adapt to the screen size. On mobile they slide up '
          'from the bottom; on tablet/desktop they appear as centered dialogs.',
        ),
      ),
    );
  }

  void _showOptionsSheet(BuildContext context) {
    showAppBottomSheet(
      context: context,
      title: 'Actions',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          BottomSheetOption(
            icon: Icons.edit,
            label: 'Edit',
            subtitle: 'Modify this item',
            onTap: () {},
          ),
          BottomSheetOption(
            icon: Icons.copy,
            label: 'Duplicate',
            onTap: () {},
          ),
          BottomSheetOption(
            icon: Icons.share,
            label: 'Share',
            onTap: () {},
          ),
          BottomSheetOption(
            icon: Icons.delete,
            label: 'Delete',
            isDestructive: true,
            onTap: () {},
          ),
        ],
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
