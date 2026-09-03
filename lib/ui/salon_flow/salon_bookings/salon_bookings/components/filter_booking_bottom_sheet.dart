part of '../salon_bookings.dart';

class _FilterBookingBottomSheet extends StatelessWidget {
  const _FilterBookingBottomSheet({super.key});

  static Future<T?> show<T>({required BuildContext context}) {
    return showAppModal<T>(
      context: context,
      builder: (context) {
        return ChangeNotifierProvider(
          create: (context) =>
              _FilterBookingBottomSheetProvider(context: context),
          child: _FilterBookingBottomSheet(),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: context.viewInsets,
      child: Container(
        width: context.width,
        decoration: BoxDecoration(
          color: context.colorScheme.inverseSurface,
          borderRadius: BorderRadius.only(
            topLeft: RadiusValues.large,
            topRight: RadiusValues.large,
          ),
          boxShadow: [
            BoxShadow(
              offset: Offset(2, 4),
              blurRadius: Spacing.normal,
              spreadRadius: 0,
              color: context.colorScheme.shadow.withColorOpacity(.14)
            )
          ]
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding:
                  EdgeInsets.symmetric(horizontal: Spacing.normal) +
                  EdgeInsets.only(top: Spacing.large),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      "Filter Bookings",
                      style: context.textTheme.headlineSmall?.copyWith(
                        color: context.colorScheme.onSurface,
                        fontWeight: FontWeight.w700,
                        fontFamily: FontFamily.serifPro,
                      ),
                    ),
                  ),
                  CommonButton.cupertino(
                    onTap: context.navigator.pop,
                    child: Icon(
                      Icons.close,
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Gap(Spacing.xSmall),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: Spacing.normal),
              child: Text(
                "Refine results by type and month.",
                style: context.textTheme.labelSmall?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            Gap(Spacing.medium),
            _BottomSheetStatus(),
            Gap(Spacing.medium),
            _BottomSheetDateRange(),
            Gap(Spacing.medium),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: Spacing.normal),
              child: AppInputField(
                labelText: "Service",
                labelTextStyle: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
                hintText: "All services",
                suffix: Padding(
                  padding: EdgeInsets.all(Spacing.normal),
                  child: Assets.icons.salonFlow.salonBookings.icChevron.svg(),
                ),
              ),
            ),
            Gap(Spacing.large),
            _BottomSheetActionRow(),
          ],
        ),
      ),
    );
  }
}

final class _FilterBookingBottomSheetProvider extends BaseProvider {
  _FilterBookingBottomSheetProvider({required super.context});

  BookingStatus? selectedStatus;

  void selectStatus(BookingStatus status) {
    selectedStatus = status;
    notifyListeners();
  }

  DateTime? startDate;
  DateTime? endDate;

  Future<void> selectStartDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (date == null) {
      return;
    }

    startDate = date;
    notifyListeners();
  }

  Future<void> selectEndDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (date == null) {
      return;
    }

    endDate = date;
    notifyListeners();
  }

  String formatDate(DateTime date) {
    return "${date.day.toString().padLeft(2, "0")}/"
        "${date.month.toString().padLeft(2, "0")}/"
        "${date.year}";
  }
}
