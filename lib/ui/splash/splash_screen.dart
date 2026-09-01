part of 'splash.dart';

class SplashScreen extends StatelessWidget {
  static const String routeName = '/splash';

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider<SplashProvider>(
      create: (context) => SplashProvider(context: context),
      child: SplashScreen(),
    );
  }

  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(body: _Body());
  }
}

class _Body extends StatelessWidget {
  const _Body({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<SplashProvider>();
    final isLoading = context.select<SplashProvider, bool>(
      (value) => value.isLoading,
    );
    final size = context.width * (180 / 400);
    return Stack(
      fit: StackFit.expand,
      children: [
        Positioned.fill(
          child: Padding(
            padding: const EdgeInsets.only(left: Spacing.normal),
            child: Center(
              child: Assets.images.imLogo.image(height: size, width: size),
            ),
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Builder(
            builder: (context) {
              if (isLoading) {
                return SizedBox.shrink();
              }
              return _LogInView();
            },
          ),
        ),
      ],
    );
  }
}

class _LogInView extends StatelessWidget {
  const _LogInView();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 196,
      margin:
          EdgeInsets.all(Spacing.small) +
          EdgeInsets.only(bottom: context.padding.bottom),
      padding: EdgeInsets.all(Spacing.normal),
      decoration: BoxDecoration(
        color: context.colorScheme.primaryContainer,
        borderRadius: ShapeBorderRadius.xLarge,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FilledButton(
            style: FilledButton.styleFrom(fixedSize: Size(context.width, 48)),
            onPressed: () {
              context.navigator.pushNamedAndRemoveUntil(
                SignUpScreen.routeName,
                (route) => false,
              );
            },
            child: Text(
              'Create Account',
              textAlign: TextAlign.center,
              style: context.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w500,
                fontSize: 18,
                color: context.colorScheme.onPrimary,
              ),
            ),
          ),
          Gap(Spacing.medium),
          OutlinedButton(
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: context.colorScheme.primary),
              shape: RoundedRectangleBorder(
                borderRadius: ShapeBorderRadius.medium,
              ),
              fixedSize: Size(context.width, 48),
            ),
            onPressed: () {
              context.navigator.pushNamedAndRemoveUntil(
                SignInScreen.routeName,
                (route) => false,
              );
            },
            child: Text(
              'Log In',
              textAlign: TextAlign.center,
              style: context.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w500,
                fontSize: 18,
                color: context.colorScheme.primary,
              ),
            ),
          ),
          Gap(Spacing.xLarge),
          TextButton(
            onPressed: () {
              context.navigator.pushNamedAndRemoveUntil(
                SalonDashboardScreen.routeName,
                (route) => false,
              );
            },
            child: Text(
              'Continue as Guest',
              style: context.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w500,
                fontSize: 18,
                color: context.colorScheme.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
