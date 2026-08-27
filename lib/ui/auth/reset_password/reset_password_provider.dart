part of 'reset_password.dart';

final class ResetPasswordProvider extends BaseProvider {
  final LoadingDialogHandler loadingDialogHandler;

  ResetPasswordProvider({required super.context, required this.loadingDialogHandler});

  final formKey = GlobalKey<FormState>();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool isPasswordObSecure = false;

  bool isConfirmPasswordObSecure = false;

  final ValueNotifier<bool> includeSpacialCharacter = ValueNotifier(false);
  final ValueNotifier<bool> includeMinLength = ValueNotifier(false);
  final ValueNotifier<bool> includeNumber = ValueNotifier(false);
  final ValueNotifier<bool> includeUppercase = ValueNotifier(false);
  final ValueNotifier<bool> includeLowercase = ValueNotifier(false);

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

  bool get isPasswordValid {
    return includeSpacialCharacter.value &&
        includeMinLength.value &&
        includeNumber.value &&
        includeUppercase.value &&
        includeLowercase.value;
  }

  void onResetPassword() {
    if ((formKey.currentState?.validate() ?? false) && isPasswordValid) {
      context.showSuccessMessage(title: "Password changed successfully");
      context.navigator.pushNamedAndRemoveUntil(SignInScreen.routeName, (route) => false);
    }
  }
}
