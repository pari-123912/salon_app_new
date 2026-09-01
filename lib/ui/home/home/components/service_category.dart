part of '../home.dart';

class _ServiceCategory extends StatelessWidget {
  const _ServiceCategory({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: ServiceCategoryCell(
                icon: Assets.icons.home.icScissors.svg(),
                title: "Haircut",
                isSelected: true,
              ),
            ),
            Expanded(
              child: ServiceCategoryCell(
                icon: Assets.icons.home.icMakeUpBrush.svg(),
                title: "Make up",
              ),
            ),
            Expanded(
              child: ServiceCategoryCell(
                icon: Assets.icons.home.icManicure.svg(),
                title: "Manicure",
              ),
            ),
            Expanded(
              child: ServiceCategoryCell(
                icon: Assets.icons.home.icMassage.svg(),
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
                icon: Assets.icons.home.icWaxing.svg(),
                title: "Waxing",
              ),
            ),
            Expanded(
              child: ServiceCategoryCell(
                icon: Assets.icons.home.icFacial.svg(),
                title: "Facial",
              ),
            ),
            Expanded(
              child: ServiceCategoryCell(
                icon: Assets.icons.home.icPedicure.svg(),
                title: "Pedicure",
              ),
            ),
            Expanded(
              child: ServiceCategoryCell(
                onTap: () {
                  context.navigator.pushNamed(
                    ServiceDetailScreen.routeName,
                  );
                },
                icon: Assets.icons.home.icRightChevron.svg(),
                title: "View All",
              ),
            ),
          ],
        ),
      ],
    );
  }
}