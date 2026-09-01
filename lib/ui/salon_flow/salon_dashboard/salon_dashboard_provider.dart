part of 'salon_dashboard.dart';
final class SalonDashboardProvider extends BaseProvider{
  SalonDashboardProvider({required super.context});
  int currentIndex = 0;

  void changeIndex(int index) {
    if (currentIndex == index) return;
    currentIndex = index;
    notifyListeners();
  }
}
