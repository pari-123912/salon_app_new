part of '../sign_up.dart';


class _AuthInput extends StatelessWidget {
  const _AuthInput({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<SignUpProvider>();
    final isPasswordObSecure = context.select<SignUpProvider, bool>((value) => value.isPasswordObSecure);
    final isConfirmPasswordObSecure = context.select<SignUpProvider, bool>((value) => value.isConfirmPasswordObSecure);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        EmailField(emailController: provider.emailController),
        Gap(Spacing.normal),
        PasswordField(
          passController: provider.passwordController,
          isObscurePassword: isPasswordObSecure,
          onChanged: (value) {
            provider.validatePassword(value);
          },
          toggleObscurePassword: () => provider.toggleObSecure(),
        ),
        Gap(Spacing.small),
        PasswordValidationText(
          controller: provider.passwordController,
          includeSpacialCharacter: provider.includeSpacialCharacter,
          includeMinLength: provider.includeMinLength,
          includeNumber: provider.includeNumber,
          includeUppercase: provider.includeUppercase,
          includeLowercase: provider.includeLowercase,
        ),
        Gap(Spacing.normal),
        PasswordField(
          labelText: "Confirm Password",
          passController: provider.confirmPasswordController,
          isObscurePassword: isConfirmPasswordObSecure,
          toggleObscurePassword: () => provider.toggleConfirmObSecure(),
          validator: (value) {
            if (value != null) {
              if (provider.passwordController.text != value) {
                return "Confirm Password does not match with password";
              }
            }
            return null;
          },
        ),
      ],
    );
  }
}
