part of '../discover.dart';

class _FilterBottomNavigationBar extends StatelessWidget {
  const _FilterBottomNavigationBar({super.key});

  static Future<T?> show<T>({required BuildContext context}) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: false,
      builder: (context) {
        return _FilterBottomSheet();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.shrink();
  }
}

class _FilterBottomSheet extends StatelessWidget {
  const _FilterBottomSheet();

  @override
  Widget build(BuildContext context) {
    final selectedSort = ValueNotifier(FilterSort.lowToHigh);
    final selectedRating = ValueNotifier<double>(4);

    return Padding(
      padding: const EdgeInsets.only(bottom: Spacing.large),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.all(Spacing.large),
            decoration: BoxDecoration(
              color: context.colorScheme.surface,
              borderRadius: BorderRadius.only(
                topLeft: RadiusValues.large,
                topRight: RadiusValues.large,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TitleRow(
                  title: "Filter",
                  trailingWidget: CommonButton.cupertino(
                    onTap: () => context.navigator.pop(),
                    child: Icon(
                      Icons.close,
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),

                Gap(Spacing.normal),

                Text(
                  "Sort By",
                  style: context.textTheme.labelSmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w400,
                  ),
                ),

                Gap(Spacing.medium),

                ValueListenableBuilder<FilterSort>(
                  valueListenable: selectedSort,
                  builder: (context, sort, child) {
                    return Row(
                      children: [
                        _SortButton(
                          title: "Low to High",
                          isSelected: sort == FilterSort.lowToHigh,
                          onTap: () {
                            selectedSort.value = FilterSort.lowToHigh;
                          },
                        ),

                        Gap(Spacing.small),

                        _SortButton(
                          title: "High to Low",
                          isSelected: sort == FilterSort.highToLow,
                          onTap: () {
                            selectedSort.value = FilterSort.highToLow;
                          },
                        ),
                      ],
                    );
                  },
                ),

                Gap(Spacing.normal),

                Divider(color: context.colorScheme.outline),

                Gap(Spacing.normal),

                Text(
                  "Filter by rating",
                  style: context.textTheme.labelSmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w400,
                  ),
                ),

                Gap(Spacing.medium),

                ValueListenableBuilder<double>(
                  valueListenable: selectedRating,
                  builder: (context, rating, child) {
                    return Column(
                      children: [
                        Slider(
                          min: 1,
                          max: 5,
                          divisions: 4,
                          padding: EdgeInsets.zero,
                          value: rating,
                          onChanged: (value) {
                            selectedRating.value = value;
                          },
                        ),

                        Gap(Spacing.large),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: Spacing.small,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: List.generate(5, (index) {
                              final value = index + 1;

                              return Text(
                                value.toString(),
                                style: context.textTheme.labelSmall?.copyWith(
                                  color: rating == value
                                      ? context.colorScheme.primary
                                      : context.colorScheme.onSurfaceVariant,
                                  fontWeight: rating == value
                                      ? FontWeight.w700
                                      : FontWeight.w400,
                                ),
                              );
                            }),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),

          Container(
            padding: EdgeInsets.all(Spacing.normal),
            color: context.colorScheme.surface,
            child: Row(
              children: [
                Expanded(
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: context.colorScheme.secondary,
                    ),
                    onPressed: () {
                      selectedSort.value = FilterSort.lowToHigh;
                      selectedRating.value = 1;
                    },
                    child: Text(
                      "Reset",
                      style: context.textTheme.titleLarge?.copyWith(
                        color: context.colorScheme.primary,
                        fontWeight: FontWeight.w500,
                        fontFamily: FontFamily.figtree,
                      ),
                    ),
                  ),
                ),

                Gap(Spacing.small),

                Expanded(
                  child: FilledButton(
                    onPressed: () {
                      context.navigator.pop((
                        sort: selectedSort.value,
                        rating: selectedRating.value,
                      ));
                    },
                    child: Text(
                      "Apply",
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
        ],
      ),
    );
  }
}

class _SortButton extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const _SortButton({
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return CommonButton.cupertino(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: Spacing.normal,
          vertical: Spacing.small,
        ),
        decoration: BoxDecoration(
          border: isSelected
              ? Border.all(color: Colors.transparent)
              : Border.all(color: context.colorScheme.outline),
          color: isSelected
              ? context.colorScheme.primary
              : context.colorScheme.surface,
          borderRadius: ShapeBorderRadius.xxLarge,
        ),
        child: Text(
          title,
          style: context.textTheme.labelSmall?.copyWith(
            color: isSelected
                ? context.colorScheme.onPrimary
                : context.colorScheme.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

