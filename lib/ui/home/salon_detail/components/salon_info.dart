part of '../salon_detail.dart';

class _SalonInfo extends StatelessWidget {
  const _SalonInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: Spacing.large,
        horizontal: Spacing.normal,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  "LAKME SALON",
                  style: context.textTheme.headlineMedium?.copyWith(
                    color: context.colorScheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Assets.icons.home.icStar.svg(),
              Gap(Spacing.xSmall),
              Text(
                "4.9",
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.onSurface,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),

          Gap(Spacing.medium),

          Container(
            padding: EdgeInsets.symmetric(
              horizontal: Spacing.medium,
              vertical: Spacing.small,
            ),
            decoration: BoxDecoration(
              color: context.colorScheme.primaryContainer,
              borderRadius: ShapeBorderRadius.normal,
              border: Border.all(color: context.colorScheme.outline),
            ),
            child: Row(
              children: [
                Assets.icons.home.icLoactionSmooth.svg(),
                Gap(Spacing.xSmall),
                Expanded(
                  child: Text(
                    "Get Directions | 12.79 kms",
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colorScheme.onSurface,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ),
                Assets.icons.home.icRightChevron.svg(height: Spacing.medium),
              ],
            ),
          ),

          Gap(Spacing.small),

          Container(
            padding: EdgeInsets.symmetric(
              horizontal: Spacing.medium,
              vertical: Spacing.small,
            ),
            decoration: BoxDecoration(
              color: context.colorScheme.primaryContainer,
              borderRadius: ShapeBorderRadius.normal,
              border: Border.all(color: context.colorScheme.outline),
            ),
            child: Row(
              children: [
                Assets.icons.home.icClock.svg(),
                Gap(Spacing.xSmall),
                Expanded(
                  child: Text(
                    "Open now | 10:00 AM - 09:00 PM",
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colorScheme.onSurface,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ),
                Assets.icons.home.icRightChevron.svg(height: Spacing.medium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
