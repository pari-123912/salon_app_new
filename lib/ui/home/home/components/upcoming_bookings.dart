part of '../home.dart';

class _UpcomingBookings extends StatelessWidget {
  const _UpcomingBookings({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Spacing.medium),
      decoration: BoxDecoration(
        color: context.colorScheme.primaryContainer,
        borderRadius: ShapeBorderRadius.medium,
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              NetworkImageBuilder(
                imageUrl:
                    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRD4Yi-_5SKn657DiMfnKaX2JQFq_XQOvcVjvs5OBebaQ&s=10",
                height: 92,
                width: 88,
                borderRadius: ShapeBorderRadius.medium,
                boxFit: BoxFit.cover,
              ),

              Gap(Spacing.medium),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            "Bella Home Salon",
                            style: context.textTheme.titleMedium?.copyWith(
                              color: context.colorScheme.onSurface,
                              fontWeight: FontWeight.w700,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Gap(Spacing.small),
                        Container(
                          padding: EdgeInsets.symmetric(
                            vertical: Spacing.xSmall,
                            horizontal: Spacing.medium,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.confirmContainer.withColorOpacity(
                              .10,
                            ),
                            borderRadius: ShapeBorderRadius.large,
                          ),
                          child: Text(
                            "Confirmed",
                            style: context.textTheme.labelSmall?.copyWith(
                              color: AppColors.confirmContainer,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Gap(Spacing.xSmall),
                    Text(
                      "Haircut, +2 More",
                      style: context.textTheme.labelSmall?.copyWith(
                        color: context.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Gap(Spacing.small),
                    Row(
                      children: [
                        Assets.icons.home.icCalendar.svg(),
                        Gap(Spacing.xSmall),
                        Text(
                          "12 Aug 2026",
                          style: context.textTheme.labelSmall?.copyWith(
                            color: context.colorScheme.onSurface,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Gap(Spacing.medium),
                        Assets.icons.home.icClock.svg(),
                        Gap(Spacing.xSmall),
                        Text(
                          "2:30 PM",
                          style: context.textTheme.labelSmall?.copyWith(
                            color: context.colorScheme.onSurface,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                    Gap(Spacing.xSmall),
                    Row(
                      children: [
                        Assets.icons.home.icLocation.svg(),
                        Gap(Spacing.xSmall),
                        Text(
                          "Abu Dhabi Corniche",
                          style: context.textTheme.labelSmall?.copyWith(
                            color: context.colorScheme.onSurface,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          Gap(Spacing.normal),
          Container(
            width: context.width,
            padding: EdgeInsets.symmetric(vertical: Spacing.small),
            decoration: BoxDecoration(
              color: context.colorScheme.secondary,
              borderRadius: ShapeBorderRadius.small,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Assets.icons.home.icSms.svg(),
                Gap(Spacing.xSmall),
                Text(
                  "Message",
                  style: context.textTheme.labelMedium?.copyWith(
                    color: context.colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
