part of '../salon_bookings.dart';

class _BottomSheetStatus extends StatelessWidget {
  const _BottomSheetStatus({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedStatus = context
        .select<_FilterBookingBottomSheetProvider, BookingStatus?>(
          (value) => value.selectedStatus,
        );
    final provider = context.read<_FilterBookingBottomSheetProvider>();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: Spacing.normal),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Status",
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
          Gap(Spacing.small),
          Row(
            children: [
              Expanded(
                child: _StatusCell(
                  title: "Upcoming",
                  isSelected: selectedStatus == BookingStatus.upcoming,
                  onTap: () {
                    provider.selectStatus(BookingStatus.upcoming);
                  },
                ),
              ),
              Gap(Spacing.small),
              Expanded(
                child: _StatusCell(
                  title: "Completed",
                  isSelected: selectedStatus == BookingStatus.completed,
                  onTap: () {
                    provider.selectStatus(BookingStatus.completed);
                  },
                ),
              ),
              Gap(Spacing.small),
              Expanded(
                child: _StatusCell(
                  title: "Cancelled",
                  isSelected: selectedStatus == BookingStatus.cancelled,
                  onTap: () {
                    provider.selectStatus(BookingStatus.cancelled);
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
