part of '../salon_services.dart';
class _Services extends StatelessWidget {
  const _Services({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding:  EdgeInsets.only(
          bottom: context.padding.bottom+Spacing.large
      ),
      itemBuilder: (context, index) {
        return _ServiceCell();
      },
      separatorBuilder: (context, index) {
        return Gap(Spacing.medium);
      },
      itemCount: 5,
    );
  }
}
