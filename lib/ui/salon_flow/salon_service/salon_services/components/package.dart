part of '../salon_services.dart';

class _Package extends StatelessWidget {
  const _Package({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: (context, index) {
        return _PackageCell();
      },
      separatorBuilder: (context, index) {
        return Gap(Spacing.normal);
      },
      itemCount: 2,
    );
  }
}

class _PackageCell extends StatelessWidget {
  const _PackageCell({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonButton.cupertino(
      onTap: () {
        context.navigator.pushNamed(PackageDetailScreen.routeName);
      },
      child: SalonFlowContainer(
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Haircut & Styling Package",
                    style: context.textTheme.titleMedium?.copyWith(
                      color: context.colorScheme.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Gap(Spacing.xSmall),
                  Text(
                    "Women's Haircut & Hair Styling",
                    style: context.textTheme.labelSmall?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              "AED 125",
              style: context.textTheme.headlineSmall?.copyWith(
                color: context.colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
