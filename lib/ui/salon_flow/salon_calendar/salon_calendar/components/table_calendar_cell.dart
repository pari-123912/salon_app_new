part of '../salon_calendar.dart';
class _TableCalendarCell extends StatelessWidget {
  const _TableCalendarCell({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<SalonCalendarProvider>();

    final focusedDay = context.select<SalonCalendarProvider, DateTime>(
          (provider) => provider.focusedDay,
    );

    final selectedDay = context.select<SalonCalendarProvider, DateTime?>(
          (provider) => provider.selectedDay,
    );

    return Container(
      padding: EdgeInsets.all(Spacing.normal),
      decoration: BoxDecoration(
        color: context.colorScheme.primaryContainer,
        borderRadius: ShapeBorderRadius.normal,
      ),
      child: TableCalendar(
        enabledDayPredicate: (day) {
          return day.month == focusedDay.month && day.year == focusedDay.year;
        },

        focusedDay: focusedDay,
        firstDay: DateTime.utc(1900, 1, 1),
        lastDay: DateTime.utc(2050, 12, 31),

        daysOfWeekHeight: 48,
        rowHeight: 40,

        selectedDayPredicate: (day) {
          return isSameDay(selectedDay, day);
        },

        calendarStyle: CalendarStyle(
          cellMargin: EdgeInsets.all(Spacing.small),

          rangeEndDecoration: BoxDecoration(),
          isTodayHighlighted: true,

          todayDecoration: BoxDecoration(color: Colors.transparent),

          defaultTextStyle: context.textTheme.bodyLarge!.copyWith(
            color: context.colorScheme.onSurface,
            fontWeight: FontWeight.w700,
          ),

          weekendTextStyle: context.textTheme.bodyLarge!.copyWith(
            color: context.colorScheme.onSurface,
            fontWeight: FontWeight.w700,
          ),

          selectedDecoration: BoxDecoration(
            color: context.colorScheme.secondaryContainer,
            shape: BoxShape.circle,
          ),

          selectedTextStyle: context.textTheme.bodyLarge!.copyWith(
            color: context.colorScheme.onPrimary,
            fontWeight: FontWeight.w700,
          ),

          todayTextStyle: context.textTheme.bodyLarge!.copyWith(
            color: context.colorScheme.secondaryContainer,
            fontWeight: FontWeight.w700,
          ),

          holidayTextStyle: context.textTheme.bodyLarge!.copyWith(
            color: context.colorScheme.onSurface,
          ),

          outsideTextStyle: context.textTheme.bodyLarge!.copyWith(
            color: context.colorScheme.onSurface,
          ),
        ),

        onDaySelected: (selectedDay, focusedDay) {
          provider.onDateSelect(selectedDay, focusedDay);
        },

        headerVisible: true,

        headerStyle: HeaderStyle(
          titleCentered: true,
          formatButtonVisible: false,

          headerPadding: EdgeInsets.symmetric(
            horizontal: Spacing.normal,
            vertical: Spacing.small,
          ),

          titleTextStyle: context.textTheme.bodyMedium!.copyWith(
            fontWeight: FontWeight.w600,
            color: context.colorScheme.onSurface,
          ),
          leftChevronVisible: true,
          rightChevronVisible: true,
          leftChevronMargin: EdgeInsets.zero,
          rightChevronMargin: EdgeInsets.zero,
          leftChevronPadding: EdgeInsets.zero,
          rightChevronPadding: EdgeInsets.zero,
          leftChevronIcon: Icon(CupertinoIcons.chevron_left, size: 16),
          rightChevronIcon: Icon(CupertinoIcons.chevron_right, size: 16),
        ),
        onPageChanged: (focusedDay) {
          provider.onPageChanged(focusedDay);
        },
        calendarBuilders: CalendarBuilders(
          selectedBuilder: (context, day, focusedDay) {
            return Container(
              height: 34,
              width: 34,
              decoration: BoxDecoration(
                color: context.colorScheme.secondaryContainer,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                '${day.day}',
                style: context.textTheme.bodyLarge!.copyWith(
                  color: context.colorScheme.onPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            );
          },
          dowBuilder: (context, day) {
            const days = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
            return Container(
              margin: EdgeInsets.symmetric(vertical: Spacing.xSmall),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: context.colorScheme.outline, width: 1),
                ),
              ),
              child: Center(
                child: Text(
                  days[day.weekday % 7],
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
