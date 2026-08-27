part of 'create_edit_profile.dart';

final class CreateEditProfileProvider extends BaseProvider {
  final CreateEditProfileArgs args;
  final LoadingDialogHandler loadingDialogHandler;

  CreateEditProfileProvider({required super.context, required this.args, required this.loadingDialogHandler});

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  String? dialCode;

  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    dialCode = (await CountrySelectionHelper().getDeviceCountry()).dialCode;
  }

  void onChangeCuntry(CountryModel model)
  {
    dialCode = model.dialCode;
    notifyListeners();
  }
}

class CreateEditProfileArgs {
  final bool isEdit;

  CreateEditProfileArgs({required this.isEdit});
}
