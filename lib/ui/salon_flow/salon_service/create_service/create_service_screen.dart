part of 'create_service.dart';

class CreateServiceScreen extends StatelessWidget {
  const CreateServiceScreen({super.key});

  static const String routeName = '/add_service';

  static Widget builder(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CreateServiceProvider(context: context),
      child: CreateServiceScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: _Body(),
      appBar: HouseOfBeautyAppBar(title: "Add Service"),
      bottomNavigationBar: _BottomNavigationBar(),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<CreateServiceProvider>();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(Spacing.normal),
      child: Form(
        key: provider.formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppInputField(
              controller: provider.categoryController,
              labelText: "Category",
              hintText: "Hair",
              textInputAction: TextInputAction.next,
              isRequired: true,
            ),

            Gap(Spacing.medium),
            AppInputField(
              controller: provider.serviceNameController,
              labelText: "Service Name",
              hintText: "ex., Women’s haircuts",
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
            Row(
              children: [
                Expanded(
                  child: AppInputField(
                    controller: provider.durationController,
                    labelText: "Duration (minutes)",
                    hintText: "0",
                    keyboardType: TextInputType.number,
                    textInputAction: TextInputAction.next,
                    isRequired: true,
                    suffix: Padding(
                      padding: const EdgeInsets.all(Spacing.normal),
                      child: Assets.icons.salonFlow.salonServices.icScroll
                          .svg(),
                    ),
                  ),
                ),
                Gap(Spacing.normal),
                Expanded(
                  child: AppInputField(
                    controller: provider.priceController,
                    labelText: "Price (AED)",
                    hintText: "0.00",
                    keyboardType: TextInputType.number,
                    textInputAction: TextInputAction.done,
                    isRequired: true,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
