part of 'splash.dart';

final class SplashProvider extends BaseProvider {
  SplashProvider({required super.context});

  @override
  void initState() {
    super.initState();
    navigate();
  }

  bool isLoading = false;

  Future<void> navigate() async {
    isLoading = true;
    notifyListeners();
    await Future.delayed(2.seconds);
    isLoading = false;
    notifyListeners();

  }
}
