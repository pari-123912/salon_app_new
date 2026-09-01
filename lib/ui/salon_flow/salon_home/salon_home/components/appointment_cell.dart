part of '../salon_home.dart';
class _AppointmentCell extends StatelessWidget {
  const _AppointmentCell({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Spacing.normal),
      decoration: BoxDecoration(
        color: context.colorScheme.primaryContainer,
        borderRadius: ShapeBorderRadius.normal,
        boxShadow: [
          BoxShadow(
            offset: Offset(0, 1),
            blurRadius: Spacing.small,
            spreadRadius: 0,
            color: context.colorScheme.shadow.withColorOpacity(.11),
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
        children: [
          Row(
            children: [
              NetworkImageBuilder(
                imageUrl:
                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRD4Yi-_5SKn657DiMfnKaX2JQFq_XQOvcVjvs5OBebaQ&s=10",
                height: 40,
                width: 40,
                shape: BoxShape.circle,
                boxFit: BoxFit.cover,
              ),
              Gap(Spacing.small),
              Expanded(
                child: Align(
                  alignment: AlignmentGeometry.centerLeft,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Sarah Al-Otaibi",
                        style: context.textTheme.titleSmall?.copyWith(
                          color: context.colorScheme.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Gap(2),
                      Text(
                        "Haircut & Blow Dry",
                        style: context.textTheme.labelSmall?.copyWith(
                          color: context.colorScheme.primary,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  vertical: Spacing.xSmall,
                  horizontal: Spacing.medium,
                ),
                decoration: BoxDecoration(
                  color: AppColors.confirmContainer.withColorOpacity(.10),
                  borderRadius: ShapeBorderRadius.large,
                ),
                child: Text(
                  "Confirmed",
                  style: context.textTheme.labelSmall?.copyWith(
                    color: AppColors.confirmContainer,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          Gap(Spacing.medium),
          Divider(color: context.colorScheme.surface),
          Gap(Spacing.medium),
          Row(
            children: [
              Assets.icons.salonFlow.salonHome.icWatch.svg(),
              Gap(Spacing.small),
              Expanded(
                child: Text(
                  "10:00 AM - Today",
                  textAlign: TextAlign.left,
                  style: context.textTheme.labelSmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              Text(
                "AED 120.00",
                style: context.textTheme.labelSmall?.copyWith(
                  color: context.colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
