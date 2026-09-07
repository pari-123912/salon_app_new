part of '../salon_earnings.dart';

class _WithDrawBalanceInfo extends StatelessWidget {
  const _WithDrawBalanceInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            width: context.width,
            margin: EdgeInsets.only(left: Spacing.normal),
            padding: EdgeInsets.all(Spacing.medium),
            decoration: BoxDecoration(
              color: context.colorScheme.primaryContainer,
              borderRadius: ShapeBorderRadius.medium,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Pending balance",
                  style: context.textTheme.labelSmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Gap(Spacing.small),
                Text(
                  "AED 380.00",
                  style: context.textTheme.titleLarge?.copyWith(
                    color: context.colorScheme.secondaryContainer,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Gap(6),
                Text(
                  "Available 25 Jun",
                  style: context.textTheme.labelSmall?.copyWith(
                    color: context.statusColor.success,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ),
        Gap(Spacing.medium),
        Expanded(
          child: Container(
            width: context.width,
            margin: EdgeInsets.only(right: Spacing.normal),
            padding: EdgeInsets.all(Spacing.medium),
            decoration: BoxDecoration(
              color: context.colorScheme.primaryContainer,
              borderRadius: ShapeBorderRadius.medium,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Withdrawn",
                  style: context.textTheme.labelSmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Gap(Spacing.small),
                Text(
                  "AED 380.00",
                  style: context.textTheme.titleLarge?.copyWith(
                    color: context.colorScheme.secondaryContainer,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Gap(6),
                Text(
                  "This month",
                  style: context.textTheme.labelSmall?.copyWith(
                    color: context.statusColor.success,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
