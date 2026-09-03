part of '../salon_bookings.dart';

class _PaymentPendingCell extends StatelessWidget {
  const _PaymentPendingCell({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Assets.icons.salonFlow.salonBookings.icSecurity.svg(),
            Gap(Spacing.xSmall),
            Expanded(
              child: Text(
                "Hold expires in 18 minutes. This slot remains available until payment clears.",
                style: context.textTheme.labelSmall?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
        Gap(Spacing.medium),
        Row(
          children: [
            Expanded(
              child: Text(
                "Fri, 21 Jun · 2:15 PM",
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            Text(
              "AED 75.00",
              style: context.textTheme.headlineSmall?.copyWith(
                color: context.colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
