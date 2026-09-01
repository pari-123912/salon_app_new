part of '../salon_calendar.dart';

class _Slots extends StatelessWidget {
  final String title;
  final String subtitle;
  final String value;

  const _Slots({
    super.key,
    required this.title,
    required this.subtitle,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final selectedPlan = context.select<SalonCalendarProvider, String?>(
          (provider) => provider.selectedPlan,
    );

    final provider = context.read<SalonCalendarProvider>();

    final isSelected = selectedPlan == value;

    return CommonButton.cupertino(
      onTap: () {
        provider.changePlan(value);
      },
      child: Container(
        padding: EdgeInsets.all(Spacing.medium),
        decoration: BoxDecoration(
          borderRadius: ShapeBorderRadius.medium,
          color: context.colorScheme.primaryContainer,
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: context.textTheme.titleMedium?.copyWith(
                      color: context.colorScheme.onSurface,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Gap(Spacing.xSmall),
                  Text(
                    subtitle,
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),

            isSelected
                ? Assets.icons.salonFlow.salonCalendar.icRadioButtonSelected
                .svg()
                : Assets.icons.salonFlow.salonCalendar.icRadio.svg(),
          ],
        ),
      ),
    );
  }
}
