import 'package:flutter/material.dart';
import 'package:mobintix_ui_kit/mobintix_ui_kit.dart';

class CardsExample extends StatelessWidget {
  const CardsExample({super.key});

  @override
  Widget build(BuildContext context) {
    final spacing = context.appSpacing;
    final colors = context.appColors;

    return Scaffold(
      appBar: const AppAppBar(title: 'Cards'),
      body: SafeContent(
        child: ListView(
          padding: EdgeInsets.all(spacing.lg),
          children: [
            _section(context, 'Basic Card'),
            const VSpace.md(),
            AppCard(
              semanticLabel: 'Welcome card',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AppText.titleMedium('Welcome Back'),
                  const VSpace.xs(),
                  AppText.bodyMedium(
                    'Your account is all set up and ready to go.',
                    color: colors.textSecondary,
                  ),
                ],
              ),
            ),
            const VSpace.lg(),
            _section(context, 'Tappable Card'),
            const VSpace.md(),
            AppCard(
              semanticLabel: 'Profile settings',
              onTap: () {},
              child: Row(
                children: [
                  const AppAvatar(name: 'John Doe', size: AvatarSize.medium),
                  const HSpace.md(),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const AppText.titleSmall('John Doe'),
                        AppText.bodySmall(
                          'john@example.com',
                          color: colors.textSecondary,
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.chevron_right, color: colors.textSecondary),
                ],
              ),
            ),
            const VSpace.lg(),
            _section(context, 'Card with Shadow'),
            const VSpace.md(),
            AppCard(
              showShadow: true,
              showBorder: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AppText.titleMedium('Elevated Card'),
                  const VSpace.xs(),
                  AppText.bodyMedium(
                    'This card uses shadow instead of border.',
                    color: colors.textSecondary,
                  ),
                ],
              ),
            ),
            const VSpace.xl(),
            _section(context, 'Info Cards'),
            const VSpace.md(),
            InfoCard(
              icon: Icons.account_balance_wallet,
              title: 'Balance',
              value: '\$12,345.67',
              iconColor: colors.primary,
            ),
            const VSpace.sm(),
            InfoCard(
              icon: Icons.trending_up,
              title: 'Revenue',
              value: '\$8,920.00',
              subtitle: '+12.5% this month',
              iconColor: colors.success,
              onTap: () {},
            ),
            const VSpace.sm(),
            InfoCard(
              icon: Icons.people_outline,
              title: 'Total Users',
              value: '1,234',
              iconColor: colors.info,
            ),
            const VSpace.xl(),
            _section(context, 'Transaction Cards'),
            const VSpace.md(),
            TransactionCard(
              title: 'Salary Deposit',
              description: 'Monthly payroll',
              amount: '\$5,000.00',
              type: TransactionType.credit,
              status: TransactionStatus.completed,
              timestamp: DateTime.now().subtract(const Duration(hours: 2)),
              timestampFormatter: (dt) =>
                  '${dt.hour}:${dt.minute.toString().padLeft(2, '0')} today',
            ),
            const VSpace.sm(),
            TransactionCard(
              title: 'Netflix',
              description: 'Subscription payment',
              amount: '\$15.99',
              type: TransactionType.debit,
              status: TransactionStatus.completed,
            ),
            const VSpace.sm(),
            TransactionCard(
              title: 'Transfer to Alice',
              description: 'Savings split',
              amount: '\$200.00',
              type: TransactionType.transfer,
              status: TransactionStatus.pending,
            ),
            const VSpace.sm(),
            TransactionCard(
              title: 'Amazon Refund',
              description: 'Order #12345',
              amount: '\$49.99',
              type: TransactionType.refund,
              status: TransactionStatus.completed,
              onTap: () {},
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
