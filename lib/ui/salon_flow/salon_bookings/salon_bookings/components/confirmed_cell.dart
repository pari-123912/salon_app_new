part of '../salon_bookings.dart';
class _ConfirmedCell extends StatelessWidget {
  const _ConfirmedCell({super.key});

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
                        Text(
                          "Thu, 20 Jun · 10:00 AM",
                          style: context.textTheme.bodyMedium
                              ?.copyWith(
                            color: context
                                .colorScheme
                                .onSurfaceVariant,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Assets.icons.home.icLoactionSmooth.svg(),
                        Gap(Spacing.xSmall),
                        Text(
                          "Abu Dhabi Corniche",
                          style: context.textTheme.bodyMedium
                              ?.copyWith(
                            color: context
                                .colorScheme
                                .onSurfaceVariant,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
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
            Expanded(
              child: FilledButton(
                style: FilledButton.styleFrom(
                  fixedSize: Size(context.width, 32),
                  backgroundColor: Colors.transparent,
                  side: BorderSide(
                    color: context.colorScheme.primary,
                  ),
                ),
                onPressed: () {
                  context.navigator.pop();
                },
                child: Text(
                  "Cancel Booking",
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.primary,
                    fontWeight: FontWeight.w400,
                    fontFamily: FontFamily.figtree,
                  ),
                ),
              ),
            ),
            Gap(Spacing.small),
            Expanded(
              child: FilledButton(
                style: FilledButton.styleFrom(
                  fixedSize: Size(context.width, 32),
                ),
                onPressed: () {},
                child: Text(
                  "Mark Completed",
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.onPrimary,
                    fontWeight: FontWeight.w400,
                    fontFamily: FontFamily.figtree,
                  ),
                ),
              ),
            ),
          ],
        ),
        Gap(Spacing.medium),
        Row(
          children: [
            Assets.icons.salonFlow.salonBookings.icSecurity.svg(),
            Gap(Spacing.xSmall),
            Text(
              "Cancellation is available until 24 hours before the appointment.",
              style: context.textTheme.labelSmall?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ],
    );
  }
}