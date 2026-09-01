part of '../working_hours.dart';

class _WorkingDaysCell extends StatelessWidget {
  final String title;
  final String workingHours;
  final bool isLast;

  const _WorkingDaysCell({
    super.key,
    required this.title,
    required this.workingHours,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: Spacing.small),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.onSurface,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.all(Spacing.small),
                decoration: BoxDecoration(
                  border: Border.all(color: context.colorScheme.outline),
                  borderRadius: ShapeBorderRadius.small,
                ),
                child: Text(
                  workingHours,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (!isLast) Divider(color: context.colorScheme.outline),
      ],
    );
  }
}
