part of '../salon_services.dart';

class _DisableBottomSheet extends StatelessWidget {
  const _DisableBottomSheet();

  static Future<T?> show<T>({required BuildContext context}) {
    return showAppModal<T>(
      context: context,
      builder: (context) {
        return _DisableBottomSheet();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.width,

      decoration: BoxDecoration(
        color: context.colorScheme.inverseSurface,
        borderRadius: BorderRadius.only(
          topLeft: RadiusValues.large,
          topRight: RadiusValues.large,
        ),
          boxShadow: [
            BoxShadow(
                offset: Offset(2, 4),
                blurRadius: Spacing.normal,
                spreadRadius: 0,
                color: context.colorScheme.shadow.withColorOpacity(.14)
            )
          ]
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Padding(
            padding:
                EdgeInsets.symmetric(horizontal: Spacing.normal) +
                EdgeInsets.only(top: Spacing.normal),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    "Disable Service",
                    style: context.textTheme.headlineSmall?.copyWith(
                      color: context.colorScheme.onSurface,
                      fontWeight: FontWeight.w700,
                      fontFamily: FontFamily.serifPro,
                    ),
                  ),
                ),
                CommonButton.cupertino(
                  onTap: context.navigator.pop,
                  child: Icon(
                    Icons.close,
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Gap(Spacing.medium),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: Spacing.normal),
            child: Text(
              "Disabling this service hides it from customers immediately. "
              "Existing bookings are not affected.",
              style: context.textTheme.labelMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),

          Padding(
            padding: EdgeInsets.all(Spacing.normal),
            child: Container(
              padding: EdgeInsets.all(Spacing.normal),
              decoration: BoxDecoration(
                color: context.colorScheme.primaryContainer,
                borderRadius: ShapeBorderRadius.normal,
                boxShadow: [
                  BoxShadow(
                    offset: Offset(0, 1),
                    blurRadius: Spacing.small,
                    spreadRadius: 0,
                    color: context.colorScheme.shadow.withColorOpacity(.10),
                  ),
                  BoxShadow(
                    offset: Offset(0, 1),
                    blurRadius: Spacing.medium,
                    spreadRadius: -5,
                    color: context.colorScheme.primaryContainer
                        .withColorOpacity(.60),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          "Women's Haircut",
                          style: context.textTheme.titleMedium?.copyWith(
                            color: context.colorScheme.onSurface,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          vertical: Spacing.xSmall,
                          horizontal: Spacing.medium,
                        ),
                        decoration: BoxDecoration(
                          color: context.statusColor.success.withColorOpacity(
                            .10,
                          ),
                          borderRadius: ShapeBorderRadius.large,
                        ),
                        child: Text(
                          "Active",
                          style: context.textTheme.labelSmall?.copyWith(
                            color: context.statusColor.success,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),

                  Gap(Spacing.xSmall),

                  Text(
                    "Fresh haircut tailored to your preferred length\n"
                    "and style.",
                    style: context.textTheme.labelSmall?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w400,
                    ),
                  ),

                  Gap(Spacing.small),

                  Text(
                    "60 min · AED 30",
                    style: context.textTheme.labelMedium?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),

          Container(
            padding: EdgeInsets.all(Spacing.normal),
            decoration: BoxDecoration(
              color: context.colorScheme.primaryContainer,
            ),
            child: FilledButton(
              style: FilledButton.styleFrom(fixedSize: Size(context.width, 48)),
              onPressed: () {
                context.navigator.pop();
              },
              child: Text(
                "Disable Service",
                style: context.textTheme.titleLarge?.copyWith(
                  color: context.colorScheme.onPrimary,
                  fontWeight: FontWeight.w500,
                  fontFamily: FontFamily.figtree,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
