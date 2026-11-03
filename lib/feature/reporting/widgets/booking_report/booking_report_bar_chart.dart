import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/styles.dart';
import 'package:d360captain/helper/extension_helper.dart';
import 'package:get/get.dart';
import 'package:graphic/graphic.dart';

/// D360 Booking Statistics Bar Chart Widget
class BookingReportBarChart extends StatelessWidget {
  const BookingReportBarChart({super.key});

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
                        : D360Colors.blue50,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.bar_chart_rounded,
                    size: 18,
                    color: D360Colors.brandBlue,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  "booking_statistics".trTitle,
                  style: d360H3.copyWith(
                    color: isDark
                        ? D360Colors.textPrimaryDark
                        : D360Colors.textPrimaryLight,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            SizedBox(
              height: 200,
              child: Chart(
                data: Get.find<BookingReportController>().barChartData.isNotEmpty
                    ? Get.find<BookingReportController>().barChartData
                    : basicData,
                variables: {
                  'Timeline': Variable(
                    accessor: (Map map) => map['timeline'] as String,
                  ),
                  'Amount': Variable(
                    accessor: (Map map) => map['Amount'] as num,
                  ),
                  'Tax amount': Variable(
                    accessor: (Map map) => map['tax'] as String,
                  ),
                  'Admin commission': Variable(
                    accessor: (Map map) => map['commission'] as String,
                  ),
                },
                marks: [
                  IntervalMark(
                    color: ColorEncode(value: D360Colors.brandBlue),
                  ),
                ],
                axes: [
                  Defaults.horizontalAxis,
                  Defaults.verticalAxis,
                ],
                selections: {'tap': PointSelection(dim: Dim.x)},
                tooltip: TooltipGuide(
                  backgroundColor: isDark ? D360Colors.darkElevated : Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

const basicData = [
  {'timeline': '2022', 'Amount': 0, 'tax': '0', 'commission': "0"},
  {'timeline': '2024', 'Amount': 0, 'tax': '0', 'commission': "0"},
  {'timeline': '2026', 'Amount': 0, 'tax': '0', 'commission': "0"},
  {'timeline': '2028', 'Amount': 0, 'tax': '0', 'commission': "0"},
  {'timeline': '2030', 'Amount': 0, 'tax': '0', 'commission': "0"},
];