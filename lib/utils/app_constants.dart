
abstract interface class AppConstants {
  static final RegExp emailRegExp = RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
  static final RegExp passwordRegex = RegExp(
    r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[!@#$%^&*(),.?":{}|<>_\-])[A-Za-z\d!@#$%^&*(),.?":{}|<>_\-]{8,}$',
  );
  static final RegExp decimalRegExp = RegExp(r'^\d*\.?\d{0,2}');
  static final RegExp spaceRegex = RegExp(r'\s');

  static final String localDateFormat = "dd/MM/yyyy";
  static final String classDateFormat = "MMMM d, y";
  static final String classDetailsDateFormate = "dd MMM, yyyy";
  static String classNameDateFormate = "EEE, MMM d";

}
