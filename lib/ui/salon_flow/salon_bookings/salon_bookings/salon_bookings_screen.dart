part of 'salon_bookings.dart';

class SalonBookingsScreen extends StatelessWidget {
  const SalonBookingsScreen({super.key});

  static const String routeName = '/salon_bookings';

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => SalonBookingsProvider(context: context),
      child: SalonBookingsScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: _Body(),
      appBar: HouseOfBeautyAppBar(
        showBackButton: false,
        title: "My Bookings",
        actions: [
          CommonButton.cupertino(
            onTap: () {
              _FilterBookingBottomSheet.show(context: context);
            },
            child: Container(
              margin: EdgeInsets.only(right: Spacing.large),
              padding: EdgeInsets.all(Spacing.medium),
              decoration: BoxDecoration(
                color: context.colorScheme.primaryContainer,
                shape: BoxShape.circle,
              ),
              child: Assets.icons.salonFlow.salonBookings.icFilter.svg(
                height: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(children: [Expanded(child: _BookingsTabBar())]),
    );
  }
}



