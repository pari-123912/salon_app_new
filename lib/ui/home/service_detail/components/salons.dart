part of '../service_detail.dart';

class _Salons extends StatelessWidget {
  const _Salons({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: 3,
      itemBuilder: (context, index) {
        return SalonsCard();
      },
      separatorBuilder: (context, index) {
        return Gap(Spacing.medium);
      },
    );
  }
}