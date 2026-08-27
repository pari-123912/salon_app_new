part of 'forgot_password.dart';

final class ForgotPasswordProvider extends BaseProvider {
  final LoadingDialogHandler loadingDialogHandler;

  ForgotPasswordProvider({required super.context, required this.loadingDialogHandler});

  final emailController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  Future<void> sendOtp() async {
    if (formKey.currentState?.validate() ?? false) {
      loadingDialogHandler.startLoading();
      await Future.delayed(2.seconds);
      loadingDialogHandler.stopLoading();
      context.navigator.pushNamed(
        VerifyOtpScreen.routeName,
        arguments: VerifyOtpScreenArgs(email: emailController.text.trim(), otpType: OtpType.forgotPassword),
      );
    }
  }
}
