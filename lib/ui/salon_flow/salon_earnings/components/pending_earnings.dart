part of '../salon_earnings.dart';
class _PendingEarnings extends StatelessWidget {
  const _PendingEarnings({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: Spacing.normal),
      padding: EdgeInsets.all(Spacing.medium),
      decoration: BoxDecoration(
        color: context.colorScheme.secondary,
        borderRadius: ShapeBorderRadius.normal,
        boxShadow: [
          BoxShadow(
            color: context.colorScheme.shadow.withColorOpacity(.04),
            offset: Offset(0, 1),
            blurRadius: 2,
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Assets.icons.home.icClock.svg(
                color: context.colorScheme.secondaryContainer,
              ),
              Gap(Spacing.xSmall),
              Text(
                "Pending earnings release after 7 days",
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.secondaryContainer,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(left: Spacing.large),
            child: Text(
              "Customer payments remain pending for the admin-configured hold period before becoming available to withdraw.",
              style: context.textTheme.labelSmall?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
