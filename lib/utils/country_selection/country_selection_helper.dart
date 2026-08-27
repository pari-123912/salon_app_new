part of 'country_selection.dart';

enum _CountrySelection { country, phone, currency }

class CountrySelectionHelper {
  CountrySelectionHelper._() {
    _getCountries();
  }

  static final CountrySelectionHelper _instance = CountrySelectionHelper._();

  factory CountrySelectionHelper() => _instance;

  List<CountryModel> _countries = [];

  Future<List<CountryModel>> _getCountries() async {
    List<CountryModel> countries = [];
    if (_countries.isNotEmpty) {
      countries = [..._countries];
    } else {
      String jsonString = await rootBundle.loadString(
        Assets.json.countriesPhoneCurrency,
      );
      Map<String, dynamic> jsonData = jsonDecode(jsonString);
      List data = jsonData['countries'];
      countries = CountryModel.fromJsonList(data);
      _countries = [...countries];
    }

    return countries;
  }

  Future<CountryModel> getDeviceCountry() async {
    String? deviceCode = PlatformDispatcher.instance.locale.countryCode;
    final countries = await _getCountries();
    CountryModel initial = countries.firstWhere(
      (e) => e.countryCode.toLowerCase() == deviceCode?.toLowerCase(),
      orElse: () => countries.first,
    );

    return initial;
  }

  Future<CountryModel> getCountryByCode({required String countryCode}) async {
    final countries = await _getCountries();
    CountryModel initial = countries.firstWhere(
      (e) => e.dialCode.toLowerCase() == countryCode.toLowerCase(),
      orElse: () => countries.first,
    );

    return initial;
  }

  Future<CountryModel> getCountryByName({required String countryName}) async {
    final countries = await _getCountries();
    CountryModel initial = countries.firstWhere(
          (e) => e.countryName.toLowerCase() == countryName.toLowerCase(),
      orElse: () => countries.first,
    );

    return initial;
  }

  Future<CountryModel> getCountryByCurrency({
    required String currencyCode,
  }) async {
    final countries = await _getCountries();
    CountryModel initial = countries.firstWhere(
      (e) => e.currencyCode.toLowerCase() == currencyCode.toLowerCase(),
      orElse: () => countries.first,
    );

    return initial;
  }

  String getCurrencySymbolFromCurrencyCode({required String currencyCode}) {
    return _countries
        .firstWhere(
          (e) => e.currencyCode.toLowerCase() == currencyCode.toLowerCase(),
          orElse: () => _countries.first,
        )
        .currencySymbol;
  }

  Future<CountryModel?> selectCountry(
    _CountrySelection selectionType,
    BuildContext context,
  ) async {
    CountryModel? country = await _CountrySelectionDialog.show(
      context: context,
      countries: _countries,
      selectionType: selectionType,
    );
    return country;
  }
}
