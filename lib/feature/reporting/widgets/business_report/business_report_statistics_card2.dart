import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/styles.dart';
import 'package:get/get.dart';

class BusinessReportStatisticsCard2 extends StatelessWidget {
  final bool withCurrencySymbol;
  final String icon;
  final String titleAmount;
  final String title;
  final String subtitle1;
  final String subtitle2;
  final String? subtitle3;
  final String? subtitle4;
  final String subtitleAmount1;
  final String subtitleAmount2;
  final String? subtitleAmount3;
  final String? subtitleAmount4;

  const BusinessReportStatisticsCard2({
    super.key,
    required this.icon,
    required this.titleAmount,
    required this.title,
    required this.subtitle1,
    required this.subtitle2,
    this.subtitle3,
    required this.subtitleAmount1,
    required this.subtitleAmount2,
    this.subtitleAmount3,
    required this.withCurrencySymbol,
    this.subtitle4,
    this.subtitleAmount4,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Get.isDarkMode;
    // Build subtitle list dynamically
    final subs = <Map<String, dynamic>>[
      {'amount': subtitleAmount1, 'label': subtitle1, 'color': const Color(0xFFDC2626)},
      {'amount': subtitleAmount2, 'label': subtitle2, 'color': const Color(0xFF0052FF)},
      if (subtitle3 != null)
        {'amount': subtitleAmount3 ?? '0', 'label': subtitle3!, 'color': const Color(0xFF059669)},
      if (subtitle4 != null)
        {'amount': subtitleAmount4 ?? '0', 'label': subtitle4!, 'color': const Color(0xFF7C3AED)},
    ];

    // Dynamic width: 160 per sub + padding, min 240
    final cardWidth = (subs.length * 100.0 + 140.0).clamp(260.0, 400.0);

    return Container(
      width: cardWidth,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: isDark
            ? D360Colors.darkSurfaceVariant
            : const Color(0xFFEFF6FF),
        border: Border.all(
          color: isDark
              ? D360Colors.cardBorderDark
              : const Color(0xFF0052FF).withValues(alpha: 0.15),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header row: icon + title/amount
          Row(
            children: [
              Image.asset(icon, width: 32, height: 32),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      withCurrencySymbol
                          ? PriceConverter.convertPrice(double.tryParse(titleAmount))
                          : titleAmount,
                      style: robotoBold.copyWith(
                        fontSize: 15,
                        color: isDark
                            ? D360Colors.textPrimaryDark
                            : D360Colors.textPrimaryLight,
                        fontWeight: FontWeight.w700,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      title.tr,
                      style: robotoRegular.copyWith(
                        fontSize: 11,
                        color: isDark
                            ? D360Colors.textSecondaryDark
                            : D360Colors.textSecondaryLight,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          // Subtitle row — each item takes equal space via Expanded
          Row(
            children: subs.asMap().entries.map((entry) {
              final s = entry.value;
              final isLast = entry.key == subs.length - 1;
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(right: isLast ? 0 : 6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        withCurrencySymbol
                            ? PriceConverter.convertPrice(
                                double.tryParse(s['amount'] as String),
                                isShowLongPrice: true)
                            : (s['amount'] as String),
                        style: robotoBold.copyWith(
                          fontSize: 12,
                          color: (s['color'] as Color).withValues(alpha: 0.9),
                          fontWeight: FontWeight.w700,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        (s['label'] as String).tr,
                        style: robotoRegular.copyWith(
                          fontSize: 10,
                          color: isDark
                              ? D360Colors.textSecondaryDark
                              : D360Colors.textSecondaryLight,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class SubTitleView extends StatelessWidget {
  final String amount;
  final String subTitle;
  final Color titleColor;
  final bool withCurrencySymbol;
  const SubTitleView({
    super.key,
    required this.amount,
    required this.subTitle,
    required this.titleColor,
    required this.withCurrencySymbol,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            withCurrencySymbol
                ? PriceConverter.convertPrice(double.tryParse(amount),
                    isShowLongPrice: true)
                : amount,
            style: robotoBold.copyWith(
              fontSize: 12,
              color: titleColor.withValues(alpha: 0.85),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            subTitle.tr,
            style: robotoRegular.copyWith(
              fontSize: 10,
              color: Theme.of(context)
                  .textTheme
                  .bodyLarge!
                  .color!
                  .withValues(alpha: 0.5),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
