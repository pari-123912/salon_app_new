part of 'service_detail.dart';

class ServiceDetailScreen extends StatelessWidget {
  const ServiceDetailScreen({super.key});

  static const String routeName = '/service_detail';

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ServiceDetailProvider(context: context),
      child: ServiceDetailScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: AppScaffold(
        appBar: HouseOfBeautyAppBar(title: "Service"),
        body: _Body(),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: Spacing.normal,
        vertical: Spacing.large,
      ),
      child: Column(
        children: [
          _SearchBar(),
          Gap(Spacing.medium),
          Expanded(
            child: _ServiceTabBar(),
          ),
        ],
      ),
    );
  }
}