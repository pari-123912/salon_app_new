part of 'country_selection.dart';
class CountryModel {
  final String countryCode;
  final String countryName;
  final String flag;
  final String dialCode;
  final int phoneMinLen;
  final int phoneMaxLen;
  final String currencyCode;
  final String currencySymbol;

  CountryModel({
    required this.countryCode,
    required this.countryName,
    required this.flag,
    required this.dialCode,
    required this.phoneMinLen,
    required this.phoneMaxLen,
    required this.currencyCode,
    required this.currencySymbol,
  });

  factory CountryModel.fromJson(Map<String, dynamic> json) {
    return CountryModel(
      countryCode: json['country_code'] ?? '',
      countryName: json['country_name'] ?? '',
      flag: json['flag'] ?? '',
      dialCode: json['dial_code'] ?? '',
      phoneMinLen: json['phone_min_len'] ?? 0,
      phoneMaxLen: json['phone_max_len'] ?? 0,
      currencyCode: json['currency_code'] ?? '',
      currencySymbol: json['currency_symbol'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'country_code': countryCode,
      'country_name': countryName,
      'flag': flag,
      'dial_code': dialCode,
      'phone_min_len': phoneMinLen,
      'phone_max_len': phoneMaxLen,
      'currency_code': currencyCode,
      'currency_symbol': currencySymbol,
    };
  }

  static List<CountryModel> fromJsonList(List<dynamic> list) {
    return list.map((item) => CountryModel.fromJson(item)).toList();
  }
}
