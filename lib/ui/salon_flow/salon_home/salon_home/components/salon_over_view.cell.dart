part of '../salon_home.dart';

class _SalonOverViewCell extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? days;
  final VoidCallback? onTap;

  const _SalonOverViewCell({
    super.key,
    required this.title,
    required this.subtitle,
    this.days,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SizedBox(
        width: context.width,
        child: CommonButton.cupertino(
          padding: EdgeInsets.zero,
          onTap: onTap,
          child: Container(
            width: context.width,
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
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.labelSmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Gap(Spacing.small),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.titleLarge?.copyWith(
                    color: context.colorScheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (days != null) ...[
                  Gap(Spacing.xSmall),
                  Text(
                    days!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.labelSmall?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}