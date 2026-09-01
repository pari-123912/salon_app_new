part of '../salon_calendar.dart';

class _SubSlotCell extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool isSelected;
  final VoidCallback onTap;

  const _SubSlotCell({
    required this.title,
    required this.subtitle,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return CommonButton.cupertino(
      onTap: onTap,
      child: Container(
        width: context.width,
        margin: EdgeInsets.only(left: Spacing.xxLarge),
        padding: EdgeInsets.all(Spacing.medium),
        decoration: BoxDecoration(
          color: isSelected
              ? context.colorScheme.secondary
              : context.colorScheme.primaryContainer,
          borderRadius: ShapeBorderRadius.normal,
          border: Border.all(
            color: isSelected
                ? context.colorScheme.primary
                : context.colorScheme.outlineVariant,
          ),
        ),
        child: Row(
          children: [
            isSelected
                ? Assets.icons.salonFlow.salonCalendar.icSelectedSlot.svg()
                : Assets.icons.salonFlow.salonCalendar.icRadio.svg(),

            Gap(Spacing.normal),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colorScheme.onSurface,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: context.textTheme.labelSmall?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
