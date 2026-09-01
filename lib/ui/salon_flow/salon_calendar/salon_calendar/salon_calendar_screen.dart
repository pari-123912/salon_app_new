part of 'salon_calendar.dart';

class SalonCalendarScreen extends StatelessWidget {
  const SalonCalendarScreen({super.key});

  static const String routeName = "/salon_calendar";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => SalonCalendarProvider(context: context),
      child: SalonCalendarScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: _Body(),
      appBar: HouseOfBeautyAppBar(title: "My Calendar", showBackButton: false),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedDay = context.select<SalonCalendarProvider, DateTime?>(
      (provider) => provider.selectedDay,
    );

    final formattedDate = selectedDay != null
        ? DateFormat('MMMM d').format(selectedDay)
        : '';

    return Padding(
      padding: EdgeInsets.all(Spacing.normal),
      child: Column(
        children: [
          _TableCalendarCell(),
          Gap(Spacing.large),
          _Slots(
            title: "First Time Slot",
            subtitle: "11:00 AM – 2:00 PM",
            value: "first",
          ),
          Gap(Spacing.normal),
          _Slots(
            title: "Second Time Slot",
            subtitle: "02:30 PM – 05:00 PM",
            value: "second",
          ),
          Gap(Spacing.large),
          FilledButton(
            style: FilledButton.styleFrom(
              fixedSize: Size(context.width, 48),
            ),
            onPressed: () {
              _SlotBottomSheet.show(
                context: context,
                selectedDate: selectedDay,
              );
            },
            child: Text(
              "Set Unavailable for $formattedDate",
              style: context.textTheme.bodyLarge?.copyWith(
                color: context.colorScheme.onPrimary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}









