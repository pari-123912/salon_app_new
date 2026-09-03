part of '../salon_bookings.dart';

class _CompletedBookings extends StatelessWidget {
  const _CompletedBookings({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(children: [_BookingCell(booking: Bookings.completed)]);
  }
}
