part of 'create_package.dart';

class CreatePackageScreen extends StatelessWidget {
  const CreatePackageScreen({super.key});

  static const String routeName = '/create_package';

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CreatePackageProvider(context: context),
      child: CreatePackageScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: _Body(),
      bottomNavigationBar: _BottomNavigationBar(),
      appBar: HouseOfBeautyAppBar(title: "Create Package"),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<CreatePackageProvider>();
    return SingleChildScrollView(
      padding:
          EdgeInsets.all(Spacing.normal) +
          EdgeInsets.only(bottom: context.padding.bottom+Spacing.normal),
      child: Form(
        key: provider.formKey,
        child: Column(
          children: [
            AppInputField(
              controller: provider.packageNameController,
              labelText: "Package Name",
              hintText: "ex., Women’s haircuts & Styling Package",
              textInputAction: TextInputAction.next,
              isRequired: true,
            ),
            Gap(Spacing.medium),
            AppInputField(
              controller: provider.descriptionController,
              labelText: "Description",
              hintText: "what’s included in this service.",
              maxLines: 3,
              isRequired: true,
            ),
            Gap(Spacing.medium),
            _Services(),
            Gap(Spacing.medium),
            _Packages(),
          ],
        ),
      ),
    );
  }
}
