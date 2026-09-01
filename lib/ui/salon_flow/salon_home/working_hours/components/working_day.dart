part of '../working_hours.dart';
class _WorkingDay extends StatelessWidget {
  const _WorkingDay({super.key});

  @override
  Widget build(BuildContext context) {
    return  Container(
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
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  "Working Hours",
                  style: context.textTheme.titleSmall?.copyWith(
                    color: context.colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: Spacing.normal,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: context.colorScheme.primary,
                  borderRadius: ShapeBorderRadius.small,
                ),
                child: Text(
                  "Apply",
                  style: context.textTheme.labelSmall?.copyWith(
                    color: context.colorScheme.onPrimary,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
          Gap(Spacing.normal),
          _WorkingDaysCell(
            title: "Monday",
            workingHours: "09:00 AM | 06:00 PM",
          ),
          _WorkingDaysCell(
            title: "Tuesday",
            workingHours: "09:00 AM | 06:00 PM",
          ),
          _WorkingDaysCell(
            title: "Wednesday",
            workingHours: "09:00 AM | 06:00 PM",
          ),
          _WorkingDaysCell(
            title: "Thursday",
            workingHours: "09:00 AM | 06:00 PM",
          ),
          _WorkingDaysCell(
            title: "Friday",
            workingHours: "09:00 AM | 06:00 PM",
          ),
          _WorkingDaysCell(
            title: "Saturday",
            workingHours: "09:00 AM | 06:00 PM",
          ),
          _WorkingDaysCell(
            title: "Sunday",
            workingHours: "Closed",
            isLast: true,
          ),
        ],
      ),
    );
  }
}
