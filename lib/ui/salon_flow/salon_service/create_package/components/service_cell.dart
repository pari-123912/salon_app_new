part of '../create_package.dart';

class _ServiceCell extends StatelessWidget {
  final bool isSelected;
  final VoidCallback? onTap;

  const _ServiceCell({super.key, this.isSelected = false, this.onTap});

  @override
  Widget build(BuildContext context) {
    return CommonButton.cupertino(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: Spacing.normal,
          horizontal: Spacing.medium,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? context.colorScheme.secondary
              : Colors.transparent,
          borderRadius: ShapeBorderRadius.medium,
          border: Border.all(
            color: isSelected
                ? context.colorScheme.secondaryContainer.withColorOpacity(.10)
                : context.colorScheme.outlineVariant,
          ),
        ),
        child: Row(
          children: [
            isSelected
                ? Assets.icons.salonFlow.salonServices.icChecked.svg(height: 20)
                : Icon(
                    CupertinoIcons.circle,
                    size: Spacing.large,
                    color: context.colorScheme.onSecondaryFixed,
                  ),
            Gap(Spacing.small),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Women's Haircut",
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colorScheme.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Row(
                    children: [
                      Assets.icons.home.icClock.svg(height: 14),
                      Gap(Spacing.xSmall),
                      Text(
                        "60 min",
                        style: context.textTheme.labelSmall?.copyWith(
                          color: context.colorScheme.onSurfaceVariant,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Text(
              "AED 30",
              style: context.textTheme.bodyLarge?.copyWith(
                color: context.colorScheme.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
