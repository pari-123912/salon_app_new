part of '../booking_detail.dart';

class _BottomSheet extends StatelessWidget {
  final bool isAcceptBooking;

  const _BottomSheet({super.key, required this.isAcceptBooking});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: context.padding.bottom),
      padding: EdgeInsets.all(Spacing.normal),
      decoration: BoxDecoration(color: context.colorScheme.primaryContainer),
      child: Builder(
        builder: (context) {
          if (isAcceptBooking == false) {
            return Row(
              children: [
                Expanded(
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      fixedSize: Size(context.width, 48),
                      backgroundColor: Colors.transparent,
                      side: BorderSide(color: context.colorScheme.primary),
                    ),
                    onPressed: () {
                      _RejectBottomSheet.show(context: context);
                    },
                    child: Text(
                      "Reject",
                      style: context.textTheme.titleLarge?.copyWith(
                        color: context.colorScheme.primary,
                        fontWeight: FontWeight.w500,
                        fontFamily: FontFamily.figtree,
                      ),
                    ),
                  ),
                ),
                Gap(Spacing.small),
                Expanded(
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      fixedSize: Size(context.width, 48),
                    ),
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
            );
          }
          return FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Colors.transparent,
              side: BorderSide(color: context.colorScheme.primary),
            ),
            onPressed: () {},
            child: Text(
              "Cancel Booking",
              style: context.textTheme.titleLarge?.copyWith(
                color: context.colorScheme.primary,
                fontWeight: FontWeight.w500,
                fontFamily: FontFamily.figtree,
              ),
            ),
          );
        },
      ),
    );
  }
}
