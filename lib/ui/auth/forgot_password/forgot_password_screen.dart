part of 'forgot_password.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  static const String routeName = "/forgot_password";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ForgotPasswordProvider(
        context: context,
        loadingDialogHandler: LoadingDialogHandler(context: context),
      ),
      child: ForgotPasswordScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(appBar: HouseOfBeautyAppBar(), body: _Body());
  }
}

class _Body extends StatelessWidget {
  const _Body();

  @override
  Widget build(BuildContext context) {
    final provider = context.read<ForgotPasswordProvider>();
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
              child: Header(title: "Forgot Password", subTitle: "Enter your email address to reset your password."),
            ),
            Gap(48),
            EmailField(emailController: provider.emailController),
            Gap(Spacing.xLarge),
            FilledButton(
              style: FilledButton.styleFrom(fixedSize: Size(context.width, 48)),
              onPressed: () {
                provider.sendOtp();
              },
              child: Text(
                'Send OTP',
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
