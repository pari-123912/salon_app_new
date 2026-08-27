part of 'create_edit_profile.dart';

class CreateEditProfileScreen extends StatelessWidget {
  const CreateEditProfileScreen({super.key});

  static const String routeName = "/create_edit_profile";

  static Widget builder(BuildContext context) {
    final args = context.args as CreateEditProfileArgs;
    return ChangeNotifierProvider(
      create: (context) => CreateEditProfileProvider(
        context: context,
        args: args,
        loadingDialogHandler: LoadingDialogHandler(context: context),
      ),
      child: CreateEditProfileScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: HouseOfBeautyAppBar(),
      body: _Body(),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(bottom: context.padding.bottom) + EdgeInsets.all(Spacing.normal),
        child: FilledButton(
          style: FilledButton.styleFrom(fixedSize: Size(context.width, 48)),
          onPressed: () {},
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
    final provider = context.read<CreateEditProfileProvider>();
    final dialCode = context.select<CreateEditProfileProvider, String?>((value) => value.dialCode);
    return SingleChildScrollView(
      padding:
          EdgeInsets.symmetric(vertical: Spacing.xLarge, horizontal: Spacing.normal) +
          EdgeInsets.only(bottom: context.padding.bottom + context.viewInsets.bottom),
      child: Column(
        children: [
          Header(title: "Let’s Get to Know You!", subTitle: "Enter the details below to create your profile."),
          Gap(48),
          ImagePickerWidget(
            fromCamera: false,
            onSelect: (file) {},
            multiSelect: false,
            sizeLimit: 3,
            child: const SizedBox(),
          ),
          Gap(Spacing.medium),
          Text(
            "Add a profile photo",
            style: context.textTheme.labelLarge?.copyWith(
              fontSize: Spacing.large,
              color: context.colorScheme.secondaryContainer,
            ),
          ),
          Gap(Spacing.small),
          Text(
            "Clear, well-lit, face visible",
            style: context.textTheme.bodyMedium?.copyWith(color: context.colorScheme.onSurfaceVariant),
          ),
          Gap(Spacing.large),
          AppInputField(
            controller: provider.nameController,
            labelText: "Full Name",
            labelTextStyle: context.textTheme.labelMedium?.copyWith(color: context.colorScheme.onSurface),
            hintText: "Enter your full name",
            prefixIconConstraints: BoxConstraints(maxHeight: Spacing.normal),
            prefixIcon: Padding(
              padding: const EdgeInsets.only(left: Spacing.medium),
              child: Assets.icons.auth.icPerson.svg(height: Spacing.normal, width: Spacing.normal, fit: BoxFit.cover),
            ),
            validator: (value) {
              if (value?.isEmpty ?? false) {
                return "Please enter full name";
              }
              return null;
            },
          ),
          Gap(Spacing.normal),
          PhoneNumberSelectionFields(
            onCountryChanged: (CountryModel value) {
              provider.onChangeCuntry(value);
            },
            controller: provider.phoneController,
            initialCountryCode: dialCode,
          ),
        ],
      ),
    );
  }
}
