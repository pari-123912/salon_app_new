part of '../salon_services.dart';
class _SalonActions extends StatelessWidget {
  final String title;
  final Widget icon;
  final VoidCallback onTap;

  const _SalonActions({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return CommonButton.cupertino(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: Spacing.small,
          horizontal: Spacing.large,
        ),
        decoration: BoxDecoration(
          color: context.colorScheme.secondary,
          borderRadius: ShapeBorderRadius.small,
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            icon,
            Gap(Spacing.xSmall),
            Text(
              title,
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.primary,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
