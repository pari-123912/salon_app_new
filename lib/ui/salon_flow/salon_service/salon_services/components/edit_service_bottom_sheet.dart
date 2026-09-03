part of '../salon_services.dart';

class _EditServiceBottomSheet extends StatelessWidget {
  const _EditServiceBottomSheet();

  static Future<T?> show<T>({required BuildContext context}) {
    return showAppModal<T>(
      context: context,
      builder: (context) {
        return _EditServiceBottomSheet();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: context.viewInsets,
      child: Container(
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
                      "Edit Service?",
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
                "Update details for this salon service.",
                style: context.textTheme.labelMedium?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(Spacing.normal),
              child: Column(
                children: [
                  AppInputField(
                    labelText: "Service Name",
                    hintText: "Hair Coloring",
                    textInputAction: TextInputAction.next,
                  ),
                  Gap(Spacing.medium),
                  AppInputField(
                    labelText: "Description",
                    hintText:
                        "Professional full-color service for an even, refreshed look.",

                    textInputAction: TextInputAction.next,
                  ),
                  Gap(Spacing.medium),
                  Row(
                    children: [
                      Expanded(
                        child: AppInputField(
                          labelText: "Duration (minutes)",
                          hintText: "120",
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.next,
                          suffix: Padding(
                            padding: const EdgeInsets.all(Spacing.normal),
                            child: Assets.icons.salonFlow.salonServices.icScroll
                                .svg(),
                          ),
                        ),
                      ),
                      Gap(Spacing.normal),
                      Expanded(
                        child: AppInputField(
                          labelText: "Price (AED)",
                          hintText: "60",
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.done,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Container(
              padding: EdgeInsets.all(Spacing.normal),
              decoration: BoxDecoration(
                color: context.colorScheme.primaryContainer,
              ),
              child: FilledButton(
                style: FilledButton.styleFrom(
                  fixedSize: Size(context.width, 48),
                ),
                onPressed: () {
                  context.navigator.pop();
                },
                child: Text(
                  "Save Changes ",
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
      ),
    );
  }
}
