part of '../booking_detail.dart';

class _OptionalRejection extends StatelessWidget {
  const _OptionalRejection({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<RejectBottomSheetProvider>();

    final selectedReason = context
        .select<RejectBottomSheetProvider, RejectBooking?>(
          (value) => value.selectedReason,
        );
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: Spacing.normal),
      child: Column(
        children: [
          _OptionalRejectionCell(
            title: "Schedule conflict",
            isSelected: selectedReason == RejectBooking.scheduleConflict,
            onTap: () {
              provider.selectReason(RejectBooking.scheduleConflict);
            },
          ),
          Gap(Spacing.small),
          _OptionalRejectionCell(
            title: "Not available for this service",
            isSelected:
                selectedReason == RejectBooking.notAvailableForThisService,
            onTap: () {
              provider.selectReason(RejectBooking.notAvailableForThisService);
            },
          ),
          Gap(Spacing.small),
          _OptionalRejectionCell(
            title: "Other reason",
            isSelected: selectedReason == RejectBooking.otherReason,
            onTap: () {
              provider.selectReason(RejectBooking.otherReason);
            },
          ),
          Gap(Spacing.medium),
          AppInputField(
            labelText: "Add a note (optional)",
            labelTextStyle: context.textTheme.bodyMedium?.copyWith(
              color: context.colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
            hintText: "Let Nia know why you can not accept this request...",
            maxLines: 3,
          ),
        ],
      ),
    );
  }
}

class _OptionalRejectionCell extends StatelessWidget {
  final bool isSelected;
  final VoidCallback onTap;
  final String title;

  const _OptionalRejectionCell({
    super.key,
    required this.isSelected,
    required this.onTap,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return CommonButton.cupertino(
      onTap: onTap,
      child: Container(
        width: context.width,
        padding: EdgeInsets.all(Spacing.normal),
        decoration: BoxDecoration(
          color: context.colorScheme.primaryContainer,
          border: Border.all(color: context.colorScheme.outlineVariant),
          borderRadius: ShapeBorderRadius.normal,
        ),
        child: Row(
          children: [
            isSelected
                ? Assets.icons.salonFlow.salonServices.icChecked.svg(height: 20)
                : Icon(
                    CupertinoIcons.circle,
                    size: 20,
                    color: context.colorScheme.onSurfaceVariant,
                  ),

            Gap(Spacing.medium),

            Expanded(
              child: Text(
                title,
                style: context.textTheme.bodyLarge?.copyWith(
                  color: context.colorScheme.onSurface,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
