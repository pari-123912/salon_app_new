part of 'country_selection.dart';

class CountrySelectionField extends StatefulWidget {
  final void Function(CountryModel value) onCountryChanged;
  final CountryModel? value;
  final String? initialCountryCode;
  final bool? readOnly;
  final bool? enabled;

  const CountrySelectionField({
    super.key,
    required this.onCountryChanged,
    this.value,
    this.initialCountryCode,
    this.readOnly = false,
    this.enabled = true,
  });

  @override
  State<CountrySelectionField> createState() => _CountrySelectionFieldState();
}

class _CountrySelectionFieldState extends State<CountrySelectionField> {
  final CountrySelectionHelper helper = CountrySelectionHelper();
  ValueNotifier<CountryModel?> selectedCountry = ValueNotifier(null);

  @override
  void didUpdateWidget(covariant CountrySelectionField oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.value != oldWidget.value && widget.value != null) {
      selectedCountry.value = widget.value;
    }
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      if (widget.initialCountryCode != null) {
        selectedCountry.value = await helper.getCountryByCode(
          countryCode: widget.initialCountryCode ?? "",
        );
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
          enabled: widget.enabled ?? true,
          readOnly: true,
          onTap: () async {
            final value = await helper.selectCountry(
              _CountrySelection.country,
              context,
            );
            if (value != null) {
              selectedCountry.value = value;
              widget.onCountryChanged.call(value);
            }
          },
          labelText: "Country",
          controller: TextEditingController(text: value?.countryName ?? ""),
          prefixIcon: Column(
            children: [
              Text(
                value?.flag ?? "",
                style: widget.readOnly ?? false
                    ? context.textTheme.bodyLarge?.copyWith(
                        color: context.colorScheme.surfaceTint.withColorOpacity(
                          .4,
                        ),
                      )
                    : context.textTheme.bodyLarge,
              ),
            ],
          ),
          suffix: widget.readOnly ?? false
              ? null
              : Icon(Icons.keyboard_arrow_down_rounded, size: 28),
        );
      },
    );
  }
}
