part of '../salon_bookings.dart';

class _BottomSheetActionRow extends StatelessWidget {
  const _BottomSheetActionRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Spacing.normal),
      decoration: BoxDecoration(color: context.colorScheme.primaryContainer),
      child: Row(
        children: [
          Expanded(
            child: FilledButton(
              style: FilledButton.styleFrom(
                fixedSize: Size(context.width, 48),
                backgroundColor: Colors.transparent,
                side: BorderSide(color: context.colorScheme.outline),
              ),
              onPressed: () {
                context.navigator.pop();
              },
              child: Text(
                "Reject",
                style: context.textTheme.titleLarge?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w500,
                  fontFamily: FontFamily.figtree,
                ),
              ),
            ),
          ),
          Gap(Spacing.small),
          Expanded(
            child: FilledButton(
              style: FilledButton.styleFrom(fixedSize: Size(context.width, 48)),
              onPressed: () {
                context.navigator.pop();
              },
              child: Text(
                "Accept Booking",
                style: context.textTheme.titleLarge?.copyWith(
                  color: context.colorScheme.onPrimary,
                  fontWeight: FontWeight.w500,
                  fontFamily: FontFamily.figtree,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
