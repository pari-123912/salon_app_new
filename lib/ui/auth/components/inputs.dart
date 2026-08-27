import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:salon_booking_app/components/app_input_field.dart';
import 'package:salon_booking_app/generated/assets.gen.dart';
import 'package:salon_booking_app/resources/resources.dart';
import 'package:salon_booking_app/utils/app_constants.dart';
import 'package:salon_booking_app/utils/common_button.dart';

class PasswordField extends StatelessWidget {
  final TextEditingController passController;
  final String? labelText;
  final String? hintText;
  final bool isObscurePassword;
  final Function() toggleObscurePassword;
  final String? Function(String? value)? validator;
  final TextInputAction? textInputAction;
  final void Function(String value)? onChanged;

  const PasswordField({
    super.key,
    required this.passController,
    this.labelText,
    this.hintText,
    required this.isObscurePassword,
    required this.toggleObscurePassword,
    this.validator,
    this.textInputAction,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return AppInputField(
      labelText: labelText ?? "Password",
      controller: passController,
      hintText: hintText ?? "Enter Your Password",
      obscureText: isObscurePassword,
      textInputAction: textInputAction ?? TextInputAction.done,
      onChanged: onChanged,
      keyboardType: TextInputType.visiblePassword,
      validator: validator,
      inputFormatters: [FilteringTextInputFormatter.deny(AppConstants.spaceRegex)],
      prefixIcon: Padding(
        padding: const EdgeInsets.only(left: Spacing.medium),
        child: Assets.icons.auth.icPassword.svg(),
      ),
      prefixIconConstraints: BoxConstraints(maxHeight: Spacing.normal),
      suffixIconConstraints: BoxConstraints(maxHeight: Spacing.normal),
      suffix: CommonButton.cupertino(
        padding: EdgeInsets.only(right: Spacing.normal),
        onTap: toggleObscurePassword,
        child: isObscurePassword
            ? Assets.icons.auth.icVisibilityOff.svg(height: Spacing.normal)
            : Assets.icons.auth.icVisibility.svg(height: Spacing.normal),
      ),
    );
  }
}

class EmailField extends StatelessWidget {
  final TextEditingController emailController;
  final bool? hidePrefixIcon;
  final bool? readOnly;
  final TextStyle? style;
  final String? labelText;
  final bool isEnabled;
  final void Function(String value)? onChanged;
  final bool autofocus;
  final Color? filledColor;

  const EmailField({
    super.key,
    required this.emailController,
    this.hidePrefixIcon,
    this.readOnly,
    this.style,
    this.isEnabled = true,
    this.onChanged,
    this.autofocus = true,
    this.filledColor,
    this.labelText,
  });

  @override
  Widget build(BuildContext context) {
    return AppInputField(
      labelText: labelText ?? "Email",
      controller: emailController,
      style: style,
      readOnly: readOnly,
      enabled: isEnabled,
      fillColor: filledColor,
      onChanged: onChanged,
      autofocus: autofocus,
      keyboardType: TextInputType.emailAddress,
      hintText: "Enter Your Email",
      prefixIconConstraints: BoxConstraints(maxHeight: Spacing.normal),
      prefixIcon: SizedBox(
        child: Padding(
          padding: const EdgeInsets.only(left: Spacing.medium),
          child: Assets.icons.auth.icEmail.svg(height: Spacing.normal,width: Spacing.normal,fit: BoxFit.cover),
        ),
      ),
      validator: (value) {
        if (value != null) {
          if (value.isEmpty) {
            return "Please enter your email address";
          } else if (!AppConstants.emailRegExp.hasMatch(value)) {
            return "Please enter a valid email address";
          }
        }
        return null;
      },
    );
  }
}
