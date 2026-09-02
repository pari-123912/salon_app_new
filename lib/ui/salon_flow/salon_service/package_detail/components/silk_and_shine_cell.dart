part of '../package_detail.dart';
class _SilkAndShineCell extends StatelessWidget {
  final String title;
  final String subtitle;

  const _SilkAndShineCell({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      decoration: BoxDecoration(
        color: context.colorScheme.secondaryContainer.withColorOpacity(.10),
        borderRadius: ShapeBorderRadius.small,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: context.textTheme.headlineSmall?.copyWith(
              color: context.colorScheme.secondaryContainer,
              fontWeight: FontWeight.w400,
            ),
          ),
          Gap(Spacing.xSmall),
          Text(
            subtitle,
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
