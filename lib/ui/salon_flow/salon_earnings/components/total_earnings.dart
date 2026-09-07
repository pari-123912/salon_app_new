part of '../salon_earnings.dart';

class _TotalEarnings extends StatelessWidget {
  const _TotalEarnings({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: EdgeInsets.symmetric(horizontal: Spacing.normal),
          padding: EdgeInsets.all(Spacing.medium),
          decoration: BoxDecoration(
            color: context.colorScheme.primaryContainer,
            borderRadius: ShapeBorderRadius.medium,
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Total earnings",
                          style: context.textTheme.labelSmall?.copyWith(
                            color: context.colorScheme.onSurfaceVariant,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Gap(Spacing.small),
                        Text(
                          "AED 6,440.00",
                          style: context.textTheme.titleLarge?.copyWith(
                            color: context.colorScheme.secondaryContainer,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Gap(Spacing.xSmall),
                        Text(
                          "Clears 25 Jun",
                          style: context.textTheme.labelSmall?.copyWith(
                            color: context.colorScheme.onSurfaceVariant,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(Spacing.small),
                    decoration: BoxDecoration(
                      color: context.colorScheme.surface,
                      borderRadius: ShapeBorderRadius.medium,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          "This month",
                          textAlign: TextAlign.right,
                          style: context.textTheme.labelSmall?.copyWith(
                            color: context.colorScheme.onSurfaceVariant,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Gap(Spacing.xSmall),
                        Text(
                          "+AED 1,720.00",
                          style: context.textTheme.titleSmall?.copyWith(
                            color: context.statusColor.success,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Gap(Spacing.medium),
              Divider(color: context.colorScheme.outline),
              Gap(Spacing.normal),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      "Platform fees deducted",
                      style: context.textTheme.labelSmall?.copyWith(
                        color: context.colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  Text(
                    "−AED 320.00",
                    style: context.textTheme.titleSmall?.copyWith(
                      color: context.colorScheme.errorContainer,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Gap(Spacing.normal),
        _WithDrawBalanceInfo(),
      ],
    );
  }
}
