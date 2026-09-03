part of '../working_hours.dart';
class _SlotDuration extends StatelessWidget {
  const _SlotDuration({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<_WorkingHoursProvider>();

    return Container(
      padding: EdgeInsets.all(Spacing.normal),
      decoration: BoxDecoration(
        color: context.colorScheme.primaryContainer,
        borderRadius: ShapeBorderRadius.normal,
        boxShadow: [
          BoxShadow(
            offset: Offset(0, 1),
            blurRadius: Spacing.small,
            spreadRadius: 0,
            color: context.colorScheme.shadow.withColorOpacity(.11),
          ),
          BoxShadow(
            offset: Offset(0, 1),
            blurRadius: Spacing.medium,
            spreadRadius: -5,
            color: context.colorScheme.primaryContainer.withColorOpacity(
              .60,
            ),
          ),
        ],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("SLOT DURATION", style: context.textTheme.bodyMedium?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w700),),
          Gap(Spacing.normal),
          DynamicHeightGridView(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: NeverScrollableScrollPhysics(),
            itemCount: ServiceDuration.values.length,
            crossAxisCount: 3,
            builder: (BuildContext context, int index) {
              final duration = ServiceDuration.values[index];

              final text = switch (duration) {
                ServiceDuration.sixty => '60 min',
                ServiceDuration.ninety => '90 min',
                ServiceDuration.oneTwenty => '120 min',
                ServiceDuration.oneFifty => '150 min',
                ServiceDuration.oneEighty => '180 min',
                ServiceDuration.twoForty => '240 min',
              };

              return HouseOfBeautyChip(
                text: text,
                isSelected: context.select<_WorkingHoursProvider, bool>(
                      (value) => value.selectedDuration == duration,
                ),
                onTap: () {
                  provider.selectDuration(duration);
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
