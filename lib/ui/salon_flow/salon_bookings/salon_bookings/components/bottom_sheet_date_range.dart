part of '../salon_bookings.dart';

class _BottomSheetDateRange extends StatelessWidget {
  const _BottomSheetDateRange({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<_FilterBookingBottomSheetProvider>();

    final startDate = context
        .select<_FilterBookingBottomSheetProvider, DateTime?>(
          (value) => value.startDate,
        );
    final endDate = context
        .select<_FilterBookingBottomSheetProvider, DateTime?>(
          (value) => value.endDate,
        );
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: Spacing.normal),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Date Range",
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
          Gap(Spacing.small),
          Container(
            padding: EdgeInsets.all(Spacing.normal),
            decoration: BoxDecoration(
              color: context.colorScheme.primaryContainer,
              borderRadius: ShapeBorderRadius.medium,
            ),
            child: Row(
              children: [
                Expanded(
                  child: AppInputField(
                    labelTextStyle: context.textTheme.labelSmall?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w400,
                    ),
                    fillColor: context.colorScheme.surfaceTint,
                    border: Border.all(color: context.colorScheme.surfaceTint),
                    labelText: "Start Date",
                    hintText: startDate == null
                        ? "01/01/2026"
                        : provider.formatDate(startDate),
                    onTap: provider.selectStartDate,
                    suffix: Padding(
                      padding: EdgeInsets.all(Spacing.medium),
                      child: Assets.icons.home.icBooking.svg(),
                    ),
                  ),
                ),
                Gap(Spacing.medium),
                Expanded(
                  child: AppInputField(
                    fillColor: context.colorScheme.surfaceTint,
                    border: Border.all(color: context.colorScheme.surfaceTint),
                    labelTextStyle: context.textTheme.labelSmall?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w400,
                    ),

                    labelText: "End Date",
                    hintText: endDate == null
                        ? "31/01/2026"
                        : provider.formatDate(endDate),
                    onTap: provider.selectEndDate,
                    suffix: Padding(
                      padding: EdgeInsets.all(Spacing.medium),
                      child: Assets.icons.home.icBooking.svg(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
