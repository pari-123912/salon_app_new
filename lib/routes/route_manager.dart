part of 'routes.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class AppRoutes {
  String get initRoute => SplashScreen.routeName;

  Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    debugPrint("Current Route :  ${settings.name}");
    if (!["/", SplashScreen.routeName].contains(settings.name)) {}
    if (_authRoutes.containsKey(settings.name)) {
      return MaterialPageRoute(
        builder: _authRoutes[settings.name]!,
        settings: settings,
      );
    }
    return _mainRoutes(settings);
  }

  Map<String, WidgetBuilder> get _authRoutes {
    return {
      SplashScreen.routeName: SplashScreen.builder,
      SignUpScreen.routeName: SignUpScreen.builder,
      VerifyOtpScreen.routeName: VerifyOtpScreen.builder,
      SignInScreen.routeName: SignInScreen.builder,
      ForgotPasswordScreen.routeName: ForgotPasswordScreen.builder,
      ResetPasswordScreen.routeName: ResetPasswordScreen.builder,
    };
  }

  Route<dynamic>? _mainRoutes(RouteSettings settings) {
    WidgetBuilder? builder;

    switch (settings.name) {
      case SplashScreen.routeName:
        builder = SplashScreen.builder;
        break;
      case RoleSelectionScreen.routeName:
        builder = RoleSelectionScreen.builder;
        break;
      case CreateEditProfileScreen.routeName:
        builder = CreateEditProfileScreen.builder;
        break;
      case HomeScreen.routeName:
        builder = HomeScreen.builder;
        break;
      case DashboardScreen.routeName:
        builder = DashboardScreen.builder;
        break;
      case ServiceDetailScreen.routeName:
        builder = ServiceDetailScreen.builder;
        break;
      case DiscoverScreen.routeName:
        builder = DiscoverScreen.builder;
        break;
      case SalonDetailScreen.routeName:
        builder = SalonDetailScreen.builder;
        break;
      case SalonDashboardScreen.routeName:
        builder = SalonDashboardScreen.builder;
        break;
      case SalonHomeScreen.routeName:
        builder = SalonHomeScreen.builder;
        break;
      case WorkingHoursScreen.routeName:
        builder = WorkingHoursScreen.builder;
        break;
      case SalonCalendarScreen.routeName:
        builder = SalonCalendarScreen.builder;
        break;
      case SalonServicesScreen.routeName:
        builder = SalonServicesScreen.builder;
        break;
      case CreateServiceScreen.routeName:
        builder = CreateServiceScreen.builder;
        break;
      case CreatePackageScreen.routeName:
        builder = CreatePackageScreen.builder;
        break;
      case PackageDetailScreen.routeName:
        builder = PackageDetailScreen.builder;
        break;
      case SalonBookingsScreen.routeName:
        builder = SalonBookingsScreen.builder;
        break;
      case BookingDetailScreen.routeName:
        builder = BookingDetailScreen.builder;
        break;
      case SalonEarningsScreen.routeName:
        builder = SalonEarningsScreen.builder;
        break;
      default:
        return null;
    }

    return MaterialPageRoute(
      builder: (context) => builder!(context),
      settings: settings,
    );
  }
}
