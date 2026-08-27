part of 'sign_in.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  static const String routeName = '/sign-in';

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => SignInProvider(context: context),
      child: SignInScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(body: _Body());
  }
}

class _Body extends StatelessWidget {
  const _Body();

  @override
  Widget build(BuildContext context) {
    final provider = context.read<SignInProvider>();
    final isObscurePassword = context.select<SignInProvider, bool>((value) => value.isPasswordObSecure);
    return Padding(
      padding:
          EdgeInsets.only(top: context.padding.top + Spacing.normal) + EdgeInsets.symmetric(horizontal: Spacing.normal),
      child: Column(
        children: [
          Align(
            alignment: AlignmentGeometry.topLeft,
            child: Header(title: "Welcome Back", subTitle: "Sign in to manage your saloon bookings"),
          ),
          Gap(Spacing.large),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.only(bottom: context.padding.bottom + context.viewInsets.bottom),
              child: Form(
                key: provider.formKey,
                child: Column(
                  children: [
                    EmailField(emailController: provider.emailController),
                    Gap(Spacing.normal),
                    PasswordField(
                      passController: provider.passwordController,
                      isObscurePassword: isObscurePassword,
                      toggleObscurePassword: () => provider.toggleConfirmObSecure(),
                      validator: (value) {
                        if (value != null) {
                          if (value.isEmpty) {
                            return "Please Enter Password";
                          } else if (!AppConstants.passwordRegex.hasMatch(value)) {
                            return "Password must be at least 8 characters and contain an uppercase letter, a lowercase letter, a number, and a special character.";
                          }
                        }
                        return null;
                      },
                    ),
                    Align(
                      alignment: Alignment.topRight,
                      child: TextButton(
                        onPressed: () {
                          context.navigator.pushNamed(ForgotPasswordScreen.routeName);
                        },
                        child: Text(
                          "Forgot Password?",
                          style: context.textTheme.bodySmall,
                        ),
                      ),
                    ),
                    FilledButton(
                      style: FilledButton.styleFrom(fixedSize: Size(context.width, 48)),
                      onPressed: () {
                        provider.onSignIn();
                      },
                      child: Text(
                        'Sign In',
                        textAlign: TextAlign.center,
                        style: context.textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w500,
                          fontSize: 18,
                          color: context.colorScheme.onPrimary,
                        ),
                      ),
                    ),
                    Gap(Spacing.xLarge),
                    OrDivider(),
                    Gap(Spacing.xLarge),
                    SocialLogInButtons(
                      onGoogleSignIn: () {
                        provider.onGoogleSignIn();
                      },
                      onAppleSignIn: () {
                        provider.onAppleSignIn();
                      },
                    ),
                    Gap(Spacing.large),
                    Align(
                      alignment: AlignmentGeometry.center,
                      child: RichText(
                        text: TextSpan(
                          style: context.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w400,
                            color: context.colorScheme.onSurfaceVariant,
                          ),
                          text: "Dont have an account? ",
                          children: [
                            TextSpan(
                              text: "Sign Up",
                              style: context.textTheme.labelSmall?.copyWith(color: context.colorScheme.primary),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  context.navigator.pushNamedAndRemoveUntil(SignUpScreen.routeName, (route) => false);
                                },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
