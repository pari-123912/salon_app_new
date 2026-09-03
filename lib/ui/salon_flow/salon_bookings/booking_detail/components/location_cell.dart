part of '../booking_detail.dart';

class _LocationCell extends StatelessWidget {
  const _LocationCell({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: Spacing.normal),
      padding: EdgeInsets.all(Spacing.normal),
      decoration: BoxDecoration(
        color: context.colorScheme.primaryContainer,
        borderRadius: ShapeBorderRadius.normal,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Location",
            style: context.textTheme.titleMedium?.copyWith(
              color: context.colorScheme.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
          Gap(Spacing.small),
          Assets.images.salonBooking.imgMap.image(height: 96),
          Gap(Spacing.medium),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Home — Abu Dhabi Corniche",
                      style: context.textTheme.bodyMedium?.copyWith(
                        color: context.colorScheme.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      "Exact address shared 2h before · 12 km away",
                      style: context.textTheme.labelSmall?.copyWith(
                        color: context.colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              FilledButton(
                style: FilledButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: Spacing.medium),
                  backgroundColor: Colors.transparent,
                  fixedSize: Size.fromHeight(36),
                  side: BorderSide(
                    color: context.colorScheme.secondaryContainer
                        .withColorOpacity(.5),
                  ),
                ),
                onPressed: () {},
                child: Text(
                  "Directions",
                  style: context.textTheme.labelSmall?.copyWith(
                    color: context.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
