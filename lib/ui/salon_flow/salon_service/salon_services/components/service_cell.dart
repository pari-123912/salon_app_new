part of '../salon_services.dart';
class _ServiceCell extends StatelessWidget {
  const _ServiceCell({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: Spacing.normal,

      ),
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
            color: context.colorScheme.primaryContainer.withColorOpacity(.60),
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
                  color: context.statusColor.success.withColorOpacity(.10),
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
            "Fresh haircut tailored to your preferred length\n and style.",
            textAlign: TextAlign.left,
            style: context.textTheme.labelSmall?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w400,
            ),
          ),
          Gap(Spacing.small),
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  vertical: 2,
                  horizontal: Spacing.small,
                ),
                decoration: BoxDecoration(
                  color: context.colorScheme.surface,
                  borderRadius: ShapeBorderRadius.large,
                ),
                child: Text(
                  "Hair",
                  style: context.textTheme.labelSmall?.copyWith(
                    color: context.colorScheme.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Gap(Spacing.small),
              SizedBox(
                height: Spacing.medium,
                child: VerticalDivider(color: context.colorScheme.outline),
              ),
              Gap(Spacing.small),
              Text(
                "60 min · AED 30",
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          Gap(Spacing.normal),
          Divider(color: context.colorScheme.outline),
          Gap(Spacing.normal),
          Row(
            children: [
              Expanded(
                child: _SalonActions(
                  title: "Edit",
                  icon: Assets.icons.salonFlow.salonServices.icPencil.svg(),
                  onTap: () {_EditServiceBottomSheet.show(context: context);},
                ),
              ),
              Gap(Spacing.medium),
              Expanded(
                child: _SalonActions(
                  title: "Disable",
                  icon: Assets.icons.auth.icVisibilityOff.svg(
                    height: 16,
                    color: context.colorScheme.secondaryContainer,
                  ),
                  onTap: () {_DisableBottomSheet.show(context: context);},
                ),
              ),
              Gap(Spacing.medium),
              Expanded(
                child: _SalonActions(
                  title: "Delete",
                  icon: Assets.icons.salonFlow.salonServices.icDelete.svg(),
                  onTap: () {_DeleteBottomSheet.show(context: context);},
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
