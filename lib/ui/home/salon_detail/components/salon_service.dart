part of '../salon_detail.dart';

class _SalonService extends StatelessWidget {
  const _SalonService({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: Spacing.small,
          ),
          child: TitleRow(
            title: "Select Services",
            textStyle: context.textTheme.bodyLarge?.copyWith(
              color: context.colorScheme.onSurface,
              fontWeight: FontWeight.w700,
            ),
            trailingWidget: Text(
              "View All",
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.primary,
                fontWeight: FontWeight.w600,
                decorationColor: context.colorScheme.primary,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ),

        Gap(Spacing.medium),

        Row(
          children: [
            Expanded(
              child: ServiceCategoryCell(
                icon: Assets.icons.home.icScissors.svg(
                  color: context.colorScheme.primary,
                ),
                title: "Haircut",
              ),
            ),
            Expanded(
              child: ServiceCategoryCell(
                icon: Assets.icons.home.icMakeUpBrush.svg(
                  color: context.colorScheme.primary,
                ),
                title: "Make up",
              ),
            ),
            Expanded(
              child: ServiceCategoryCell(
                icon: Assets.icons.home.icManicure.svg(
                  color: context.colorScheme.primary,
                ),
                title: "Manicure",
              ),
            ),
            Expanded(
              child: ServiceCategoryCell(
                icon: Assets.icons.home.icMassagePrimary.svg(),
                title: "Massage",
              ),
            ),
          ],
        ),

        Gap(Spacing.normal),

        Row(
          children: [
            Expanded(
              child: ServiceCategoryCell(
                icon: Assets.icons.home.icWaxing.svg(
                  color: context.colorScheme.primary,
                ),
                title: "Waxing",
              ),
            ),
            Expanded(
              child: ServiceCategoryCell(
                icon: Assets.icons.home.icFacial.svg(
                  color: context.colorScheme.primary,
                ),
                title: "Facial",
              ),
            ),
            Expanded(
              child: ServiceCategoryCell(
                icon: Assets.icons.home.icPedicure.svg(
                  color: context.colorScheme.primary,
                ),
                title: "Pedicure",
              ),
            ),
            Expanded(
              child: ServiceCategoryCell(
                icon: Assets.icons.home.icBridalFrame.svg(),
                title: "Bridal &\nMakeup",
              ),
            ),
          ],
        ),
      ],
    );
  }
}