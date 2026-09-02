part of 'salon_services.dart';

class SalonServicesScreen extends StatelessWidget {
  const SalonServicesScreen({super.key});

  static const String routeName = '/salon_service';

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => SalonServicesProvider(context: context),
      child: SalonServicesScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: _Body(),
      appBar: HouseOfBeautyAppBar(
        title: "Services",
        showBackButton: false,
        actions: [
          Builder(
            builder: (context) {
              return PopupMenuButton<String>(
                onSelected: (value) {
                  if (value == 'service') {
                    context.navigator.pushNamed(CreateServiceScreen.routeName);
                  } else if (value == 'package') {
                    context.navigator.pushNamed(CreatePackageScreen.routeName);
                  }
                },
                itemBuilder: (context) => [
                  PopupMenuItem<String>(
                    value: 'service',
                    child: Text('Create Service'),
                  ),
                  PopupMenuItem<String>(
                    value: 'package',
                    child: Text('Create Package'),
                  ),
                ],
                child: Container(
                  margin: EdgeInsets.only(right: Spacing.large),
                  padding: EdgeInsets.all(Spacing.medium),
                  decoration: BoxDecoration(
                    color: context.colorScheme.primaryContainer,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(CupertinoIcons.plus, size: 16),
                ),
              );
            },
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
      length: 2,
      child: Column(children: [Expanded(child: _ServiceTabBar())]),
    );
  }
}
