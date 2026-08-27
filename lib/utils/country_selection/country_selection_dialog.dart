part of 'country_selection.dart';

class _CountrySelectionDialog extends StatefulWidget {
  static Future show({
    required BuildContext context,
    required List<CountryModel> countries,
    required _CountrySelection selectionType,
  }) {
    return showAppDialog(
      context: context,
      builder: (context) {
        return _CountrySelectionDialog(
          countries: countries,
          selectionType: selectionType,
        );
      },
    );
  }

  final List<CountryModel> countries;
  final _CountrySelection selectionType;

  const _CountrySelectionDialog({
    required this.countries,
    required this.selectionType,
  });

  @override
  State<_CountrySelectionDialog> createState() =>
      _CountrySelectionDialogState();
}

class _CountrySelectionDialogState extends State<_CountrySelectionDialog> {
  ValueNotifier<List<CountryModel>> countries = ValueNotifier([]);

  @override
  void initState() {
    super.initState();
    countries.value = [...widget.countries];
  }

  void _onTextFieldChanged(String value) {
    if (value.isEmpty) {
      countries.value = [...widget.countries];
    } else {
      countries.value = [...widget.countries]
          .where(
            (element) =>
                element.countryName.toLowerCase().contains(value.toLowerCase()),
          )
          .toList();
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    final colorScheme = context.colorScheme;
    return ValueListenableBuilder(
      valueListenable: countries,
      builder: (context, value, child) {
        return ConstrainedBox(
          constraints: BoxConstraints(maxHeight: max(context.height * .7, 500)),
          child: Column(
            children: [
              Gap(Spacing.small),
              SizedBox(
                height: 46,
                child: NavigationToolbar(
                  middle: Text(
                    widget.selectionType == _CountrySelection.currency
                        ? "Select Country"
                        : "Search Country",
                    style: textTheme.titleLarge,
                  ),
                  trailing: CommonButton.icon(
                    onTap: () {
                      context.navigator.pop();
                    },
                    child: Icon(
                      Icons.close,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: Spacing.normal,
                  vertical: Spacing.small,
                ),
                child: AppInputField(
                  onChanged: _onTextFieldChanged,
                  hintText: widget.selectionType == _CountrySelection.currency
                      ? "Select Country"
                      : "Search Country",
                ),
              ),
              Expanded(
                child: ListView.separated(
                  padding: EdgeInsets.all(Spacing.normal),
                  itemBuilder: (context, index) {
                    return CommonButton.cupertino(
                      onTap: () {
                        context.navigator.pop(value[index]);
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: Spacing.medium,
                        ),
                        child: Row(
                          children: [
                            Text(
                              value[index].flag,
                              style: TextStyle(fontSize: 20),
                            ),
                            Gap(Spacing.large),
                            Expanded(
                              child: Text(
                                value[index].countryName,
                                style: textTheme.bodyLarge?.copyWith(
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                            Text(
                              switch (widget.selectionType) {
                                _CountrySelection.country => "",
                                _CountrySelection.phone =>
                                  "+ ${value[index].dialCode}",
                                _CountrySelection.currency =>
                                  "${value[index].currencySymbol} (${value[index].currencyCode})",
                              },
                              style: textTheme.bodyLarge?.copyWith(
                                fontWeight: FontWeight.w500,
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  separatorBuilder: (context, index) =>
                      Divider(color: colorScheme.surfaceContainer),
                  itemCount: value.length,
                  shrinkWrap: true,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
