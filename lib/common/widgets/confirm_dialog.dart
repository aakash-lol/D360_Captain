import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/styles.dart';

/// D360 Executive Confirmation Dialog
class ConfirmationDialog extends StatelessWidget {
  final String? icon;
  final double iconSize;
  final Icon? iconWidget;
  final String? title;
  final String? description;
  final Color? yesButtonColor;
  final Function()? onYesPressed;
  final String? noButtonText;
  final String? yesButtonText;
  final Color? noTextColor;
  final Color? yesTextColor;
  final Color? noButtonColor;
  final Widget? customButton;
  final Function? onNoPressed;
  final bool isLoading;

  const ConfirmationDialog({
    super.key,
    this.icon,
    this.iconSize = 48,
    this.title,
    this.description,
    this.onYesPressed,
    this.onNoPressed,
    this.yesButtonColor = D360Colors.error,
    this.isLoading = false,
    this.iconWidget,
    this.noTextColor,
    this.yesTextColor,
    this.noButtonColor,
    this.noButtonText,
    this.yesButtonText,
    this.customButton,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Get.isDarkMode;

    return Dialog(
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      backgroundColor: isDark ? D360Colors.darkCard : Colors.white,
      clipBehavior: Clip.antiAliasWithSaveLayer,
      child: Container(
        width: 380,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isDark ? D360Colors.darkCard : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark ? D360Colors.cardBorderDark : D360Colors.cardBorder,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
            if (iconWidget != null || icon != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: iconWidget ??
                    Image.asset(
                      icon!,
                      width: iconSize,
                      height: iconSize,
                      errorBuilder: (_, __, ___) => Icon(
                        Icons.info_outline_rounded,
                        size: 40,
                        color: isDark ? Colors.white : D360Colors.brandBlue,
                      ),
                    ),
              ),

            if (title != null)
              Text(
                title!.tr,
                textAlign: TextAlign.center,
                style: d360H2.copyWith(
                  color: isDark
                      ? D360Colors.textPrimaryDark
                      : D360Colors.textPrimaryLight,
                ),
              ),

            if (description != null) ...[
              const SizedBox(height: 8),
              Text(
                description!.tr,
                textAlign: TextAlign.center,
                style: d360Body.copyWith(
                  color: isDark
                      ? D360Colors.textSecondaryDark
                      : D360Colors.textSecondaryLight,
                ),
              ),
            ],

            const SizedBox(height: 20),

            customButton ??
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () =>
                            onNoPressed != null ? onNoPressed!() : Get.back(),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          side: BorderSide(
                            color: isDark
                                ? D360Colors.cardBorderDark
                                : D360Colors.cardBorder,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          noButtonText?.tr ?? 'no'.tr,
                          style: d360Button.copyWith(
                            color: noTextColor ??
                                (isDark
                                    ? D360Colors.textSecondaryDark
                                    : D360Colors.textSecondaryLight),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () =>
                            onYesPressed != null ? onYesPressed!() : Get.back(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              yesButtonColor ?? D360Colors.brandBlue,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: isLoading
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(
                                yesButtonText?.tr ?? 'yes'.tr,
                                style: d360Button.copyWith(
                                    color: yesTextColor ?? Colors.white),
                              ),
                      ),
                    ),
                  ],
                ),
          ],
        ),
      ),
    ),
  );
}
}