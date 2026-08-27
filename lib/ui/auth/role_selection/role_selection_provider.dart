part of 'role_selection.dart';

final class RoleSelectionProvider extends BaseProvider {
  RoleSelectionProvider({required super.context});

  UserType? selectedUserType;

  void onSelectUserType(UserType userType) {
    selectedUserType = userType;
    notifyListeners();
  }

  void onContinue() {
    if (selectedUserType == null) {
      context.showErrorMessage(title: "Please select Role");
      return;
    }
    context.navigator.pushNamed(CreateEditProfileScreen.routeName, arguments: CreateEditProfileArgs(isEdit: false));
  }
}
