part of 'home.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const String routeName = '/home';

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => HomeProvider(context: context),
      child: HomeScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: _Body(),
      appBar: HouseOfBeautyAppBar(
        titleWidget: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Good Morning, Sarah!",
              style: context.textTheme.headlineMedium?.copyWith(
                color: context.colorScheme.onSurface,
              ),
            ),
            Gap(Spacing.xSmall),
            Row(
              children: [
                Assets.icons.home.icMapPin.svg(),
                Gap(Spacing.small),
                Text(
                  "Riyadh, Al Olaya District",
                  style: context.textTheme.labelSmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
                Gap(Spacing.xSmall),
                Icon(
                  CupertinoIcons.chevron_down,
                  color: context.colorScheme.surfaceContainerHigh,
                  size: 16,
                ),
              ],
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: Spacing.normal),
            child: Container(
              height: 40,
              width: 40,
              padding: EdgeInsets.all(Spacing.medium),
              decoration: BoxDecoration(
                color: context.colorScheme.primaryContainer,
                shape: BoxShape.circle,
              ),
              child: Assets.icons.home.icLike.svg(),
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
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(
        horizontal: Spacing.normal,
        vertical: Spacing.large,
      )+EdgeInsets.only(bottom: context.padding.bottom+Spacing.xxxLarge),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TitleRow(
            title: "Upcoming Bookings",
            trailingWidget: Text(
              "View All",
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.primary,
                decoration: TextDecoration.underline,
                decorationColor: context.colorScheme.primary,
              ),
            ),
          ),
           Gap(Spacing.medium),
           _UpcomingBookings(),
           Gap(Spacing.large),
          Text(
            "Service Categories",
            style: context.textTheme.titleLarge?.copyWith(
              color: context.colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
           Gap(Spacing.medium),
           _ServiceCategory(),
           Gap(Spacing.large),
          TitleRow(
            title: "Top Rated Salons",
            trailingWidget: Text(
              "View All",
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.primary,
                decoration: TextDecoration.underline,
                decorationColor: context.colorScheme.primary,
              ),
            ),
          ),
           Gap(Spacing.medium),
           _TopRatedSalons(),
        ],
      ),
    );
  }
}

