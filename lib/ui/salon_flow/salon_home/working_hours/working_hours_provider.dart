part of 'working_hours.dart';
final class WorkingHoursProvider extends BaseProvider{
  WorkingHoursProvider({required super.context});
  ServiceDuration? selectedDuration;

  void selectDuration(ServiceDuration duration) {
    selectedDuration = duration;
    notifyListeners();
  }
}
