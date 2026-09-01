part of '../home.dart';
class _TopRatedSalonCell extends StatelessWidget {
  const _TopRatedSalonCell({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonButton.cupertino(
      onTap: () {
        context.navigator.pushNamed(SalonDetailScreen.routeName);
      },
      child: Container(
        padding: EdgeInsets.all(Spacing.medium),
        decoration: BoxDecoration(
          color: context.colorScheme.primaryContainer,
          borderRadius: ShapeBorderRadius.large,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NetworkImageBuilder(
              imageUrl:
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRD4Yi-_5SKn657DiMfnKaX2JQFq_XQOvcVjvs5OBebaQ&s=10",
              height: 164,
              width: context.width,
              borderRadius: ShapeBorderRadius.large,
              boxFit: BoxFit.cover,
            ),
      
            Gap(Spacing.small),
            TitleRow(
              title: "Glow Beauty Studio",
              trailingWidget: RatingCard(),
            ),
            Gap(Spacing.small),
            Text(
              "Hair • Makeup • Waxing",
              style: context.textTheme.labelSmall?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w400,
              ),
            ),
            Gap(Spacing.xSmall),
            Row(
              children: [
                Assets.icons.home.icLoactionSmooth.svg(height: 14),
                Gap(Spacing.xSmall),
                Text(
                  "Abu Dhabi Corniche",
                  style: context.textTheme.labelSmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
            Gap(Spacing.normal),
            Divider(),
            Gap(Spacing.normal),
            Row(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Assets.icons.home.icClock.svg(),
                      Gap(Spacing.xSmall),
                      Flexible(
                        child: Text(
                          "Open until 8:00 PM",
                          style: context.textTheme.labelSmall?.copyWith(
                            color: context.colorScheme.onSurfaceVariant,
                            fontWeight: FontWeight.w400,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: Spacing.medium,
                  child: VerticalDivider(width: Spacing.medium),
                ),
                Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      "\$500",
                      style: context.textTheme.bodyLarge?.copyWith(
                        color: context.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

