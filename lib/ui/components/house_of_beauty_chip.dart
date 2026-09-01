import 'package:flutter/cupertino.dart';
import 'package:salon_booking_app/core/core.dart';
import 'package:salon_booking_app/resources/resources.dart';
import 'package:salon_booking_app/utils/common_button.dart';

class HouseOfBeautyChip extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  const HouseOfBeautyChip({
    super.key,
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return CommonButton.cupertino(
      padding: EdgeInsets.zero,
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: Spacing.large,
          vertical: Spacing.small,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? context.colorScheme.primary
              : context.colorScheme.primary.withColorOpacity(.10),
          borderRadius: ShapeBorderRadius.small,
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: context.textTheme.bodyMedium?.copyWith(
            color: isSelected
                ? context.colorScheme.onPrimary
                : context.colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}