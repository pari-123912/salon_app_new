part of 'role_selection.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  static const String routeName = "/role_selection";

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => RoleSelectionProvider(context: context),
      child: RoleSelectionScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: _Body(),
      appBar: HouseOfBeautyAppBar(),
      bottomNavigationBar: Container(
        padding:
            EdgeInsets.only(bottom: context.padding.bottom + context.viewInsets.bottom) +
            EdgeInsets.all(Spacing.normal),
        decoration: BoxDecoration(color: context.colorScheme.primaryContainer),
        child: FilledButton(
          style: FilledButton.styleFrom(fixedSize: Size(context.width, 48)),
          onPressed: () {
            context.read<RoleSelectionProvider>().onContinue();
          },
          child: Text(
            'Continue',
            textAlign: TextAlign.center,
            style: context.textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.w500,
              fontSize: 18,
              color: context.colorScheme.onPrimary,
            ),
          ),
        ),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body();

  @override
  Widget build(BuildContext context) {
    final selectedUserType = context.select<RoleSelectionProvider, UserType?>((value) => value.selectedUserType);
    final provider = context.read<RoleSelectionProvider>();
    return SingleChildScrollView(
      padding:
          EdgeInsets.symmetric(vertical: Spacing.xLarge, horizontal: Spacing.normal) +
          EdgeInsets.only(bottom: context.padding.bottom + context.viewInsets.bottom),
      child: Column(
        children: [
          Header(
            title: "Select Your Role",
            subTitle: "Choose how you’d like to use the app so we can personalize your experience.",
          ),
          Gap(48),
          _RoleCell(
            title: "I’m a Client",
            subTitle: "Discover salons, book beauty services, and manage your appointments.",
            isSelected: selectedUserType == UserType.customer,
            icon: Assets.icons.auth.icClient.svg(width: 64, height: 64, fit: BoxFit.cover),
            onTap: () {
              provider.onSelectUserType(UserType.customer);
            },
          ),
          Gap(Spacing.xLarge),
          _RoleCell(
            title: "I’m a Salon",
            subTitle: "Manage your salon, services, bookings, and connect with clients.",
            isSelected: selectedUserType == UserType.salon,
            icon: Assets.icons.auth.icSaloon.svg(width: 64, height: 64, fit: BoxFit.cover),
            onTap: () {
              provider.onSelectUserType(UserType.salon);
            },
          ),
        ],
      ),
    );
  }
}

class _RoleCell extends StatelessWidget {
  final String title;
  final String subTitle;
  final bool isSelected;
  final Widget icon;
  final VoidCallback onTap;

  const _RoleCell({
    required this.title,
    required this.subTitle,
    required this.isSelected,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return CommonButton.cupertino(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(Spacing.normal),
        height: 200,
        decoration: BoxDecoration(
          color: context.colorScheme.primaryContainer,
          borderRadius: ShapeBorderRadius.large,
          border: Border.all(color: isSelected ? context.colorScheme.primary : Colors.transparent, width: 2),
        ),
        alignment: Alignment.center,
        child: Column(
          children: [
            CircleAvatar(radius: 44, backgroundColor: context.colorScheme.secondary, child: icon),
            Gap(Spacing.medium),
            Text(title, style: context.textTheme.headlineSmall),
            Gap(Spacing.small),
            Text(
              subTitle,
              style: context.textTheme.labelMedium?.copyWith(color: context.colorScheme.onSurfaceVariant),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
