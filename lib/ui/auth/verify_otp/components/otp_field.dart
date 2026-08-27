part of '../verify_otp.dart';

class _OtpField extends StatelessWidget {
  const _OtpField();

  @override
  Widget build(BuildContext context) {
    final provider = context.read<VerifyOtpProvider>();
    return Pinput(
      controller: provider.otpController,
      onChanged: provider.onChangeOTPField,
      length: 4,
      preFilledWidget: Text(
        '-',
        style: context.textTheme.labelMedium?.copyWith(
          fontWeight: FontWeight.w400,
          color: context.colorScheme.onSurfaceVariant,
        ),
      ),
      validator: (value) {
        if (value?.isEmpty ?? true) {
          return "Please enter OTP";
        }
        if (value!.length < 4) {
          return "OTP must be 4 digits";
        }
        return null;
      },
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      onCompleted: (value) {
        provider.verifyOtp();
      },
      closeKeyboardWhenCompleted: true,
      focusedPinTheme: PinTheme(
        padding: const EdgeInsets.symmetric(horizontal: Spacing.xLarge),
        width: 64,
        height: 64,
        textStyle: context.textTheme.labelMedium?.copyWith(
          fontWeight: FontWeight.w500,
          color: context.colorScheme.primary,
        ),
        decoration: BoxDecoration(
          color: context.colorScheme.primaryContainer,
          border: Border.all(color: context.colorScheme.primary),
          borderRadius: ShapeBorderRadius.medium,
        ),
      ),
      hapticFeedbackType: HapticFeedbackType.heavyImpact,

      defaultPinTheme: PinTheme(
        padding: const EdgeInsets.symmetric(horizontal: Spacing.xLarge),
        width: 64,
        height: 64,
        textStyle: context.textTheme.labelMedium?.copyWith(
          fontWeight: FontWeight.w500,
          color: context.colorScheme.onSurfaceVariant,
        ),
        decoration: BoxDecoration(color: context.colorScheme.primaryContainer, borderRadius: ShapeBorderRadius.medium),
      ),
    );
  }
}
