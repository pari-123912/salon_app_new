part of '../salon_home.dart';

class _Appointment extends StatelessWidget {
  const _Appointment({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TitleRow(
          title: "Upcoming Appointments",
          trailingWidget: Text(
            "View All",
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colorScheme.primary,
              decoration: TextDecoration.underline,
              decorationColor: context.colorScheme.primary,
            ),
          ),
        ),
        Gap(Spacing.medium),
        ListView.separated(
          padding: EdgeInsets.zero,
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemBuilder: (context, index) {
            return _AppointmentCell();
          },
          separatorBuilder: (context, index) {
            return Gap(Spacing.medium);
          },
          itemCount: 2,
        ),
      ],
    );
  }
}
