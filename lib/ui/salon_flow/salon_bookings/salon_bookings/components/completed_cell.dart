part of '../salon_bookings.dart';

class _CompletedCell extends StatelessWidget {
  const _CompletedCell({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(left: Spacing.small),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Assets.icons.home.icClock.svg(),
                        Gap(Spacing.xSmall),
                        Expanded(
                          child: Text(
                            "Thu, 20 Jun · 10:00 AM",
                            style: context.textTheme.bodyMedium?.copyWith(
                              color: context.colorScheme.onSurfaceVariant,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Gap(Spacing.xSmall),
                    Row(
                      children: [
                        Assets.icons.home.icLoactionSmooth.svg(),
                        Gap(Spacing.xSmall),
                        Expanded(
                          child: Text(
                            "Abu Dhabi Corniche",
                            style: context.textTheme.bodyMedium?.copyWith(
                              color: context.colorScheme.onSurfaceVariant,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Gap(Spacing.medium),
              Text(
                "AED75.00",
                style: context.textTheme.headlineSmall?.copyWith(
                  color: context.colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        Gap(Spacing.normal),
        Row(
          children: [
            Assets.icons.salonFlow.salonBookings.icSecurity.svg(),
            Gap(Spacing.xSmall),

            Expanded(
              child: Text(
                "Payment paid in full",
                style: context.textTheme.labelSmall?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            Gap(Spacing.medium),
            FilledButton(
              style: FilledButton.styleFrom(fixedSize: Size.fromHeight(32)),
              onPressed: () {
                context.navigator.pushNamed(BookingDetailScreen.routeName);
              },
              child: Text(
                "View Details",
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.onPrimary,
                  fontWeight: FontWeight.w400,
                  fontFamily: FontFamily.figtree,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
