part of '../salon_detail.dart';
class _ReviewsCard extends StatelessWidget {
  const _ReviewsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Spacing.medium),
      decoration: BoxDecoration(
        color: context.colorScheme.primaryContainer,
        borderRadius: ShapeBorderRadius.medium,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  "Maha A.",
                  style: context.textTheme.bodyLarge?.copyWith(
                    color: context.colorScheme.onSurface,
                    fontWeight: FontWeight.w700,
                    fontFamily: FontFamily.serifPro,
                  ),
                ),
              ),
              Text(
                "3 days ago",
                style: context.textTheme.labelSmall?.copyWith(
                  color: context.colorScheme.surfaceContainerHigh,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          Gap(Spacing.small),
          Divider(color: context.colorScheme.outline),
          Gap(Spacing.small),
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Punctuality",
                    textAlign: TextAlign.center,
                    style: context.textTheme.labelSmall?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Gap(Spacing.small),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      4,
                          (index) => Assets.icons.home.icStar.svg(
                        width: 16,
                        height: 16,
                      ),
                    ),
                  ),
                ],
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "Quality of Service",
                      textAlign: TextAlign.center,
                      style: context.textTheme.labelSmall?.copyWith(
                        color: context.colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Gap(Spacing.small),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        5,
                            (index) => Assets.icons.home.icStar.svg(
                          width: 16,
                          height: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Friendly Service",
                    textAlign: TextAlign.center,
                    style: context.textTheme.labelSmall?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Gap(Spacing.small),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      4,
                          (index) => Assets.icons.home.icStar.svg(
                        width: 16,
                        height: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          Gap(Spacing.small),
          Text(
            "Professional, punctual, and the makeup lasted all evening.",
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colorScheme.onSecondaryFixed,
              fontWeight: FontWeight.w400,
            ),
          ),

        ],
      ),
    );
  }
}
