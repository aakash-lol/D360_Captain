
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/d360_gradients.dart';
import 'package:get/get.dart';

class CustomButton extends StatelessWidget {
  final Function()? onPressed;
  final bool? transparent;
  final EdgeInsets? margin;
  final double? height;
  final double? width;
  final double? fontSize;
  final double? radius;
  final IconData? icon;
  final Color? color;
  final String btnTxt;
  final bool isLoading;
  final bool isShowLoadingButton;
  final bool showBorder;
  final Color? textColor;
  const CustomButton({super.key, this.onPressed, this.transparent = false, this.margin, this.width, this.height, this.color,
    this.fontSize, this.radius = 12, this.icon, required this.btnTxt, this.isLoading = false,
    this.isShowLoadingButton = true,
    this.showBorder = false, this.textColor
  });

  @override
  Widget build(BuildContext context) {
    final bool isPrimary = !(transparent ?? false) && color == null;
    final gold = Theme.of(context).primaryColor;
    final fgColor = textColor ?? (transparent == true ? gold : (isPrimary ? Colors.white : Colors.black));
    final indicatorColor = transparent == true ? gold : (isPrimary ? Colors.white : Colors.black);

    return Center(
      child: SizedBox(
        width: width ?? Dimensions.webMaxWidth,
        child: Padding(
          padding: margin ?? EdgeInsets.zero,
          child: GestureDetector(
            onTap: (!isLoading && onPressed != null) ? onPressed : null,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 120),
              height: height ?? 48,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                gradient: isPrimary && onPressed != null ? D360Gradients.gold : null,
                color: isPrimary && onPressed != null
                    ? null  // gradient and color cannot both be set
                    : onPressed == null
                        ? Theme.of(context).disabledColor
                        : transparent == true
                            ? Colors.transparent
                            : (color ?? Colors.transparent),
                borderRadius: BorderRadius.circular(radius!),
                border: (showBorder || transparent == true)
                    ? Border.all(color: gold.withValues(alpha: 0.6), width: 1.5)
                    : null,
                boxShadow: isPrimary && onPressed != null
                    ? const [BoxShadow(color: D360Colors.goldGlow, blurRadius: 10, offset: Offset(0, 4))]
                    : null,
              ),
              child: Padding(
                padding: isLoading
                    ? const EdgeInsets.only(right: Dimensions.paddingSizeSmall)
                    : EdgeInsets.zero,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (isShowLoadingButton && isLoading)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
                        child: SizedBox(
                          height: fontSize ?? Dimensions.fontSizeDefault,
                          width: fontSize ?? Dimensions.fontSizeDefault,
                          child: CircularProgressIndicator(color: indicatorColor, strokeWidth: 2),
                        ),
                      )
                    else
                      const SizedBox(),

                    if (icon != null && !isLoading)
                      Padding(
                        padding: const EdgeInsets.only(right: Dimensions.paddingSizeExtraSmall),
                        child: Icon(icon, color: fgColor, size: fontSize ?? Dimensions.fontSizeLarge),
                      ),

                    Flexible(
                      child: Text(
                        isLoading ? 'loading'.tr : btnTxt,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        style: robotoMedium.copyWith(
                          color: fgColor,
                          fontSize: fontSize ?? Dimensions.fontSizeLarge,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
  