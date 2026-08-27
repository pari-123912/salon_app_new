part of '../home.dart';

class _TopRatedSalons extends StatelessWidget {
  const _TopRatedSalons({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return _TopRatedSalonCell();
      },
      separatorBuilder: (context, index) {
        return Gap(Spacing.medium);
      },
      itemCount: 2,
    );
  }
}

