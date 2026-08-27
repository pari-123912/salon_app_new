import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:salon_booking_app/core/core.dart';
import 'package:salon_booking_app/resources/resources.dart';

class PasswordValidationText extends StatelessWidget {
  final TextEditingController controller;
  final ValueNotifier<bool> includeSpacialCharacter;

  final ValueNotifier<bool> includeMinLength;

  final ValueNotifier<bool> includeNumber;

  final ValueNotifier<bool> includeUppercase;

  final ValueNotifier<bool> includeLowercase;

  const PasswordValidationText({
    super.key,
    required this.controller,
    required this.includeSpacialCharacter,
    required this.includeMinLength,
    required this.includeNumber,
    required this.includeUppercase,
    required this.includeLowercase,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Password Must Include : ",
          style: context.textTheme.bodyMedium,
        ),
        Gap(Spacing.small),
        _PasswordValidationText(title: "At Least 8 Characters", valueNotifier: includeMinLength),
        Gap(Spacing.small),
        _PasswordValidationText(
          title: "At Least 1 Special Character Eg (!@#\$%^&*)",
          valueNotifier: includeSpacialCharacter,
        ),
        Gap(Spacing.small),
        _PasswordValidationText(title: "At Least 1 Number", valueNotifier: includeNumber),
        Gap(Spacing.small),
        _PasswordValidationText(title: "At Least 1 Uppercase", valueNotifier: includeUppercase),
        Gap(Spacing.small),
        _PasswordValidationText(title: "At Least 1 Lowercase", valueNotifier: includeLowercase),
      ],
    );
  }
}

class _PasswordValidationText extends StatelessWidget {
  final String title;
  final ValueNotifier<bool> valueNotifier;

  const _PasswordValidationText({required this.title, required this.valueNotifier});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: valueNotifier,
      builder: (context, value, child) {
        return Row(
          children: [
            Container(
              height: 16,
              width: 16,
              decoration: BoxDecoration(
                border: Border.all(color: value ? context.statusColor.success :context.statusColor.failure),
                shape: BoxShape.circle,
                color: value ? context.statusColor.success : context.statusColor.failure,
              ),
              child: Icon(
                Icons.check,
                color: value ? context.colorScheme.onPrimary : context.colorScheme.surface,
                size: 12,
              ),
            ),
            Gap(Spacing.small),
            Flexible(
              child: Text(
                title,
                style: context.textTheme.bodySmall?.copyWith(
                  color: value ? context.statusColor.success : context.colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
