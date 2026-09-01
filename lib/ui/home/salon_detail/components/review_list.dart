part of '../salon_detail.dart';

class _ReviewList extends StatelessWidget {
  const _ReviewList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Spacing.small),
          child: TitleRow(
            title: "All Reviews (14)",
            textStyle: context.textTheme.bodyLarge?.copyWith(
              color: context.colorScheme.onSurface,
              fontWeight: FontWeight.w700,
            ),
            trailingWidget: Text(
              "View All",
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.primary,
                fontWeight: FontWeight.w600,
                decorationColor: context.colorScheme.primary,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ),
        Gap(Spacing.medium),
        ListView.separated(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          itemBuilder: (context, index) {
            return _ReviewsCard();
          },
          separatorBuilder: (context, index) {
            return Gap(Spacing.small);
          },
          itemCount: 3,
        ),
      ],
    );
  }
}
