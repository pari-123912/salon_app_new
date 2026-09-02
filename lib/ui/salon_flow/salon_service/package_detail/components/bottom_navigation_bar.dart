part of '../package_detail.dart';

class _BottomNavigationBar extends StatelessWidget {
  const _BottomNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
      EdgeInsets.all(Spacing.normal) +
          EdgeInsets.only(bottom: context.padding.bottom),
      decoration: BoxDecoration(color: context.colorScheme.primaryContainer),
      child: Row(
        children: [
          Expanded(
            child: FilledButton(
              style: FilledButton.styleFrom(
                fixedSize: Size(context.width, 48),
                backgroundColor: Colors.transparent,
                side: BorderSide(color: context.colorScheme.primary),
              ),
              onPressed: () {},
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Assets.icons.salonDetail.icShare.svg(),
                  Gap(Spacing.xSmall),
                  Text(
                    "Share",
                    style: context.textTheme.titleLarge?.copyWith(
                      color: context.colorScheme.primary,
                      fontWeight: FontWeight.w500,
                      fontFamily: FontFamily.figtree,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Gap(Spacing.small),
          Expanded(
            child: FilledButton(
              style: FilledButton.styleFrom(fixedSize: Size(context.width, 48)),
              onPressed: () {
                context.navigator.pop();
              },
              child: Text(
                "Edit Package",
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
    );
  }
}
