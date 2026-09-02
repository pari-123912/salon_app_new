part of '../package_detail.dart';
class _Packages extends StatelessWidget {
  const _Packages({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Spacing.medium),
      decoration: BoxDecoration(
        color: context.colorScheme.secondary,

        borderRadius: ShapeBorderRadius.medium,
        border: Border.all(
          color: context.colorScheme.secondaryContainer.withColorOpacity(.10),
        ),
      ),
      child: Row(
        children: [
          Assets.icons.discover.icHairService.svg(height: 28),
          Gap(Spacing.small),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Women's Haircut",
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Row(
                  children: [
                    Assets.icons.home.icClock.svg(height: 14),
                    Gap(Spacing.xSmall),
                    Text(
                      "60 min",
                      style: context.textTheme.labelSmall?.copyWith(
                        color: context.colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Text(
            "AED 30",
            style: context.textTheme.bodyLarge?.copyWith(
              color: context.colorScheme.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
