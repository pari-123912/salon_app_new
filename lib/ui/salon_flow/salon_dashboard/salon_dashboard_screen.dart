part of 'salon_dashboard.dart';

class SalonDashboardScreen extends StatelessWidget {
  const SalonDashboardScreen({super.key});

  static const String routeName = "/salon_dashboard";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => SalonDashboardProvider(context: context),
      child: SalonDashboardScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<SalonDashboardProvider>();
    final currentIndex = context.select<SalonDashboardProvider, int>(
      (p) => p.currentIndex,
    );

    final pages = [
      SalonHomeScreen.builder(context),
      SalonBookingsScreen.builder(context),
      SalonCalendarScreen.builder(context),
      SalonServicesScreen.builder(context),
      SalonHomeScreen.builder(context),
    ];

    return Scaffold(
      body: pages[currentIndex],

      bottomNavigationBar: SizedBox(
        height: 90,
        child: SafeArea(
          top: false,
          child: Container(
            height: 70,
            decoration: BoxDecoration(color: context.colorScheme.onPrimary),
            child: Row(
              children: [
                DashboardNavItem(
                  index: 0,
                  currentIndex: currentIndex,
                  title: "Home",
                  onTap: () => provider.changeIndex(0),
                  icon: currentIndex == 0
                      ? Assets.icons.home.icHomeSelected.svg()
                      : Assets.icons.home.icHome.svg(),
                ),

                DashboardNavItem(
                  index: 1,
                  currentIndex: currentIndex,
                  title: "Bookings",
                  onTap: () => provider.changeIndex(1),
                  icon: currentIndex == 1
                      ? Assets.icons.home.icBookingSelected.svg()
                      : Assets.icons.home.icBooking.svg(),
                ),
                DashboardNavItem(
                  index: 2,
                  currentIndex: currentIndex,
                  title: "Calendar",
                  onTap: () => provider.changeIndex(2),
                  icon: currentIndex == 2
                      ? Assets.icons.salonFlow.salonDashboard.icCalendarSelected
                            .svg()
                      : Assets.icons.salonFlow.salonDashboard.icCalendarPlus
                            .svg(),
                ),
                DashboardNavItem(
                  index: 3,
                  currentIndex: currentIndex,
                  title: "Services",
                  onTap: () => provider.changeIndex(3),
                  icon: currentIndex == 3
                      ? Assets.icons.home.icSearchSelected.svg()
                      : Assets.icons.home.icSearch.svg(),
                ),
                DashboardNavItem(
                  index: 4,
                  currentIndex: currentIndex,
                  title: "Profile",
                  onTap: () => provider.changeIndex(4),
                  icon: currentIndex == 4
                      ? Assets.icons.home.icProfileSelected.svg()
                      : Assets.icons.home.icProfile.svg(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
