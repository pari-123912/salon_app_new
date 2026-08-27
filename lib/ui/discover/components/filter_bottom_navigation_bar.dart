part of '../discover.dart';

class _FilterBottomNavigationBar extends StatelessWidget {
  const _FilterBottomNavigationBar({super.key});

  static Future<T?> show<T>({required BuildContext context}) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: false,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        FilterSort selectedSort = FilterSort.lowToHigh;
        double selectedRating = 4;

        return StatefulBuilder(
          builder: (context, setState) {
            return Padding(
              padding: const EdgeInsets.only(bottom:Spacing.large),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: EdgeInsets.all(Spacing.normal),
                    decoration: BoxDecoration(
                      color: context.colorScheme.primary.withColorOpacity(.30),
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
                          trailingWidget: GestureDetector(
                            onTap: () => Navigator.pop(context),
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

                        Row(
                          children: [
                            _SortButton(
                              title: "Low to High",
                              isSelected: selectedSort == FilterSort.lowToHigh,
                              onTap: () {
                                setState(() {
                                  selectedSort = FilterSort.lowToHigh;
                                });
                              },
                            ),

                            Gap(Spacing.small),

                            _SortButton(
                              title: "High to Low",
                              isSelected: selectedSort == FilterSort.highToLow,
                              onTap: () {
                                setState(() {
                                  selectedSort = FilterSort.highToLow;
                                });
                              },
                            ),
                          ],
                        ),

                        Gap(Spacing.normal),

                        Divider(color: context.colorScheme.outlineVariant),

                        Gap(Spacing.normal),

                        Text(
                          "Filter by rating",
                          style: context.textTheme.labelSmall?.copyWith(
                            color: context.colorScheme.onSurfaceVariant,
                            fontWeight: FontWeight.w400,
                          ),
                        ),

                        Gap(Spacing.medium),

                        SliderTheme(
                          data: SliderTheme.of(context).copyWith(
                            trackHeight: Spacing.xSmall,
                            thumbShape: const RoundSliderThumbShape(
                              enabledThumbRadius: 11,
                            ),
                            overlayShape: const RoundSliderOverlayShape(
                              overlayRadius: 20,
                            ),
                            activeTrackColor: context.colorScheme.primary,
                            inactiveTrackColor: context.colorScheme.primary
                                .withColorOpacity(.15),
                            thumbColor: context.colorScheme.surface,
                            overlayColor: context.colorScheme.primary
                                .withColorOpacity(.10),
                          ),
                          child: Slider(
                            min: 1,
                            max: 5,
                            divisions: 4,
                            value: selectedRating,
                            onChanged: (value) {
                              setState(() {
                                selectedRating = value;
                              });
                            },
                          ),
                        ),

                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: Spacing.small,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: List.generate(5, (index) {
                              final rating = index + 1;

                              return Text(
                                rating.toString(),
                                style: context.textTheme.labelSmall?.copyWith(
                                  color: selectedRating == rating
                                      ? context.colorScheme.primary
                                      : context.colorScheme.onSurfaceVariant,
                                  fontWeight: selectedRating == rating
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                                ),
                              );
                            }),
                          ),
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
                              setState(() {
                                selectedSort = FilterSort.lowToHigh;
                                selectedRating = 1;
                              });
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
                              Navigator.pop(context, (
                                sort: selectedSort,
                                rating: selectedRating,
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
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.shrink();
  }
}

class _SortButton extends StatelessWidget {
  const _SortButton({
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  final String title;
  final bool isSelected;
  final VoidCallback onTap;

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
          color: isSelected
              ? context.colorScheme.primary
              : context.colorScheme.surface,
          borderRadius: ShapeBorderRadius.xxLarge,
        ),
        child: Text(
          title,
          style: context.textTheme.labelMedium?.copyWith(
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
