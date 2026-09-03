part of '../booking_detail.dart';

class _RejectBottomSheet extends StatelessWidget {
  const _RejectBottomSheet();

  static Future<T?> show<T>({required BuildContext context}) {
    return showAppModal<T>(
      context: context,
      builder: (context) {
        return ChangeNotifierProvider(
          create: (context) => RejectBottomSheetProvider(context: context),
          child:  _RejectBottomSheet(),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: context.viewInsets,
      child: Container(
        width: context.width,
        decoration: BoxDecoration(
          color: context.colorScheme.inverseSurface,
          borderRadius: BorderRadius.only(
            topLeft: RadiusValues.large,
            topRight: RadiusValues.large,
          ),
          boxShadow: [
            BoxShadow(
              offset:  Offset(2, 4),
              blurRadius: Spacing.normal,
              spreadRadius: 0,
              color: context.colorScheme.shadow.withColorOpacity(.14),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding:
              EdgeInsets.symmetric(horizontal: Spacing.normal) +
                  EdgeInsets.only(top: Spacing.large),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      "Reject Booking",
                      style: context.textTheme.headlineSmall?.copyWith(
                        color: context.colorScheme.onSurface,
                        fontWeight: FontWeight.w700,
                        fontFamily: FontFamily.serifPro,
                      ),
                    ),
                  ),
                  CommonButton.cupertino(
                    onTap: context.navigator.pop,
                    child: Icon(
                      Icons.close,
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),

            Gap(Spacing.normal),

            SalonFlowContainer(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  NetworkImageBuilder(
                    imageUrl:
                    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRD4Yi-_5SKn657DiMfnKaX2JQFq_XQOvcVjvs5OBebaQ&s=10',
                    height: 36,
                    width: 36,
                    shape: BoxShape.circle,
                    boxFit: BoxFit.cover,
                  ),

                  Gap(Spacing.medium),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Sarah Al-Otaibi',
                          textAlign: TextAlign.left,
                          style: context.textTheme.titleMedium?.copyWith(
                            color: context.colorScheme.onSurface,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          "Silk press & trim · 90 min",
                          style: context.textTheme.labelSmall?.copyWith(
                            color: context.colorScheme.primary,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Bookings.paid.status(context),
                ],
              ),
            ),

            Gap(Spacing.medium),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: Spacing.normal),
              child: Text(
                "Optional Rejection Reason.",
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),

            Gap(Spacing.medium),

             _OptionalRejection(),

            Gap(Spacing.large),

            Container(
              padding: EdgeInsets.all(Spacing.normal),
              decoration: BoxDecoration(
                color: context.colorScheme.primaryContainer,
              ),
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
                        "Keep Booking",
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
                      style: FilledButton.styleFrom(
                        fixedSize: Size(context.width, 48),
                      ),
                      onPressed: () {
                        final provider = context
                            .read<RejectBottomSheetProvider>();

                        context.navigator.pop(provider.selectedReason);
                      },
                      child: Text(
                        "Reject Booking",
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
            ),
          ],
        ),
      ),
    );
  }
}



final class RejectBottomSheetProvider extends BaseProvider {
  RejectBottomSheetProvider({required super.context});

  RejectBooking? selectedReason;

  void selectReason(RejectBooking reason) {
    selectedReason = reason;
    notifyListeners();
  }
}
