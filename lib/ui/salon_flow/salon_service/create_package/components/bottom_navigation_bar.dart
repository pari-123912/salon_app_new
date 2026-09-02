part of '../create_package.dart';

class _BottomNavigationBar extends StatelessWidget {
  const _BottomNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<CreatePackageProvider>();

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
              onPressed: () {
                context.navigator.pop();
              },
              child: Text(
                "Cancel",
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
              style: FilledButton.styleFrom(fixedSize: Size(context.width, 48)),
              onPressed: () {
                provider.navigate();
              },
              child: Text(
                "Create Package",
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
