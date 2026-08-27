part of 'dashboard.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  static const String routeName = "/dashboard";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => DashboardProvider(context: context),
      child: DashboardScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<DashboardProvider>();
    final currentIndex = context.select<DashboardProvider, int>(
      (p) => p.currentIndex,
    );

    final pages = [
      HomeScreen.builder(context),
      DiscoverScreen.builder(context),
      HomeScreen.builder(context),
      HomeScreen.builder(context),
      HomeScreen.builder(context),
    ];

    return Scaffold(
      body: pages[currentIndex],

      bottomNavigationBar: SizedBox(
        height: 90,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: SafeArea(
                top: false,
                child: Container(
                  height: 70,
                  decoration: BoxDecoration(
                    color: context.colorScheme.onPrimary,
                  ),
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
                        title: "Discover",
                        onTap: () => provider.changeIndex(1),
                        icon: currentIndex == 1
                            ? Assets.icons.home.icSearchSelected.svg()
                            : Assets.icons.home.icSearch.svg(),
                      ),

                       Spacer(),

                      DashboardNavItem(
                        index: 3,
                        currentIndex: currentIndex,
                        title: "My Bookings",
                        onTap: () => provider.changeIndex(3),
                        icon: currentIndex == 3
                            ? Assets.icons.home.icBookingSelected.svg()
                            : Assets.icons.home.icBooking.svg(),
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

            Positioned(
              top: -20,
              left: 0,
              right: 0,
              child: Center(
                child: CommonButton.cupertino(
                  onTap: () => provider.changeIndex(2),
                  child: Container(
                    height: 48,
                    width: 74,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        bottomLeft: RadiusValues.medium,
                        bottomRight: RadiusValues.medium,
                        topLeft: Radius.circular(40),
                        topRight: Radius.circular(40),
                      ),
                      color: context.colorScheme.primary,
                    ),
                    child: Text(
                      "Pay Bill",
                      style: context.textTheme.titleSmall?.copyWith(
                        color: context.colorScheme.onPrimary,
                        fontWeight: FontWeight.w400,fontFamily: FontFamily.figtree,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
