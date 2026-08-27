part of '../discover.dart';
class _SearchBar extends StatelessWidget {
  const _SearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return  Row(
      children: [
        Expanded(
          child: AppInputField(
            borderRadius: Spacing.xxLarge,
            prefixIcon: Padding(
              padding: const EdgeInsets.all(Spacing.medium),
              child: Assets.icons.home.icSearch.svg(),
            ),
          ),
        ),
        Gap(Spacing.xSmall),
        CommonButton.cupertino(
          onTap: () {
            _FilterBottomNavigationBar.show(context: context);
          },
          child: Container(
            height: 44,
            width: 52,
            padding: const EdgeInsets.symmetric(
              vertical: Spacing.medium,
              horizontal: Spacing.normal,
            ),
            decoration: BoxDecoration(
              color: context.colorScheme.primaryContainer,
              borderRadius: ShapeBorderRadius.xxLarge,
            ),
            child: Assets.icons.home.icFilter.svg(),
          ),
        ),
      ],
    );
  }
}


