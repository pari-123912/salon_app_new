part of 'verify_otp.dart';

class VerifyOtpScreen extends StatelessWidget {
  const VerifyOtpScreen({super.key});

  static const String routeName = "/verify_otp";

  static Widget builder(BuildContext context) {
    final args = context.args as VerifyOtpScreenArgs;
    return ChangeNotifierProvider(
      create: (context) => VerifyOtpProvider(
        context: context,
        args: args,
        loadingDialogHandler: LoadingDialogHandler(context: context),
      ),
      child: VerifyOtpScreen(),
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
    final provider = context.read<VerifyOtpProvider>();
    final isEnable = context.select<VerifyOtpProvider, bool>((value) => value.isEnable);
    final isEnableResent = context.select<VerifyOtpProvider, bool>((value) => value.isResendEnable);
    final resentText = context.select<VerifyOtpProvider, int>((value) => value.timerText);
    return SingleChildScrollView(
      padding:
          EdgeInsets.symmetric(vertical: Spacing.xLarge, horizontal: Spacing.normal) +
          EdgeInsets.only(bottom: context.padding.bottom + context.viewInsets.bottom),
      child: Column(
        children: [
          Align(
            alignment: AlignmentGeometry.topLeft,
            child: Header(
              title: "Verify Your Email",
              subTitle: "Please enter the 4 digit code sent to \n${CommonFunctions.maskEmail(provider.args.email)}",
            ),
          ),
          Gap(48),
          _OtpField(),
          Gap(Spacing.large),
          Text(
            "Didn't receive the code?",
            style: context.textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w500,
              color: context.colorScheme.surfaceContainerHigh,
            ),
          ),
          Gap(Spacing.small),
          RichText(
            text: TextSpan(
              text: "Resend OTP",
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.primary,
                decoration: TextDecoration.underline,
              ),
              recognizer: TapGestureRecognizer()..onTap = provider.resendOTP,
              children: [
                TextSpan(
                  text: " in (0:${resentText.convertToMultiDigits})",
                  style: context.textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: context.colorScheme.surfaceContainerHigh,
                  ),
                ),
              ],
            ),
          ),
          Gap(48),
          FilledButton(
            style: FilledButton.styleFrom(fixedSize: Size(context.width, 48)),
            onPressed: () {
              provider.verifyOtp();
            },
            child: Text(
              'Verify Email',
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
    );
  }
}
