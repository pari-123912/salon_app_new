part of 'country_selection.dart';

class CurrencySelectionFields extends StatefulWidget {
  final void Function(CountryModel value) onCurrencyChanged;
  final CountryModel? value; // gets updated from provider
  final String? initialCountryCode;
  final bool? readOnly;
  final bool? enabled;

  const CurrencySelectionFields({
    super.key,
    required this.onCurrencyChanged,
    this.value,
    this.initialCountryCode,
    this.readOnly = false,
    this.enabled = true,
  });

  @override
  State<CurrencySelectionFields> createState() =>
      _CurrencySelectionFieldsState();
}

class _CurrencySelectionFieldsState extends State<CurrencySelectionFields> {
  final CountrySelectionHelper helper = CountrySelectionHelper();
  final ValueNotifier<CountryModel?> selectedCountry = ValueNotifier(null);

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (widget.value != null) {
        selectedCountry.value = widget.value;
        widget.onCurrencyChanged(widget.value!);
        return;
      }

      if (widget.initialCountryCode != null) {
        selectedCountry.value = await helper.getCountryByCurrency(
          currencyCode: widget.initialCountryCode!,
        );
      } else {
        selectedCountry.value = await helper.getDeviceCountry();
      }

      widget.onCurrencyChanged(selectedCountry.value!);
    });
  }

  @override
  void didUpdateWidget(covariant CurrencySelectionFields oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.value != oldWidget.value && widget.value != null) {
      selectedCountry.value = widget.value;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<CountryModel?>(
      valueListenable: selectedCountry,
      builder: (context, value, _) {
        return Container(

          child: AppInputField(
            onTap: widget.enabled ?? true
                ? () async {
                    final newValue = await helper.selectCountry(
                      _CountrySelection.currency,
                      context,
                    );
                    if (newValue != null) {
                      selectedCountry.value = newValue;
                      widget.onCurrencyChanged(newValue);
                    }
                  }
                : null,
            enabled: widget.enabled ?? true,
            readOnly: true,
            labelText: "Currency",
            controller: TextEditingController(text: value?.currencyCode ?? ""),
            suffix: (widget.readOnly ?? false)
                ? null
                : const Icon(Icons.keyboard_arrow_down_rounded, size: 28),
          ),
        );
      },
    );
  }
}
