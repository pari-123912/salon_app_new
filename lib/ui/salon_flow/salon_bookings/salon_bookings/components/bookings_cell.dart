part of '../salon_bookings.dart';

class _BookingCell extends StatelessWidget {
  final Bookings booking;

  const _BookingCell({required this.booking, super.key});

  @override
  Widget build(BuildContext context) {
    return SalonFlowContainer(
      child: Column(
        children: [
          _BookingHeaderCell(booking: booking),
          Gap(Spacing.medium),
          Builder(
            builder: (context) {
              if (booking == Bookings.paymentPending) {
                return _PaymentPendingCell();
              }

              if (booking == Bookings.paid) {
                return _PaidCell();
              }

              if (booking == Bookings.confirmed) {
                return _ConfirmedCell();
              }

              if (booking == Bookings.completed) {
                return _CompletedCell();
              }

              return SizedBox.shrink();
            },
          ),
        ],
      ),
    );
  }
}







