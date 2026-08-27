part of '../dashboard.dart';
class DashboardNavItem extends StatelessWidget {
  final int index;
  final int currentIndex;
  final Widget icon;
  final String title;
  final VoidCallback onTap;

  const DashboardNavItem({
    super.key,
    required this.index,
    required this.currentIndex,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = currentIndex == index;

    return Expanded(
      child: CommonButton.cupertino(
        onTap: onTap,
        child: SizedBox(
          height: 72,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              icon,
              Gap(Spacing.xSmall),
              Text(
                title,
                style: context.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w500,fontFamily: FontFamily.figtree,
                  color: isSelected
                      ? context.colorScheme.primary
                      : context.colorScheme.surfaceContainerHigh,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
