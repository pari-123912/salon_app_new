part of 'sign_in.dart';

final class SignInProvider  extends AuthProvider{
  SignInProvider({required super.context});


  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  bool isPasswordObSecure = false;

  void toggleConfirmObSecure() {
    isPasswordObSecure = !isPasswordObSecure;
    notifyListeners();
  }



  @override
  void onSignIn() {
    if(formKey.currentState?.validate()??false) {
      super.onSignIn();
    }
  }

}