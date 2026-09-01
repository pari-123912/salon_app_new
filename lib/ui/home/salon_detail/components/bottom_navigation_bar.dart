part of '../salon_detail.dart';

class _BottomNavigationBar extends StatelessWidget {
  const _BottomNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.colorScheme.primaryContainer,
      padding:
          EdgeInsets.all(Spacing.normal) +
          EdgeInsets.only(bottom: context.padding.bottom + Spacing.normal),
      child: FilledButton(
        style: FilledButton.styleFrom(fixedSize: Size.fromHeight(48)),
        onPressed: () {},
        child: Text(
          "Book Now",
          style: context.textTheme.titleLarge?.copyWith(
            color: context.colorScheme.onPrimary,
            fontWeight: FontWeight.w500,
            fontFamily: FontFamily.figtree,
          ),
        ),
      ),
    );
  }
}
