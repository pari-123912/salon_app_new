part of 'create_package.dart';

final class CreatePackageProvider extends BaseProvider {
  CreatePackageProvider({required super.context});

  final packageNameController = TextEditingController();
  final descriptionController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  int? selectedServiceIndex;

  void toggleService(int index) {
    selectedServiceIndex = index;
    notifyListeners();
  }


  void navigate() {
    if (formKey.currentState?.validate() ?? false) {
      context.navigator.pop();
    }
  }

  @override
  void dispose() {
    packageNameController.dispose();
    descriptionController.dispose();
    super.dispose();
  }
}
