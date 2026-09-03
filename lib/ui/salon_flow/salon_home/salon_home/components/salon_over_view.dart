part of '../salon_home.dart';

class _SalonOverView extends StatelessWidget {
  const _SalonOverView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Spacing.medium),
      decoration: BoxDecoration(
        color: context.colorScheme.primaryContainer,
        borderRadius: ShapeBorderRadius.medium,
      ),
      child: Row(
        children: [
          _SalonOverViewCell(
            title: "14",
            subtitle: "Bookings",
          ),
          Gap(Spacing.small),
          _SalonOverViewCell(
            title: "AED 120.00",
            subtitle: "Revenue",
            onTap: () {
              context.navigator.pushNamed(
                SalonEarningsScreen.routeName,
              );
            },
          ),
          Gap(Spacing.small),
          _SalonOverViewCell(
            title: "5",
            subtitle: "In 7 Days",
            days: "In 7 Days",
          ),
        ],
      ),
    );
  }
}
