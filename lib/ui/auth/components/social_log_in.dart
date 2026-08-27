import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:salon_booking_app/core/core.dart';
import 'package:salon_booking_app/generated/assets.gen.dart';
import 'package:salon_booking_app/resources/resources.dart';
import 'package:salon_booking_app/utils/common_button.dart';

class SocialLogInButtons extends StatelessWidget {
  final VoidCallback onGoogleSignIn;
  final VoidCallback onAppleSignIn;

  const SocialLogInButtons({super.key, required this.onGoogleSignIn, required this.onAppleSignIn});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _SocialButton(icon: Assets.icons.auth.icGoogle.path, onTap: () {}),
        if (Platform.isIOS) _SocialButton(icon: Assets.icons.auth.icApple.path, onTap: () {}),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  final String icon;
  final Color? iconColor;
  final VoidCallback? onTap;

  const _SocialButton({super.key, required this.icon, this.iconColor, this.onTap});

  @override
  Widget build(BuildContext context) {
    return CommonButton.cupertino(
      onTap: onTap,
      child: Container(
        height: 68,
        width: 100,
        decoration: BoxDecoration(
          borderRadius: ShapeBorderRadius.medium,
          color: context.colorScheme.primaryContainer,
          border: .all(color: context.colorScheme.outlineVariant),
        ),
        alignment: Alignment.center,
        child: SvgPicture.asset(
          icon,
          height: Spacing.xLarge,
          colorFilter: iconColor != null ? .mode(iconColor!, .srcIn) : null,
        ),
      ),
    );
  }
}
