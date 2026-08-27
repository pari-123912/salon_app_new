part of 'reset_password.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  static const String routeName = "/reset_password";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ResetPasswordProvider(
        context: context,
        loadingDialogHandler: LoadingDialogHandler(context: context),
      ),
      child: ResetPasswordScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(appBar: HouseOfBeautyAppBar(),body: _Body());
  }
}

class _Body extends StatelessWidget {
  const _Body();

  @override
  Widget build(BuildContext context) {
    final provider = context.read<ResetPasswordProvider>();
    final isPasswordObSecure = context.select<ResetPasswordProvider, bool>((value) => value.isPasswordObSecure);
    final isConfirmPasswordObSecure = context.select<ResetPasswordProvider, bool>((value) => value.isConfirmPasswordObSecure);
    return SingleChildScrollView(
      padding:
      EdgeInsets.symmetric(vertical: Spacing.xLarge, horizontal: Spacing.normal) +
          EdgeInsets.only(bottom: context.padding.bottom + context.viewInsets.bottom),
      child: Form(
        key: provider.formKey,
        child: Column(
          children: [
            Align(
              alignment: AlignmentGeometry.topLeft,
              child: Header(title: "Reset Password", subTitle: "Create a new password for your account."),
            ),
            Gap(48),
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
            Gap(Spacing.xLarge),
            FilledButton(
              style: FilledButton.styleFrom(fixedSize: Size(context.width, 48)),
              onPressed: () {
                  provider.onResetPassword();
              },
              child: Text(
                'Reset Password',
                textAlign: TextAlign.center,
                style: context.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: 18,
                  color: context.colorScheme.onPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
