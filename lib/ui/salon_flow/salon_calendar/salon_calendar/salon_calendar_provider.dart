part of 'salon_calendar.dart';

final class SalonCalendarProvider extends BaseProvider {
  SalonCalendarProvider({required super.context});

  DateTime focusedDay = DateTime.now();
  DateTime selectedDay = DateTime.now();

  void onDateSelect(DateTime selected, DateTime focused) {
    selectedDay = selected;
    focusedDay = focused;

    notifyListeners();
  }

  void onPageChanged(DateTime focused) {
    focusedDay = focused;

    notifyListeners();
  }

  String? selectedPlan;

  void changePlan(String plan) {
    selectedPlan = plan;
    notifyListeners();
  }
}
