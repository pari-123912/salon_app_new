part of '../salon_home.dart';
class _HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _HomeAppBar({super.key});

  @override
  Size get preferredSize => Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return CommonButton.cupertino(
      onTap: () {

        
      },
      child: HouseOfBeautyAppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: Spacing.normal),
            child: Badge.count(
              count: 3,
              backgroundColor: context.colorScheme.primary,
              textColor: context.colorScheme.onPrimary,
              child: Container(
                padding: EdgeInsets.all(Spacing.medium),

                decoration: BoxDecoration(
                  color: context.colorScheme.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Assets.icons.salonFlow.salonHome.icBell.svg(),
              ),
            ),
          ),
        ],
        titleWidget: Row(
          children: [
            NetworkImageBuilder(
              imageUrl:
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRD4Yi-_5SKn657DiMfnKaX2JQFq_XQOvcVjvs5OBebaQ&s=10",
              height: 52,
              width: 52,
              shape: BoxShape.circle,
              boxFit: BoxFit.cover,
            ),
            Gap(Spacing.small),
            Column(
              children: [
                Text(
                  "Welcome back, Manager",
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Gap(Spacing.xSmall),
                Text(
                  "Bella Home Salon",
                  style: context.textTheme.headlineSmall?.copyWith(
                    color: context.colorScheme.onSurface,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
