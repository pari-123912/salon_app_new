part of 'dashboard.dart';

final class DashboardProvider extends BaseProvider {
  DashboardProvider({required super.context});

  int currentIndex = 0;

  void changeIndex(int index) {
    if (currentIndex == index) return;
    currentIndex = index;
    notifyListeners();
  }
}
