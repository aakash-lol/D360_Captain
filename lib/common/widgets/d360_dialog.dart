import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:d360captain/utils/d360_colors.dart';

/// A themed dialog helper + bottom-sheet helper for D360.
class D360Dialog {
  D360Dialog._();

  static Future<T?> show<T>({
    required Widget child,
    bool barrierDismissible = true,
  }) {
    return Get.dialog<T>(
      Dialog(
        backgroundColor: Get.context != null ? Theme.of(Get.context!).cardColor : D360Colors.darkCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(
            color: D360Colors.goldDark.withValues(alpha: 0.15),
            width: 1,
          ),
        ),
        insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
        child: child,
      ),
      barrierDismissible: barrierDismissible,
    );
  }
}

class D360BottomSheet {
  D360BottomSheet._();

  static Future<T?> show<T>({
    required Widget child,
    bool isScrollControlled = true,
  }) {
    return Get.bottomSheet<T>(
      Container(
        decoration: BoxDecoration(
          color: Get.context != null ? Theme.of(Get.context!).cardColor : D360Colors.darkCard,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: D360Colors.goldDark.withValues(alpha: 0.40),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 8),
            child,
          ],
        ),
      ),
      isScrollControlled: isScrollControlled,
    );
  }
}
