part of 'sign_up.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  static const String routeName = "/sign_up";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => SignUpProvider(context: context),
      child: SignUpScreen(),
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
    final provider = context.read<SignUpProvider>();
    final isTermsAccepted = context.select<SignUpProvider, bool>((value) => value.isTermsAccepted);
    return Padding(
      padding:
          EdgeInsets.symmetric(horizontal: Spacing.normal, vertical: Spacing.large) +
          EdgeInsets.only(top: context.padding.top +Spacing.normal),
      child: Form(
        key: provider.formKey,
        child: Column(
          children: [
            Header(title: "Create Account", subTitle: "Sign up to book salon services at your preferred location."),
            Gap(Spacing.large),
            Expanded(
              child: Form(
                child: SingleChildScrollView(
                  padding: EdgeInsets.only(bottom: context.padding.bottom+context.viewInsets.bottom),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _AuthInput(),
                      Gap(Spacing.normal),
                      Row(
                        children: [
                          Checkbox(
                            value: isTermsAccepted,
                            onChanged: (value) => provider.toggleTermsAccepted(),
                            shape: RoundedRectangleBorder(
                              side: BorderSide(color: context.colorScheme.primary),
                              borderRadius: ShapeBorderRadius.xSmall,
                            ),
                            side: BorderSide(color: context.colorScheme.primary),
                          ),
                          RichText(
                            text: TextSpan(
                              style: context.textTheme.labelSmall,
                              text: "I accept the ",
                              children: [
                                TextSpan(
                                  text: "Terms fo use",
                                  style: context.textTheme.labelSmall?.copyWith(color: context.colorScheme.primary),
                                ),
                                TextSpan(text: " & ", style: context.textTheme.labelSmall),
                                TextSpan(
                                  text: "Privacy Policy",
                                  style: context.textTheme.labelSmall?.copyWith(color: context.colorScheme.primary),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Gap(Spacing.xxxLarge),
                      FilledButton(
                        style: FilledButton.styleFrom(fixedSize: Size(context.width, 48)),
                        onPressed: () {
                          provider.onSignUp();
                        },
                        child: Text(
                          'Sign Up',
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
                            text: "Already have an account? ",
                            children: [
                              TextSpan(
                                text: "Sign In",
                                style: context.textTheme.labelSmall?.copyWith(color: context.colorScheme.primary),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    context.navigator.pushNamedAndRemoveUntil(SignInScreen.routeName, (route) => false);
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
      ),
    );
  }
}
