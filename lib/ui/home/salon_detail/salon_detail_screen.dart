part of 'salon_detail.dart';

class SalonDetailScreen extends StatelessWidget {
  const SalonDetailScreen({super.key});

  static const String routeName = '/salon_detail';

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => SalonDetailProvider(context: context),
      child:  SalonDetailScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body:  _Body(),
      bottomNavigationBar:  _BottomNavigationBar(),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body();

  @override
  Widget build(BuildContext context) {
    return AnimatedTabBar(
      header: Column(
        children: [
          _SalonImageCell(),
          _SalonInfo(),
        ],
      ),
      tabs:  [
        SizedBox(
          width: 100,
          child: Tab(
            text: 'Salons',
          ),
        ),
        SizedBox(
          width: 100,
          child: Tab(
            text: 'Reviews',
          ),
        ),
      ],
      children: [
        _Salons(),
        _Reviews(),
      ],
    );
  }
}