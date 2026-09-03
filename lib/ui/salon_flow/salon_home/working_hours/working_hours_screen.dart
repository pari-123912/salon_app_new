part of 'working_hours.dart';

class WorkingHoursScreen extends StatelessWidget {
  const WorkingHoursScreen({super.key});

  static const String routeName = '/working_hours';

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => _WorkingHoursProvider(context: context),
      child: WorkingHoursScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: _Body(),
      appBar: HouseOfBeautyAppBar(title: "Working Hours"),
      bottomNavigationBar: Container(
        padding:
            EdgeInsets.symmetric(horizontal: Spacing.normal) +
            EdgeInsets.only(bottom: context.padding.bottom + Spacing.normal),
        decoration: BoxDecoration(color: context.colorScheme.primaryContainer),
        child: FilledButton(
          style: FilledButton.styleFrom(fixedSize: Size.fromHeight(48)),
          onPressed: () {context.navigator.pop();},
          child: Text(
            "Save Changes",
            style: context.textTheme.titleLarge?.copyWith(
              color: context.colorScheme.onPrimary,
              fontWeight: FontWeight.w600,
              fontFamily: FontFamily.figtree,
            ),
          ),
        ),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Spacing.normal),
      child: Column(
        spacing: Spacing.normal,
        children: [_WorkingDay(), _SlotDuration()],
      ),
    );
  }
}
