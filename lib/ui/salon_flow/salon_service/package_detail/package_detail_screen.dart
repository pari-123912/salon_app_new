part of 'package_detail.dart';

class PackageDetailScreen extends StatelessWidget {
  const PackageDetailScreen({super.key});

  static const String routeName = '/package_detail';

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => PackageDetailProvider(context: context),
      child: PackageDetailScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: _Body(),
      appBar: HouseOfBeautyAppBar(title: "Package Details"),
      bottomNavigationBar: _BottomNavigationBar(),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.only(bottom: context.padding.bottom + Spacing.large),
      child: Column(
        spacing: Spacing.medium,
        children: [
          _SilkAndShinePackage(),
          _Services(),
          _PackagePricing(),
          _BookingDetail(),
        ],
      ),
    );
  }
}
