part of 'working_hours.dart';
final class _WorkingHoursProvider extends BaseProvider{
  _WorkingHoursProvider({required super.context});
  ServiceDuration? selectedDuration;

  void selectDuration(ServiceDuration duration) {
    selectedDuration = duration;
    notifyListeners();
  }
}
