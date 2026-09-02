import 'package:salon_booking_app/core/core.dart';
import 'package:salon_booking_app/resources/resources.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';

class AppInputField extends StatefulWidget {
  final TextEditingController? controller;
  final String? labelText;
  final String? hintText;
  final void Function(String value)? onChanged;
  final String? Function(String? value)? validator;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final Iterable<String>? autofillHints;
  final int? maxLines;
  final int? minLines;
  final int? maxLength;
  final bool? readOnly;
  final bool? enabled;
  final bool? obscureText;
  final Widget? suffix;
  final Widget? prefixIcon;
  final TextCapitalization? textCapitalization;
  final VoidCallback? onTap;
  final void Function(String value)? onFieldSubmitted;
  final BoxConstraints? suffixIconConstraints;
  final BoxConstraints? prefixIconConstraints;
  final EdgeInsetsGeometry? contentPadding;
  final bool? isApplyShadow;
  final bool autofocus;
  final TextStyle? style;
  final bool showCustomError;
  final double? borderRadius;
  final Color? fillColor;
  final TextStyle? hintStyle;
  final Color? borderColor;
  final double? gap;
  final TextStyle? labelTextStyle;
  final BoxBorder? border;
  final AutovalidateMode? autoValidateMode;

  /// Shows required validation when the field is empty.
  final bool isRequired;

  const AppInputField({
    super.key,
    this.gap,
    this.labelText,
    this.hintText,
    this.onChanged,
    this.labelTextStyle,
    this.validator,
    this.keyboardType,
    this.textInputAction,
    this.inputFormatters,
    this.autofillHints,
    this.maxLines,
    this.minLines,
    this.readOnly,
    this.enabled,
    this.obscureText,
    this.suffix,
    this.prefixIcon,
    this.prefixIconConstraints,
    this.textCapitalization,
    this.onTap,
    this.controller,
    this.onFieldSubmitted,
    this.suffixIconConstraints,
    this.contentPadding,
    this.maxLength,
    this.isApplyShadow = true,
    this.style,
    this.showCustomError = false,
    this.autofocus = false,
    this.borderRadius,
    this.fillColor,
    this.hintStyle,
    this.borderColor,
    this.border,
    this.autoValidateMode,
    this.isRequired = false,
  });

  @override
  State<AppInputField> createState() => _AppInputFieldState();
}

class _AppInputFieldState extends State<AppInputField> {
  @override
  Widget build(BuildContext context) {
    final borderRadius = widget.borderRadius ?? Spacing.medium;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.labelText != null) ...[
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              widget.labelText!,
              style:
              widget.labelTextStyle ??
                  context.textTheme.labelMedium?.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
          Gap(widget.gap ?? 6),
        ],

        InkWell(
          onTap: (widget.enabled ?? true) ? widget.onTap : null,
          borderRadius: ShapeBorderRadius.small,
          child: TextFormField(
            controller: widget.controller,

            obscureText: widget.obscureText ?? false,

            style:
            widget.style ??
                context.textTheme.labelLarge?.copyWith(
                  color: (widget.enabled ?? true)
                      ? null
                      : context.colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w400,
                ),

            maxLength: widget.maxLength,
            maxLines: widget.maxLines ?? 1,
            minLines: widget.minLines,

            keyboardType: widget.keyboardType,

            textInputAction:
            widget.textInputAction ?? TextInputAction.next,

            textCapitalization:
            widget.textCapitalization ?? TextCapitalization.none,

            autofillHints: widget.autofillHints,

            autofocus: widget.autofocus,

            readOnly: widget.readOnly ?? false,

            enabled: widget.enabled,

            onTap: widget.onTap,

            onFieldSubmitted: widget.onFieldSubmitted,

            onChanged: (value) {
              widget.onChanged?.call(value);
            },

            inputFormatters: widget.inputFormatters,

            validator: (value) {
              if (widget.isRequired &&
                  (value == null || value.trim().isEmpty)) {
                return '${widget.labelText ?? 'This field'} is required';
              }

              return widget.validator?.call(value);
            },

            autovalidateMode:
            widget.autoValidateMode ??
                AutovalidateMode.onUserInteraction,

            decoration: InputDecoration(
              fillColor:
              widget.fillColor ??
                  context.colorScheme.onPrimary,

              filled: true,

              hintText: widget.hintText,

              hintStyle:
              widget.hintStyle ??
                  context.textTheme.labelMedium?.copyWith(
                    color:
                    context.colorScheme.onSurfaceVariant,
                  ),

              prefixIcon: widget.prefixIcon,

              suffixIcon: widget.suffix,

              prefixIconConstraints:
              widget.prefixIconConstraints,

              suffixIconConstraints:
              widget.suffixIconConstraints,

              errorStyle:
              context.textTheme.labelMedium?.copyWith(
                color: context.colorScheme.errorContainer,
              ),

              helperStyle: const TextStyle(
                height: 0,
                fontSize: 0,
              ),

              counterStyle: const TextStyle(
                height: 0,
                fontSize: 0,
              ),

              contentPadding: widget.contentPadding,

              border: OutlineInputBorder(
                borderRadius:
                BorderRadius.circular(borderRadius),
                borderSide: BorderSide(
                  color: widget.borderColor ??
                      context.colorScheme.outlineVariant,
                ),
              ),

              focusedBorder: OutlineInputBorder(
                borderRadius:
                BorderRadius.circular(borderRadius),
                borderSide: BorderSide(
                  color: widget.borderColor ??
                      context.colorScheme.primary,
                ),
              ),

              enabledBorder: OutlineInputBorder(
                borderRadius:
                BorderRadius.circular(borderRadius),
                borderSide: BorderSide(
                  color: widget.borderColor ??
                      context.colorScheme.outlineVariant,
                ),
              ),

              errorBorder: OutlineInputBorder(
                borderRadius:
                BorderRadius.circular(borderRadius),
                borderSide: BorderSide(
                  color: widget.borderColor ??
                      context.colorScheme.errorContainer,
                ),
              ),

              focusedErrorBorder: OutlineInputBorder(
                borderRadius:
                BorderRadius.circular(borderRadius),
                borderSide: BorderSide(
                  color: widget.borderColor ??
                      context.colorScheme.errorContainer,
                ),
              ),

              disabledBorder: OutlineInputBorder(
                borderRadius:
                BorderRadius.circular(borderRadius),
                borderSide: BorderSide(
                  color: widget.borderColor ??
                      context.colorScheme.outlineVariant,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}