part of '../salon_bookings.dart';

class _UpComingsBookings extends StatelessWidget {
  const _UpComingsBookings({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(children: [_BookingCell(booking: Bookings.confirmed)]);
  }
}
