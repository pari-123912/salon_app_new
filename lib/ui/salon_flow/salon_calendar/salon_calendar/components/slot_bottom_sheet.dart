part of '../salon_calendar.dart';

class _SlotBottomSheet extends StatelessWidget {
  final DateTime? selectedDate;

  const _SlotBottomSheet({required this.selectedDate});

  static Future<T?> show<T>({
    required BuildContext context,
    required DateTime? selectedDate,
  }) {
    return showAppModal<T>(
      context: context,
      builder: (context) {
        return ChangeNotifierProvider(
          create: (context) => _SlotBottomSheetProvider(context: context),
          child: _SlotBottomSheet(selectedDate: selectedDate),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final selectedPlan = context.select<_SlotBottomSheetProvider, String?>(
      (provider) => provider.selectedPlan,
    );
    final provider = context.read<_SlotBottomSheetProvider>();
    final selectedSlot = context.select<_SlotBottomSheetProvider, String?>(
      (provider) => provider.selectedSlot,
    );
    final formattedDate = selectedDate != null
        ? DateFormat('EEE, d MMM').format(selectedDate!)
        : '';

    return Container(
      width: context.width,
      padding: EdgeInsets.all(Spacing.normal),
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
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  "Set Unavailable For",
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
          Gap(Spacing.medium),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Choose how much of $formattedDate to block.",
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
          ),

          Gap(Spacing.normal),

          _SelectionCell(
            title: "Full Day",
            subtitle: "Both shifts — no new bookings all day",
            isSelected: selectedPlan == "Full Day",
            onTap: () {
              provider.changePlan("Full Day");
            },
          ),

          Gap(Spacing.normal),

          _SelectionCell(
            title: "Slot Shift",
            subtitle: "Block a single time slot only",
            isSelected: selectedPlan == "Slot Shift",
            onTap: () {
              provider.changePlan("Slot Shift");
            },
          ),
          Builder(
            builder: (context) {
              if (selectedPlan == "Slot Shift") {
                return Column(
                  children: [
                    Gap(Spacing.normal),

                    _SubSlotCell(
                      title: "First Slot",
                      subtitle: "11:00 AM – 5:00 PM",
                      isSelected: selectedSlot == "First Slot",
                      onTap: () {
                        provider.changeSlot("First Slot");
                      },
                    ),

                    Gap(Spacing.small),

                    _SubSlotCell(
                      title: "Second Slot",
                      subtitle: "5:30 PM – 11:00 PM",
                      isSelected: selectedSlot == "Second Slot",
                      onTap: () {
                        provider.changeSlot("Second Slot");
                      },
                    ),
                  ],
                );
              }
              return SizedBox.shrink();
            },
          ),

          Gap(Spacing.normal),

          Container(
            padding: EdgeInsets.all(Spacing.medium),
            decoration: BoxDecoration(
              color: AppColors.warningContainer,
              borderRadius: ShapeBorderRadius.medium,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Assets.icons.salonFlow.salonCalendar.icWarning.svg(),
                Gap(Spacing.small),
                Expanded(
                  child: Text(
                    "You can make yourself available again up to 5 hours before the start of your unavailable period.",
                    style: context.textTheme.labelSmall?.copyWith(
                      color: AppColors.warningText,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Gap(Spacing.normal),

          FilledButton(
            style: FilledButton.styleFrom(fixedSize: Size(context.width, 48)),
            onPressed: () {
              context.navigator.pop();
            },
            child: Text(
              "Continue",
              style: context.textTheme.bodyLarge?.copyWith(
                color: context.colorScheme.onPrimary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

final class _SlotBottomSheetProvider extends BaseProvider {
  _SlotBottomSheetProvider({required super.context});

  String? selectedPlan;
  String? selectedSlot;

  void changePlan(String plan) {
    selectedPlan = plan;

    notifyListeners();
  }

  void changeSlot(String slot) {
    selectedSlot = slot;
    notifyListeners();
  }
}
