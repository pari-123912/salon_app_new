import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:salon_booking_app/core/core.dart';
import 'package:salon_booking_app/resources/resources.dart';

import 'package:salon_booking_app/utils/common_button.dart';

class ServiceCategoryCell extends StatelessWidget {
  final bool isSelected;
  final Widget icon;
  final String title;
  final VoidCallback? onTap;

  const ServiceCategoryCell({
    super.key,
    this.isSelected = false,
    required this.icon,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return CommonButton.cupertino(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            margin: EdgeInsets.symmetric(horizontal: Spacing.small),
            height: 72,
            width: 72,
            padding: EdgeInsets.all(Spacing.large),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected
                  ? context.colorScheme.primary
                  : context.colorScheme.primaryContainer,
            ),
            child: icon,
          ),
          Gap(Spacing.small),
          Text(
            title,
            style: context.textTheme.bodyMedium?.copyWith(
              color: isSelected
                  ? context.colorScheme.primary
                  : context.colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
