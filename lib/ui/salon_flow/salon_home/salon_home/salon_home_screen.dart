part of 'salon_home.dart';

class SalonHomeScreen extends StatelessWidget {
  const SalonHomeScreen({super.key});

  static const String routeName = '/salon_home';

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => SalonHomeProvider(context: context),
      child: SalonHomeScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(body: _Body(), appBar: _HomeAppBar());
  }
}

class _Body extends StatelessWidget {
  const _Body({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Spacing.normal),
      child: Column(
        spacing: Spacing.normal,
        children: [_SalonOverView(), _WorkingHours(), _Appointment()],
      ),
    );
  }
}
