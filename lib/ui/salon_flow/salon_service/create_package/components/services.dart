part of '../create_package.dart';

class _Services extends StatelessWidget {
  const _Services({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<CreatePackageProvider>();

    final selectedServiceIndex = context.select<CreatePackageProvider, int?>(
      (value) => value.selectedServiceIndex,
    );
    return Container(
      padding: EdgeInsets.all(Spacing.medium),
      decoration: BoxDecoration(
        color: context.colorScheme.primaryContainer,
        borderRadius: ShapeBorderRadius.medium,
        border: Border.all(color: context.colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  "Included services",
                  style: context.textTheme.headlineSmall?.copyWith(
                    color: context.colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  vertical: Spacing.xSmall,
                  horizontal: Spacing.medium,
                ),
                decoration: BoxDecoration(
                  color: context.colorScheme.surface,
                  borderRadius: ShapeBorderRadius.large,
                ),
                child: Text(
                  "2 Selected",
                  style: context.textTheme.labelSmall?.copyWith(
                    color: context.colorScheme.secondaryContainer,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          Gap(Spacing.xSmall),

          Text(
            "Choose two or more services for this package.",
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w400,
            ),
          ),

          Gap(Spacing.medium),

          ListView.separated(
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (context, index) {
              final isSelected = selectedServiceIndex == index;
              return _ServiceCell(
                isSelected: isSelected,
                onTap: () => provider.toggleService(index),
              );
            },
            separatorBuilder: (context, index) {
              return Gap(Spacing.normal);
            },
            itemCount: 4,
          ),
          Gap(Spacing.normal),
          FilledButton(
            style: FilledButton.styleFrom(
              fixedSize: Size(context.width, 48),
              backgroundColor: Colors.transparent,
              side: BorderSide(color: context.colorScheme.primary),
            ),
            onPressed: () {
              context.navigator.pop();
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(CupertinoIcons.plus, color: context.colorScheme.primary),
                Gap(Spacing.small),
                Text(
                  "Add another service",
                  style: context.textTheme.bodyLarge?.copyWith(
                    color: context.colorScheme.primary,
                    fontWeight: FontWeight.w500,
                    fontFamily: FontFamily.figtree,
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
