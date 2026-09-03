part of '../salon_bookings.dart';

class _RequestsBookings extends StatelessWidget {
  const _RequestsBookings({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _BookingCell(booking: Bookings.paid),
        Gap(Spacing.normal),
        _BookingCell(booking: Bookings.paymentPending),
      ],
    );
  }
}
