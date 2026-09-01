import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';
import 'package:salon_booking_app/core/core.dart';
import 'package:salon_booking_app/generated/assets.gen.dart';
import 'package:salon_booking_app/generated/fonts.gen.dart';
import 'package:salon_booking_app/resources/resources.dart';
import 'package:salon_booking_app/ui/discover/discover.dart';
import 'package:salon_booking_app/ui/home/home/home.dart';
import 'package:salon_booking_app/utils/common_button.dart';
class DashboardNavItem extends StatelessWidget {
  final int index;
  final int currentIndex;
  final Widget icon;
  final String title;
  final VoidCallback onTap;

  const DashboardNavItem({
    super.key,
    required this.index,
    required this.currentIndex,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = currentIndex == index;

    return Expanded(
      child: CommonButton.cupertino(
        onTap: onTap,
        child: SizedBox(
          height: 72,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              icon,
              Gap(Spacing.xSmall),
              Text(
                title,
                style: context.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w500,fontFamily: FontFamily.figtree,
                  color: isSelected
                      ? context.colorScheme.primary
                      : context.colorScheme.surfaceContainerHigh,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
