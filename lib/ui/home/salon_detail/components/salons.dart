part of '../salon_detail.dart';

class _Salons extends StatelessWidget {
  const _Salons({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(Spacing.normal),
      child: Column(
        children: [_SalonService(), Gap(Spacing.xxLarge), _ReviewList()],
      ),
    );
  }
}
