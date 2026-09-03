part of '../booking_detail.dart';

class _CancellationDeadline extends StatelessWidget {
  const _CancellationDeadline({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(Spacing.normal),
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
              Assets.icons.salonFlow.salonBookings.icAlert.svg(),
              Gap(Spacing.xSmall),
              Text(
                "Cancellation deadline",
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
              "Cancel by Wednesday, 19 June at 10:00 AM to refund this booking.",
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
