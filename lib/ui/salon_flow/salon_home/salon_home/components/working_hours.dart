part of '../salon_home.dart';
class _WorkingHours extends StatelessWidget {
  const _WorkingHours({super.key});

  @override
  Widget build(BuildContext context) {
    return   CommonButton.cupertino(
      onTap: () {
        context.navigator.pushNamed(WorkingHoursScreen.routeName);
      },
      child: Container(
        padding: EdgeInsets.all(Spacing.medium),
        decoration: BoxDecoration(
          color: context.colorScheme.primaryContainer,
          borderRadius: ShapeBorderRadius.medium,
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(Spacing.small),

              decoration: BoxDecoration(
                borderRadius: ShapeBorderRadius.small,
                color: context.colorScheme.secondary,
              ),
              child: Assets.icons.home.icClock.svg(
                color: context.colorScheme.primary,
              ),
            ),
            Gap(Spacing.medium),
            Expanded(
              child: Text(
                "Working Hours",
                textAlign: TextAlign.left,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.onSurface,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Assets.icons.home.icRightChevron.svg(height: 16),
          ],
        ),
      ),
    );
  }
}
