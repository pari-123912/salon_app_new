part of '../create_service.dart';

class _BottomNavigationBar extends StatelessWidget {
  const _BottomNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<CreateServiceProvider>();

    return Container(
      padding:
          EdgeInsets.all(Spacing.normal) +EdgeInsets.only(bottom: context.padding.bottom),
      decoration: BoxDecoration(color: context.colorScheme.primaryContainer),
      child: FilledButton(
        style: FilledButton.styleFrom(fixedSize: Size(context.width, 48)),
        onPressed: () {
          provider.navigate();
        },
        child: Text(
          "Save Changes ",
          style: context.textTheme.titleLarge?.copyWith(
              color: context.colorScheme.onPrimary,
              fontWeight: FontWeight.w500,
              fontFamily: FontFamily.figtree
          ),
        ),
      ),
    );
  }
}
