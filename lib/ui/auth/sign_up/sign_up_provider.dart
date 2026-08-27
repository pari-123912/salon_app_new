part of 'sign_up.dart';

final class SignUpProvider extends AuthProvider {
  SignUpProvider({required super.context});

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final ValueNotifier<bool> includeSpacialCharacter = ValueNotifier(false);
  final ValueNotifier<bool> includeMinLength = ValueNotifier(false);
  final ValueNotifier<bool> includeNumber = ValueNotifier(false);
  final ValueNotifier<bool> includeUppercase = ValueNotifier(false);
  final ValueNotifier<bool> includeLowercase = ValueNotifier(false);

  bool isPasswordObSecure = false;
  bool isConfirmPasswordObSecure = false;
  bool isTermsAccepted = false;

  @override
  void initState() {
    super.initState();
  }

  void validatePassword(String text) {
    includeSpacialCharacter.value = RegExp(r'[^A-Za-z0-9]').hasMatch(text);
    includeMinLength.value = text.length >= 8;
    includeNumber.value = RegExp(r'\d').hasMatch(text);
    includeUppercase.value = RegExp(r'[A-Z]').hasMatch(text);
    includeLowercase.value = RegExp(r'[a-z]').hasMatch(text);
  }

  void toggleObSecure() {
    isPasswordObSecure = !isPasswordObSecure;
    notifyListeners();
  }

  void toggleConfirmObSecure() {
    isConfirmPasswordObSecure = !isConfirmPasswordObSecure;
    notifyListeners();
  }

  void toggleTermsAccepted() {
    isTermsAccepted = !isTermsAccepted;
    notifyListeners();
  }

  bool get isPasswordValid {
    return includeSpacialCharacter.value &&
        includeMinLength.value &&
        includeNumber.value &&
        includeUppercase.value &&
        includeLowercase.value;
  }

  @override
  void onSignUp() {
    if ((formKey.currentState?.validate() ?? false) && isPasswordValid && isTermsAccepted) {
      super.onSignUp();
      context.navigator.pushNamed(
        VerifyOtpScreen.routeName,
        arguments: VerifyOtpScreenArgs(email: emailController.text.trim(),otpType: OtpType.verifyEmail),
      );
    } else if (!isTermsAccepted) {
      context.showErrorMessage(title: "Please accept terms and conditions");
    }
  }
}
