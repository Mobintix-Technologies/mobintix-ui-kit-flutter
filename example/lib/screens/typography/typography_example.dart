import 'package:flutter/material.dart';
import 'package:mobintix_ui_kit/mobintix_ui_kit.dart';

class TypographyExample extends StatelessWidget {
  const TypographyExample({super.key});

  @override
  Widget build(BuildContext context) {
    final spacing = context.appSpacing;
    final colors = context.appColors;

    return Scaffold(
      appBar: const AppAppBar(title: 'Typography'),
      body: SafeContent(
        child: ListView(
          padding: EdgeInsets.all(spacing.lg),
          children: [
            _section(context, 'Display'),
            const VSpace.md(),
            const AppText.displayLarge('Display Large'),
            const AppText('Display Medium', style: AppTextStyle.displayMedium),
            const AppText.displaySmall('Display Small'),
            const VSpace.xl(),
            _section(context, 'Headline'),
            const VSpace.md(),
            const AppText.headlineLarge('Headline Large'),
            const AppText.headlineMedium('Headline Medium'),
            const AppText.headlineSmall('Headline Small'),
            const VSpace.xl(),
            _section(context, 'Title'),
            const VSpace.md(),
            const AppText.titleLarge('Title Large'),
            const AppText.titleMedium('Title Medium'),
            const AppText.titleSmall('Title Small'),
            const VSpace.xl(),
            _section(context, 'Body'),
            const VSpace.md(),
            const AppText.bodyLarge('Body Large — Main content text'),
            const AppText.bodyMedium('Body Medium — Default body text'),
            const AppText.bodySmall('Body Small — Secondary content'),
            const VSpace.xl(),
            _section(context, 'Label'),
            const VSpace.md(),
            const AppText.labelLarge('Label Large'),
            const AppText('Label Medium', style: AppTextStyle.labelMedium),
            const AppText.labelSmall('Label Small'),
            const VSpace.xl(),
            _section(context, 'With Colors'),
            const VSpace.md(),
            AppText.bodyLarge('Primary color', color: colors.primary),
            AppText.bodyLarge('Secondary color', color: colors.secondary),
            AppText.bodyLarge('Success color', color: colors.success),
            AppText.bodyLarge('Error color', color: colors.error),
            AppText.bodyLarge('Warning color', color: colors.warning),
            AppText.bodyLarge('Info color', color: colors.info),
            const VSpace.xl(),
            _section(context, 'With Weight & Overflow'),
            const VSpace.md(),
            const AppText.bodyLarge(
              'Bold text example',
              fontWeight: FontWeight.w700,
            ),
            const AppText.bodyMedium(
              'This is a very long text that will be truncated after two '
              'lines to demonstrate the maxLines and overflow properties '
              'of the AppText widget in the UI Kit.',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const VSpace.xxl(),
          ],
        ),
      ),
    );
  }

  Widget _section(BuildContext context, String title) {
    return Padding(
      padding: EdgeInsets.only(bottom: context.appSpacing.xs),
      child: AppText.labelLarge(
        title.toUpperCase(),
        color: context.appColors.textSecondary,
      ),
    );
  }
}
