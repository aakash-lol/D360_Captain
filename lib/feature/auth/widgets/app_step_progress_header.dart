import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';

class AppStepProgressHeader extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final String title;
  final String? subtitle;
  final VoidCallback? onBackPressed;

  const AppStepProgressHeader({
    super.key,
    required this.currentStep,
    required this.totalSteps,
    required this.title,
    this.subtitle,
    this.onBackPressed,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Back Button & Step indicator row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (onBackPressed != null)
              IconButton(
                onPressed: onBackPressed,
                icon: const Icon(Icons.arrow_back_rounded),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              )
            else
              Text(
                '${'step'.tr} $currentStep ${'of'.tr} $totalSteps',
                style: robotoMedium.copyWith(
                  fontSize: 13,
                  color: D360Colors.blue600,
                  fontWeight: FontWeight.w600,
                ),
              ),
            Text(
              '${((currentStep / totalSteps) * 100).round()}% ${'completed'.tr}',
              style: robotoRegular.copyWith(
                fontSize: 12,
                color: isDark ? D360Colors.mediumGray : D360Colors.textSecondaryLight,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),

        // Progress bar indicators
        Row(
          children: List.generate(totalSteps, (index) {
            final isCompleted = index < currentStep;
            final isCurrent = index == currentStep - 1;

            return Expanded(
              child: Container(
                height: 4,
                margin: EdgeInsets.only(
                  right: index == totalSteps - 1 ? 0 : 6,
                ),
                decoration: BoxDecoration(
                  color: isCompleted
                      ? D360Colors.blue600
                      : isCurrent
                          ? D360Colors.blue400
                          : (isDark ? D360Colors.cardBorder : const Color(0xFFE2E8F0)),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 16),

        // Step Title
        Text(
          title,
          style: robotoBold.copyWith(
            fontSize: 22,
            color: isDark ? Colors.white : D360Colors.textPrimaryLight,
          ),
        ),
        if (subtitle != null && subtitle!.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            subtitle!,
            style: robotoRegular.copyWith(
              fontSize: 14,
              color: isDark ? D360Colors.mediumGray : D360Colors.textSecondaryLight,
            ),
          ),
        ],
      ],
    );
  }
}
