part of '../core.dart';
class InAppUpdateHelper {
  InAppUpdateHelper._();

  static final InAppUpdateHelper _instance = InAppUpdateHelper._();

  static InAppUpdateHelper get instance => _instance;

  void initAndroidInAppPurchase({required InAppUpdateType inAppUpdateType}) {
    if (!kIsWeb && Platform.isAndroid) {
      InAppUpdate.checkForUpdate().then((info) async {
        if (info.updateAvailability == UpdateAvailability.updateAvailable) {
          switch (inAppUpdateType) {
            case InAppUpdateType.force:
              await InAppUpdate.performImmediateUpdate();
            case InAppUpdateType.regular:
              InAppUpdate.startFlexibleUpdate();
          }
        }
      }).catchError((e) {
        debugPrint("☠️☠️☠️☠️ in app update error: ${e.toString()}");
      });
    }
  }

  Widget iosUpdateChecker({required Widget child, required InAppUpdateType inAppUpdateType}) {
    if (!kIsWeb && Platform.isIOS) {
      return UpgradeAlert(
        barrierDismissible: inAppUpdateType == InAppUpdateType.regular,
        showIgnore: false,
        showLater: inAppUpdateType == InAppUpdateType.regular,
        dialogStyle: UpgradeDialogStyle.cupertino,

        showReleaseNotes: false,
        child: child,
      );
    }
    return child;
  }
}

enum InAppUpdateType { force, regular }
