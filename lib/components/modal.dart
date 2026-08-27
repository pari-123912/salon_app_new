import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:salon_booking_app/core/core.dart';
import 'package:salon_booking_app/resources/resources.dart';
import 'package:gap/gap.dart';

Future<T?> showAppModal<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  double? maxBottomHeight,
  bool barrierDismissible = true,
}) async {
  final maxHeight = maxBottomHeight ?? (context.height - kToolbarHeight - context.padding.top);
  return await showModalBottomSheet(
      context: context,
      backgroundColor: context.colorScheme.primaryContainer,
      builder: (context) => PopScope(
        canPop: barrierDismissible,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: maxHeight),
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
              builder(context),
              Gap(context.padding.bottom),
            ],
          ),
        ),
      ),
      isDismissible: barrierDismissible,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: false,
  );
}

Future<T> showAppDialog<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool barrierDismissible = true,
  Color? backgroundColor,
}) async {
  return await showDialog(
    context: context,
    builder: (context) => BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5, tileMode: TileMode.clamp),
      child: Dialog(
        insetPadding: EdgeInsets.symmetric(horizontal: Spacing.large),
        backgroundColor: Colors.transparent,

        child: PopScope(
          canPop: barrierDismissible,
          child: Container(
            decoration: BoxDecoration(
              color: backgroundColor??context.colorScheme.surfaceContainer,
              borderRadius: ShapeBorderRadius.normal,
              border: Border.all(color: context.colorScheme.outline,width: 2),
              boxShadow:backgroundColor == Colors.transparent?[]: [
                BoxShadow(
                  color: Colors.black.withColorOpacity(0.1),
                  blurRadius: 14,
                  offset: Offset(0, 0),
                ),
              ],
            ),
            child: builder(context),
          ),
        ),
      ),
    ),
  );

}
