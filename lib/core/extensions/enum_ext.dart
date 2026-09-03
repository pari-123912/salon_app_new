part of '../core.dart';
extension BookingsExtension on Bookings {
  String get title {
    switch (this) {
      case Bookings.paid:
        return 'Paid';
      case Bookings.paymentPending:
        return 'Payment Pending';
      case Bookings.confirmed:
        return 'Confirmed';
      case Bookings.completed:
        return 'Completed';
    }
  }

  Color backgroundColor(BuildContext context) {
    switch (this) {
      case Bookings.paid:
        return context.statusColor.success.withColorOpacity(.10);
      case Bookings.paymentPending:
        return AppColors.paymentPending.withColorOpacity(.10);
      case Bookings.confirmed:
        return context.statusColor.success.withColorOpacity(.10);
      case Bookings.completed:
        return context.statusColor.success.withColorOpacity(.10);
    }
  }

  Color textColor(BuildContext context) {
    switch (this) {
      case Bookings.paid:
        return context.statusColor.success;
      case Bookings.paymentPending:
        return AppColors.paymentPending;
      case Bookings.confirmed:
        return context.statusColor.success;
      case Bookings.completed:
        return context.statusColor.success;
    }
  }

  Widget status(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: Spacing.medium,
        vertical: Spacing.xSmall,
      ),
      decoration: BoxDecoration(
        color: backgroundColor(context),
        borderRadius: ShapeBorderRadius.large,
      ),
      child: Text(
        title,
        style: context.textTheme.labelSmall?.copyWith(
          color: textColor(context),
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}