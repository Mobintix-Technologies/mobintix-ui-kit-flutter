import 'package:flutter/material.dart';

import '../theme/theme_scope.dart';
import 'app_card.dart';

/// Transaction type for determining display style.
enum TransactionType {
  credit,
  debit,
  transfer,
  refund,
}

/// Transaction status for display.
enum TransactionStatus {
  pending,
  completed,
  failed,
  cancelled,
}

/// Card for displaying transaction information.
class TransactionCard extends StatelessWidget {
  final String title;
  final String description;
  final String amount;
  final TransactionType type;
  final TransactionStatus status;
  final DateTime? timestamp;
  final VoidCallback? onTap;
  final IconData? icon;

  /// Optional formatter for the timestamp. When null, the raw [DateTime]
  /// is not displayed. Host apps should supply a localised formatter.
  final String Function(DateTime)? timestampFormatter;

  const TransactionCard({
    super.key,
    required this.title,
    required this.description,
    required this.amount,
    required this.type,
    this.status = TransactionStatus.completed,
    this.timestamp,
    this.onTap,
    this.icon,
    this.timestampFormatter,
  });

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final spacing = theme.spacing;
    final sizing = theme.sizing;

    Color amountColor;
    String amountPrefix;
    IconData displayIcon;

    switch (type) {
      case TransactionType.credit:
        amountColor = colors.success;
        amountPrefix = '+';
        displayIcon = icon ?? Icons.arrow_downward;
        break;
      case TransactionType.debit:
        amountColor = colors.error;
        amountPrefix = '-';
        displayIcon = icon ?? Icons.arrow_upward;
        break;
      case TransactionType.transfer:
        amountColor = colors.info;
        amountPrefix = '';
        displayIcon = icon ?? Icons.swap_horiz;
        break;
      case TransactionType.refund:
        amountColor = colors.warning;
        amountPrefix = '+';
        displayIcon = icon ?? Icons.replay;
        break;
    }

    Color statusColor;
    switch (status) {
      case TransactionStatus.pending:
        statusColor = colors.warning;
        break;
      case TransactionStatus.completed:
        statusColor = colors.success;
        break;
      case TransactionStatus.failed:
        statusColor = colors.error;
        break;
      case TransactionStatus.cancelled:
        statusColor = colors.textDisabled;
        break;
    }

    final formattedTimestamp = timestamp != null && timestampFormatter != null
        ? timestampFormatter!(timestamp!)
        : null;

    return AppCard(
      onTap: onTap,
      semanticLabel: '$title, $amountPrefix$amount, ${status.name}',
      padding: EdgeInsets.all(spacing.md),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(spacing.sm),
            decoration: BoxDecoration(
              color: amountColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(theme.radius.md),
            ),
            child: Icon(
              displayIcon,
              color: amountColor,
              size: sizing.iconSm,
            ),
          ),
          SizedBox(width: spacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(
                          fontSize: theme.typography.bodyMedium,
                          fontWeight: FontWeight.w600,
                          color: colors.textPrimary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (status != TransactionStatus.completed)
                      Container(
                        width: 8,
                        height: 8,
                        margin: EdgeInsets.only(left: spacing.xs),
                        decoration: BoxDecoration(
                          color: statusColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
                SizedBox(height: spacing.xxs),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: theme.typography.bodySmall,
                    color: colors.textSecondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (formattedTimestamp != null)
                  Padding(
                    padding: EdgeInsets.only(top: spacing.xxs),
                    child: Text(
                      formattedTimestamp,
                      style: TextStyle(
                        fontSize: theme.typography.labelSmall,
                        color: colors.textDisabled,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Text(
            '$amountPrefix$amount',
            style: TextStyle(
              fontSize: theme.typography.bodyMedium,
              fontWeight: FontWeight.w600,
              color: amountColor,
            ),
          ),
        ],
      ),
    );
  }
}
