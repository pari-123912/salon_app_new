part of 'verify_otp.dart';

final class VerifyOtpProvider extends BaseProvider {
  final VerifyOtpScreenArgs args;
  final LoadingDialogHandler loadingDialogHandler;

  VerifyOtpProvider({required super.context, required this.args, required this.loadingDialogHandler});

  final TextEditingController otpController = TextEditingController();
  bool isEnable = false;
  bool isResendEnable = false;
  int timerText = 60;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    handleTimer();
  }

  Future<void> verifyOtp() async {
    if (otpController.text.trim().length != 4) {
      context.showErrorMessage(title: "Please enter valid OTP");
      return;
    }
    if (otpController.text.length == 4) {
      try {
        loadingDialogHandler.startLoading();
        final isOtpVerified = await Future.delayed(3.seconds);
        _timer?.cancel();
        switch (args.otpType) {
          case OtpType.verifyEmail:
            context.navigator.pushReplacementNamed(RoleSelectionScreen.routeName);
          case OtpType.forgotPassword:
            context.navigator.pushReplacementNamed(ResetPasswordScreen.routeName);
        }
      } finally {
        loadingDialogHandler.stopLoading();
      }
    }
  }

  void onChangeOTPField(String value) {
    if (value.length == 4) {
      isEnable = true;
      verifyOtp();
    } else {
      isEnable = false;
    }
    notifyListeners();
  }

  Future<void> resendOTP() async {
    final result = await processApi(
      request: () async => await Future.delayed(2.seconds),
      onLoading: loadingDialogHandler.handleLoading,
    );
    if (result != null && context.mounted) {
      context.showSuccessMessage(title: "OTP sent successfully");
      isResendEnable = false;
      _timer?.cancel();
      handleTimer();
    }
  }

  void handleTimer() {
    _timer = Timer.periodic(1.seconds, (timer) {
      if (timerText == 0) {
        timer.cancel();
        isResendEnable = true;
        timerText = 60;
        notifyListeners();
      } else {
        timerText--;
        notifyListeners();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}

class VerifyOtpScreenArgs {
  final String email;
  final OtpType otpType;

  const VerifyOtpScreenArgs({required this.email, required this.otpType});
}
