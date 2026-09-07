part of 'salon_earnings.dart';

class SalonEarningsScreen extends StatelessWidget {
  const SalonEarningsScreen({super.key});

  static const String routeName = '/salon_earnings';

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => SalonEarningsProvider(context: context),
      child: SalonEarningsScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: _Body(),
      appBar: HouseOfBeautyAppBar(title: "Earnings & wallet"),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.only(bottom: context.padding.bottom + Spacing.normal),
      child: Column(
        spacing: Spacing.normal,
        children: [
          _WithDrawCell(),
          _TotalEarnings(),
          _PendingEarnings(),
          _TransactionHistory(),
        ],
      ),
    );
  }
}







