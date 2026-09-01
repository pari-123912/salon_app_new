import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:salon_booking_app/core/core.dart' show Ext;
import 'package:salon_booking_app/resources/resources.dart';


Future<T?> showAppModal<T>({
  required BuildContext context,
  required WidgetBuilder child,
  double? maxBottomHeight,
  bool barrierDismissible = true,
}) {
  final maxHeight = maxBottomHeight ??
      (context.height - kToolbarHeight - context.padding.top);


  return showModalBottomSheet<T>(
    context: context,
    backgroundColor: context.colorScheme.primaryContainer,
    isDismissible: barrierDismissible,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: false,
    builder: (_) =>
        PopScope(
          canPop: barrierDismissible,
          onPopInvokedWithResult: (didPop, result) {


          },
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: maxHeight),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Gap(Spacing.medium),
                  Container(
                    width: 56,
                    height: 4,
                    decoration: BoxDecoration(
                      color: context.colorScheme.secondary,
                      borderRadius: BorderRadius.circular(Spacing.large),
                    ),
                  ),
                  Gap(Spacing.normal),
                  child(context),
                  Gap(context.padding.bottom),
                ],
              ),
            ),
          ),
        ),
  );
}
