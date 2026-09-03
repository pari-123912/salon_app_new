part of '../booking_detail.dart';

class _Service extends StatelessWidget {
  const _Service({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(Spacing.normal),
      padding: EdgeInsets.all(Spacing.normal),
      decoration: BoxDecoration(
        color: context.colorScheme.primaryContainer,
        borderRadius: ShapeBorderRadius.normal,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Services",
            style: context.textTheme.labelSmall?.copyWith(
              color: context.colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
          Gap(Spacing.medium),
          ListView.separated(
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (context, index) {
              return _ServiceCell();
            },
            separatorBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.symmetric(vertical: Spacing.small),
                child: Divider(color: context.colorScheme.outlineVariant),
              );
            },
            itemCount: 2,
          ),
        ],
      ),
    );
  }
}

class _ServiceCell extends StatelessWidget {
  const _ServiceCell({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Assets.icons.discover.icHairService.svg(height: 40),
        Gap(Spacing.small),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Silk press",
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.onSurface,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Row(
                children: [
                  Assets.icons.home.icClock.svg(),
                  Gap(Spacing.xSmall),
                  Text(
                    "60 min",
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colorScheme.onSurface,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Text(
          "AED 40",
          style: context.textTheme.titleMedium?.copyWith(
            color: context.colorScheme.onSurface,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
