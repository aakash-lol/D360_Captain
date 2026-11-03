import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/styles.dart';
import 'package:d360captain/helper/extension_helper.dart';
import 'package:get/get.dart';
import 'package:graphic/graphic.dart';

/// D360 Executive Expense Bar Chart Widget
/// Fixed layout bug: Removed redundant nested height constraint that caused 37px bottom overflow.
class BusinessReportBarChart extends StatelessWidget {
  const BusinessReportBarChart({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Get.isDarkMode;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? D360Colors.darkCard : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark ? D360Colors.cardBorderDark : D360Colors.cardBorder,
          ),
          boxShadow: isDark ? null : ucCardShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: isDark
                        ? D360Colors.darkSurfaceVariant
                        : D360Colors.softRoseBg,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.bar_chart_rounded,
                    size: 18,
                    color: D360Colors.error,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  "expense_statistics".trTitle,
                  style: d360H3.copyWith(
                    color: isDark
                        ? D360Colors.textPrimaryDark
                        : D360Colors.textPrimaryLight,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // Fixed height chart container (NO nested Expanded height collision!)
            SizedBox(
              height: 200,
              child: Chart(
                data: Get.find<BusinessReportController>().barChartData.isNotEmpty
                    ? Get.find<BusinessReportController>().barChartData
                    : basicData,
                variables: {
                  'Timeline': Variable(
                    accessor: (Map map) => map['timeline'] as String,
                  ),
                  'Amount': Variable(
                    accessor: (Map map) => map['Amount'] as num,
                  ),
                },
                axes: [
                  Defaults.horizontalAxis,
                  Defaults.verticalAxis,
                ],
                selections: {'tap': PointSelection(dim: Dim.x)},
                tooltip: TooltipGuide(
                  backgroundColor: isDark ? D360Colors.darkElevated : Colors.white,
                ),
                marks: [
                  IntervalMark(
                    color: ColorEncode(value: D360Colors.error),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

const basicData = [
  {'timeline': '0', 'Amount': 0},
  {'timeline': '2', 'Amount': 0},
  {'timeline': '4', 'Amount': 0},
];