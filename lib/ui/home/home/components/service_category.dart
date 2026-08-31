part of '../home.dart';

class _ServiceCategory extends StatelessWidget {
  const _ServiceCategory({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _ServiceCategoryCell(
              icon: Assets.icons.home.icScissors.svg(),
              title: "Haircut",
              isSelected: true,
            ),
            _ServiceCategoryCell(
              icon: Assets.icons.home.icMakeUpBrush.svg(),
              title: "Make up",
            ),
            _ServiceCategoryCell(
              icon: Assets.icons.home.icManicure.svg(),
              title: "Manicure",
            ),
            _ServiceCategoryCell(
              icon: Assets.icons.home.icMassage.svg(),
              title: "Massage",
            ),
          ],
        ),
        Gap(Spacing.normal),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _ServiceCategoryCell(
              icon: Assets.icons.home.icWaxing.svg(),
              title: "Waxing",
            ),
            _ServiceCategoryCell(
              icon: Assets.icons.home.icFacial.svg(),
              title: "Facial",
            ),
            _ServiceCategoryCell(
              icon: Assets.icons.home.icPedicure.svg(),
              title: "Pedicure",
            ),
            _ServiceCategoryCell(
              onTap: () {
                context.navigator.pushNamed(ServiceDetailScreen.routeName);
              },
              icon: Assets.icons.home.icRightChevron.svg(),
              title: "View All",
            ),
          ],
        ),
      ],
    );
  }
}

class _ServiceCategoryCell extends StatelessWidget {
  final bool isSelected;
  final Widget icon;
  final String title;
  final VoidCallback? onTap;

  const _ServiceCategoryCell({
    super.key,
    this.isSelected = false,
    required this.icon,
    required this.title, this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return CommonButton.cupertino(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            margin: EdgeInsets.symmetric(horizontal: Spacing.small),
            height: 72,
            width: 72,
            padding: EdgeInsets.all(Spacing.large),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected
                  ? context.colorScheme.primary
                  : context.colorScheme.primaryContainer,
            ),
            child: icon,
          ),
          Gap(Spacing.small),
          Text(
            title,
            style: context.textTheme.bodyMedium?.copyWith(
              color: isSelected
                  ? context.colorScheme.primary
                  : context.colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
