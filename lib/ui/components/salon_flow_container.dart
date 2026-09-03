import 'package:flutter/cupertino.dart';
import 'package:salon_booking_app/core/core.dart';
import 'package:salon_booking_app/resources/resources.dart';

class SalonFlowContainer extends StatelessWidget {
  final Widget child;

  const SalonFlowContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: Spacing.normal),
      padding: EdgeInsets.all(Spacing.normal),
      decoration: BoxDecoration(
        color: context.colorScheme.primaryContainer,
        borderRadius: ShapeBorderRadius.normal,
        boxShadow: [
          BoxShadow(
            offset: Offset(0, 1),
            blurRadius: Spacing.medium,
            spreadRadius: 0,
            color: context.colorScheme.shadow.withColorOpacity(.12),
          ),
          BoxShadow(
            offset: Offset(0, 1),
            blurRadius: Spacing.medium,
            spreadRadius: -5,
            color: context.colorScheme.primaryContainer.withColorOpacity(.60),
          ),
        ],
      ),
      child: child,
    );
  }
}
