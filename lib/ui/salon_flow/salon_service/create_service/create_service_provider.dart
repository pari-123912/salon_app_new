part of 'create_service.dart';

final class CreateServiceProvider extends BaseProvider {
  CreateServiceProvider({required super.context});

  final categoryController = TextEditingController();
  final serviceNameController = TextEditingController();
  final descriptionController = TextEditingController();
  final durationController = TextEditingController();
  final priceController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  void navigate() {
    if (formKey.currentState?.validate() ?? false) {
      context.navigator.pop();
    }
  }

  @override
  void dispose() {
    categoryController.dispose();
    serviceNameController.dispose();
    descriptionController.dispose();
    durationController.dispose();
    priceController.dispose();
    super.dispose();
  }
}
