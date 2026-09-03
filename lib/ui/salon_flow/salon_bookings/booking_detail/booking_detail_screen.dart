part of 'booking_detail.dart';

class BookingDetailScreen extends StatelessWidget {
  const BookingDetailScreen({super.key});

  static const String routeName = '/booking_details';

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => BookingDetailProvider(context: context),
      child: BookingDetailScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: _Body(),
      appBar: HouseOfBeautyAppBar(title: "Booking details"),
      bottomNavigationBar: _BottomSheet(isAcceptBooking: true,),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.only(
        bottom: context.padding.bottom + Spacing.xLarge,
      ),
      child: Column(
        children: [
          _ProfileCell(),
          _Service(),
          _Appointment(),
          _TotalCoast(),
          _LocationCell(),
          _CancellationDeadline(),
        ],
      ),
    );
  }
}


