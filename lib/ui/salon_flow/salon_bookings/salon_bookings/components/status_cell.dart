part of '../salon_bookings.dart';

class _StatusCell extends StatelessWidget {
  final bool isSelected;
  final String title;
  final VoidCallback onTap;

  const _StatusCell({
    super.key,
    required this.isSelected,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return CommonButton.cupertino(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: Spacing.small,
          horizontal: Spacing.normal,
        ),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected
              ? context.colorScheme.primary
              : context.colorScheme.secondaryContainer.withColorOpacity(.10),
          borderRadius: ShapeBorderRadius.large,
        ),
        child: Text(
          title,
          style: context.textTheme.bodyMedium?.copyWith(
            color: isSelected
                ? context.colorScheme.onPrimary
                : context.colorScheme.secondaryContainer,
          ),
        ),
      ),
    );
  }
}
