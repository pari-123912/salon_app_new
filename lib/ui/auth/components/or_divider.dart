import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:salon_booking_app/core/core.dart';
import 'package:salon_booking_app/resources/resources.dart';
import 'package:salon_booking_app/utils/common_button.dart';

class OrDivider extends StatelessWidget {
  const OrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: .symmetric(horizontal: Spacing.xxLarge),
      child: Row(
        spacing: Spacing.normal,
        mainAxisAlignment: .center,
        children: [
          Expanded(child: Divider(color: context.colorScheme.primary)),
          Text(
            "Or",
            style: context.textTheme.bodyMedium?.copyWith(fontWeight: .w400, color: context.colorScheme.surfaceContainerHigh),
          ),
          Expanded(child: Divider(color: context.colorScheme.primary)),
        ],
      ),
    );
  }
}


