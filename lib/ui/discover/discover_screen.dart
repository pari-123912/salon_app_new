part of 'discover.dart';

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  static const String routeName = '/discover';

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => DiscoverProvider(context: context),
      child: DiscoverScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: _Body(),
      appBar: HouseOfBeautyAppBar(title: "Explore", showBackButton: false),
    );
  }
}


class _Body extends StatelessWidget {
  const _Body({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: Spacing.normal,
          vertical: Spacing.large,
        ),
        child: Column(
          children: [
            _SearchBar(),
            Gap(Spacing.medium),

            Expanded(
              child: _DiscoverTabBar(),
            ),
          ],
        ),
      ),
    );
  }
}
