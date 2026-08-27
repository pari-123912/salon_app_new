import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:salon_booking_app/core/core.dart';
import 'package:salon_booking_app/resources/resources.dart';
import 'package:salon_booking_app/utils/common_button.dart';

class HouseOfBeautyAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final Widget? titleWidget;
  final Widget? leading;
  final List<Widget>? actions;
  final Function()? onBack;
  final bool showBgColour;

  const HouseOfBeautyAppBar({
    super.key,
    this.titleWidget,
    this.leading,
    this.title,
    this.actions,
    this.onBack,
    this.showBgColour = false,
  });

  @override
  Size get preferredSize => Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: showBgColour ? context.colorScheme.onPrimary : null),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppBar(
            leading:
                leading ??
                (context.navigator.canPop()
                    ? CommonButton.cupertino(
                        onTap:
                            onBack ??
                            () {
                              context.navigator.pop();
                            },
                        child: Container(
                          margin: EdgeInsets.only(left: Spacing.medium),
                          padding: const EdgeInsets.all(Spacing.small),
                          decoration: BoxDecoration(
                            color: context.colorScheme.primaryContainer,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.chevron_left_rounded, size: Spacing.xLarge,fontWeight: FontWeight.w400,),
                        ),
                      )
                    : null),
            automaticallyImplyLeading: context.navigator.canPop(),
            centerTitle: true,
            title: (title!=null || titleWidget!=null)?
                titleWidget ??
                Text(
                  title ?? "",
                  style: context.textTheme.labelLarge?.copyWith(color: context.colorScheme.onPrimaryContainer),
                ):null,
            actions: actions,
          ),
          if (showBgColour) ...[Gap(Spacing.xSmall)],
        ],
      ),
    );
  }
}
