part of '../package_detail.dart';
class _PackagePricing extends StatelessWidget {
  const _PackagePricing({super.key});

  @override
  Widget build(BuildContext context) {
    return SalonFlowContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Package pricing",
            style: context.textTheme.headlineSmall?.copyWith(
              color: context.colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
          Gap(Spacing.xSmall),
          Text(
            "A special price for booking together.",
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
              color: context.colorScheme.secondary,
              borderRadius: ShapeBorderRadius.medium,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    "Package price",
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Text(
                  "AED 140",
                  style: context.textTheme.titleLarge?.copyWith(
                    color: context.colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Gap(Spacing.xSmall),
          Container(
            padding: EdgeInsets.all(Spacing.medium),
            decoration: BoxDecoration(
              color: context.colorScheme.secondary,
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
                  "AED20 · 12% off",
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.primary,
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
