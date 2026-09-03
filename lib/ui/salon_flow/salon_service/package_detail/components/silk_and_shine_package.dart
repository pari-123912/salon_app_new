part of '../package_detail.dart';
class _SilkAndShinePackage extends StatelessWidget {
  const _SilkAndShinePackage({super.key});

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
                  "Silk & shine package",
                  style: context.textTheme.titleMedium?.copyWith(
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
                  color: context.statusColor.success.withColorOpacity(.10),
                ),
                child: Text(
                  "Active",
                  style: context.textTheme.labelSmall?.copyWith(
                    color: context.statusColor.success,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          Gap(Spacing.xSmall),
          Text(
            "A smooth, polished finish with everything \nneeded for healthy shine.",
            style: context.textTheme.labelSmall?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w400,
            ),
          ),
          Gap(Spacing.normal),
          Divider(color: context.colorScheme.outline),
          Gap(Spacing.normal),
          Row(
            children: [
              Expanded(
                child: _SilkAndShineCell(title: "2", subtitle: "Services"),
              ),
              Gap(Spacing.normal),
              Expanded(
                child: _SilkAndShineCell(title: "2h 30m", subtitle: "Duration"),
              ),
              Gap(Spacing.normal),
              Expanded(
                child: _SilkAndShineCell(title: "AED 20", subtitle: "You save"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
