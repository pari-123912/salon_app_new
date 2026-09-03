part of '../package_detail.dart';

class _BookingDetail extends StatelessWidget {
  const _BookingDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return SalonFlowContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Booking details",
            style: context.textTheme.headlineSmall?.copyWith(
              color: context.colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),

          Gap(Spacing.xSmall),
          Text(
            "Available to book as one appointment.",
            style: context.textTheme.labelSmall?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w400,
            ),
          ),
          Gap(Spacing.medium),
          Text(
            "Final Package price",
            style: context.textTheme.labelSmall?.copyWith(
              color: context.colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
          Gap(Spacing.small),
          Container(
            padding: EdgeInsets.all(Spacing.medium),
            decoration: BoxDecoration(
              color: context.colorScheme.inverseSurface,
              border: Border.all(
                color: context.colorScheme.onSurface.withColorOpacity(.03),
              ),
              borderRadius: ShapeBorderRadius.medium,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    "Appointment length",
                    style: context.textTheme.labelSmall?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                Text(
                  "AED20 · 12% off",
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.onSurface,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          Gap(Spacing.xSmall),
          Container(
            padding: EdgeInsets.all(Spacing.medium),
            decoration: BoxDecoration(
              color: context.colorScheme.inverseSurface,
              border: Border.all(
                color: context.colorScheme.onSurface.withColorOpacity(.03),
              ),
              borderRadius: ShapeBorderRadius.medium,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    "Client savings",
                    style: context.textTheme.labelSmall?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                Text(
                  "Available to book",
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.statusColor.success,
                    fontWeight: FontWeight.w500,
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
