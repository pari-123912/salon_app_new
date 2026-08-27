part of 'country_selection.dart';

class PhoneNumberSelectionFields extends StatefulWidget {
  final void Function(CountryModel value) onCountryChanged;
  final String? initialCountryCode;
  final TextEditingController? controller;

  const PhoneNumberSelectionFields({
    super.key,
    required this.onCountryChanged,
    this.initialCountryCode,
    this.controller,
  });

  @override
  State<PhoneNumberSelectionFields> createState() => _PhoneNumberSelectionFieldsState();
}

class _PhoneNumberSelectionFieldsState extends State<PhoneNumberSelectionFields> {
  final CountrySelectionHelper helper = CountrySelectionHelper();
  ValueNotifier<CountryModel?> selectedCountry = ValueNotifier(null);

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      if (widget.initialCountryCode != null) {
        selectedCountry.value = await helper.getCountryByCode(countryCode: widget.initialCountryCode ?? "");
      } else {
        selectedCountry.value = await helper.getDeviceCountry();
      }
      widget.onCountryChanged.call(selectedCountry.value!);
    });
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: selectedCountry,

      builder: (context, value, child) {
        return AppInputField(
          labelText: "Phone Number",
          labelTextStyle: context.textTheme.labelMedium?.copyWith(color: context.colorScheme.onSurface),
          controller: widget.controller,
          keyboardType: TextInputType.phone,
          borderColor: context.colorScheme.outline,
          maxLength: value?.phoneMaxLen,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          validator: (text) {
            if (text != null) {
              if (text.isEmpty) {
                return "Please enter phone number";
              } else {
                if (text.length < (value?.phoneMaxLen ?? 0)) {
                  return 'Please enter valid phone number';
                } else if (text.length > (value?.phoneMaxLen ?? 0)) {
                  return 'Phone number is too long';
                }
              }
            }
            return null;
          },
          maxLines: 1,
          prefixIcon: InkWell(
            focusColor: Colors.transparent,
            highlightColor: Colors.transparent,
            splashColor: Colors.transparent,
            onTap: () async {
              final value = await helper.selectCountry(_CountrySelection.phone, context);

              if (value != null) {
                selectedCountry.value = value;
                if (selectedCountry.value != null) {
                  widget.onCountryChanged.call(selectedCountry.value!);
                  widget.controller?.clear();
                }
              }
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: Spacing.small),
              decoration: BoxDecoration(
                color: context.colorScheme.surfaceTint,
                borderRadius: BorderRadius.only(topLeft: RadiusValues.medium, bottomLeft: RadiusValues.medium),
                border: BoxBorder.fromLTRB(
                  right: BorderSide.none,
                  bottom: BorderSide(color: context.colorScheme.outline),
                  top: BorderSide(color: context.colorScheme.outline),
                  left: BorderSide(color: context.colorScheme.outline),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "+${value?.dialCode ?? ""} ",
                    style: context.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w500),
                  ),
                  Icon(Icons.keyboard_arrow_down_rounded, color: context.colorScheme.onSurfaceVariant,size: Spacing.xSmall,),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
