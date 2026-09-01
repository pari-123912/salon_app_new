part of '../salon_home.dart';
class _SalonOverViewCell extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? days;

  const _SalonOverViewCell({
    super.key,
    required this.title,
    required this.subtitle,
    this.days,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 80,

        padding: EdgeInsets.all(Spacing.small),
        decoration: BoxDecoration(
          color: context.colorScheme.secondary,
          borderRadius: ShapeBorderRadius.medium,

        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              subtitle,
              style: context.textTheme.labelSmall?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w600,
              ),
            ),
            Gap(Spacing.small),
            Text(
              title,
              style: context.textTheme.titleLarge?.copyWith(
                color: context.colorScheme.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
            Gap(Spacing.xSmall),
            Text(
              days ?? "",
              style: context.textTheme.labelSmall?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
