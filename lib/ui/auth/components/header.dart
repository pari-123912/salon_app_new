import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:salon_booking_app/core/core.dart';
import 'package:salon_booking_app/resources/resources.dart';

class Header extends StatelessWidget {
  final String title;
  final String? subTitle;

  const Header({super.key, required this.title, this.subTitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: context.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w600)),
        if (subTitle != null) ...[
          Gap(Spacing.small),
          Text(subTitle!, style: context.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w400,color: context.colorScheme.onSurfaceVariant)),
        ],
      ],
    );
  }
}
