part of '../package_detail.dart';
class _Services extends StatelessWidget {
  const _Services({super.key});

  @override
  Widget build(BuildContext context) {
    return SalonFlowContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  "Included services",
                  style: context.textTheme.headlineSmall?.copyWith(
                    color: context.colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  vertical: Spacing.xSmall,
                  horizontal: Spacing.medium,
                ),
                decoration: BoxDecoration(
                  borderRadius: ShapeBorderRadius.large,
                  color: context.colorScheme.surface,
                ),
                child: Text(
                  "2 Selected",
                  style: context.textTheme.labelSmall?.copyWith(
                    color: context.colorScheme.secondaryContainer,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          Gap(Spacing.xSmall),
          Text(
            "Everything your client receives.",
            style: context.textTheme.labelSmall?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w400,
            ),
          ),
          Gap(Spacing.medium),
          ListView.separated(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return _Packages();
            },
            separatorBuilder: (context, index) {
              return Gap(Spacing.small);
            },
            itemCount: 2,
          ),
        ],
      ),
    );
  }
}
