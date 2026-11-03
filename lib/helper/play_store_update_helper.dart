import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:in_app_update/in_app_update.dart';

class PlayStoreUpdateHelper {
  static bool _isCheckingForUpdate = false;

  static Future<void> checkForUpdateOnLaunch() async {
    if (!GetPlatform.isAndroid || _isCheckingForUpdate) {
      return;
    }

    _isCheckingForUpdate = true;

    try {
      final AppUpdateInfo updateInfo = await InAppUpdate.checkForUpdate();

      if (updateInfo.installStatus == InstallStatus.downloaded) {
        await InAppUpdate.completeFlexibleUpdate();
        return;
      }

      final bool updateAvailable =
          updateInfo.updateAvailability == UpdateAvailability.updateAvailable ||
          updateInfo.updateAvailability ==
              UpdateAvailability.developerTriggeredUpdateInProgress;

      if (!updateAvailable) {
        return;
      }

      if (updateInfo.updateAvailability ==
              UpdateAvailability.developerTriggeredUpdateInProgress &&
          updateInfo.immediateUpdateAllowed) {
        await InAppUpdate.performImmediateUpdate();
        return;
      }

      final bool shouldForceImmediateUpdate =
          updateInfo.updatePriority >= 4 ||
          !updateInfo.flexibleUpdateAllowed ||
          (updateInfo.clientVersionStalenessDays ?? 0) >= 7;

      if (shouldForceImmediateUpdate && updateInfo.immediateUpdateAllowed) {
        await InAppUpdate.performImmediateUpdate();
        return;
      }

      if (updateInfo.flexibleUpdateAllowed) {
        final AppUpdateResult result = await InAppUpdate.startFlexibleUpdate();

        if (result == AppUpdateResult.success) {
          await InAppUpdate.completeFlexibleUpdate();
        }
      }
    } catch (e) {
      debugPrint('Play Store update check failed: $e');
    } finally {
      _isCheckingForUpdate = false;
    }
  }
}
