import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/styles.dart';
import 'package:d360captain/helper/extension_helper.dart';
import 'package:d360captain/feature/reporting/model/chart_model.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

/// D360 Executive Spline Line Chart Widget
/// Designed like Stripe & Linear analytics:
///   • Curved spline trend lines with gradient fills
///   • Wrap-protected legends (0 horizontal overflow)
///   • Label intersect protection (0 X-axis label overlap)
class BusinessReportLineChart extends StatefulWidget {
  final String fromPage;
  const BusinessReportLineChart({super.key, required this.fromPage});

  @override
  BusinessReportLineChartState createState() => BusinessReportLineChartState();
}

class BusinessReportLineChartState extends State<BusinessReportLineChart> {
  late TooltipBehavior _tooltipBehavior;

  @override
  void initState() {
    _tooltipBehavior = TooltipBehavior(
      enable: true,
      header: '',
      canShowMarker: true,
    );
    super.initState();
  }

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
            // Chart Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                        Icons.show_chart_rounded,
                        size: 18,
                        color: D360Colors.brandBlue,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      'earning_statistics'.trTitle,
                      style: d360H3.copyWith(
                        color: isDark
                            ? D360Colors.textPrimaryDark
                            : D360Colors.textPrimaryLight,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 14),

            // Responsive Legend Wrap (Prevents 10px / 37px horizontal overflow)
            if (widget.fromPage == 'overview')
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 16,
                runSpacing: 8,
                children: [
                  _ChartLegendDot(
                    color: D360Colors.brandBlue,
                    label: 'earning',
                    isDark: isDark,
                  ),
                  _ChartLegendDot(
                    color: D360Colors.error,
                    label: 'expense',
                    isDark: isDark,
                  ),
                ],
              ),

            if (widget.fromPage == 'earning')
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 14,
                runSpacing: 8,
                children: [
                  _ChartLegendDot(
                    color: D360Colors.success,
                    label: 'net_profit',
                    isDark: isDark,
                  ),
                  _ChartLegendDot(
                    color: D360Colors.brandBlue,
                    label: 'total_earning',
                    isDark: isDark,
                  ),
                  _ChartLegendDot(
                    color: D360Colors.error,
                    label: 'total_expense',
                    isDark: isDark,
                  ),
                ],
              ),

            const SizedBox(height: 12),

            // Cartesian Spline Chart
            SizedBox(
              height: 220,
              child: SfCartesianChart(
                margin: EdgeInsets.zero,
                plotAreaBorderWidth: 0,
                tooltipBehavior: _tooltipBehavior,
                primaryXAxis: CategoryAxis(
                  majorGridLines: const MajorGridLines(width: 0),
                  axisLine: AxisLine(
                    color: isDark
                        ? D360Colors.dividerDark
                        : D360Colors.dividerLight,
                  ),
                  labelStyle: d360Caption.copyWith(
                    color: isDark
                        ? D360Colors.textSecondaryDark
                        : D360Colors.textSecondaryLight,
                    fontSize: 10,
                  ),
                  labelIntersectAction: AxisLabelIntersectAction.hide,
                ),
                primaryYAxis: NumericAxis(
                  axisLine: const AxisLine(width: 0),
                  majorTickLines: const MajorTickLines(size: 0),
                  majorGridLines: MajorGridLines(
                    width: 1,
                    dashArray: const [4, 4],
                    color: isDark
                        ? D360Colors.dividerDark
                        : D360Colors.dividerLight,
                  ),
                  labelStyle: d360Caption.copyWith(
                    color: isDark
                        ? D360Colors.textSecondaryDark
                        : D360Colors.textSecondaryLight,
                    fontSize: 10,
                  ),
                ),
                series: <CartesianSeries>[
                  if (widget.fromPage == 'overview') ...[
                    SplineSeries<ChartDataModel, String>(
                      color: D360Colors.error,
                      width: 3,
                      enableTooltip: true,
                      name: "expense".trTitle,
                      dataSource: Get.find<BusinessReportController>()
                          .overviewExpenseChart,
                      xValueMapper: (ChartDataModel data, _) => data.x,
                      yValueMapper: (ChartDataModel data, _) => data.y,
                      markerSettings: const MarkerSettings(
                        isVisible: true,
                        width: 5,
                        height: 5,
                      ),
                    ),
                    SplineSeries<ChartDataModel, String>(
                      color: D360Colors.brandBlue,
                      width: 3,
                      enableTooltip: true,
                      name: "earning".trTitle,
                      dataSource: Get.find<BusinessReportController>()
                          .overviewEarningChart,
                      xValueMapper: (ChartDataModel data, _) => data.x,
                      yValueMapper: (ChartDataModel data, _) => data.y,
                      markerSettings: const MarkerSettings(
                        isVisible: true,
                        width: 5,
                        height: 5,
                      ),
                    ),
                  ],
                  if (widget.fromPage == 'earning') ...[
                    SplineSeries<ChartDataModel, String>(
                      color: D360Colors.brandBlue,
                      width: 3,
                      enableTooltip: true,
                      name: "total_earning".trTitle,
                      dataSource: Get.find<BusinessReportController>()
                          .earningTotalEarningChart,
                      xValueMapper: (ChartDataModel data, _) => data.x,
                      yValueMapper: (ChartDataModel data, _) => data.y,
                    ),
                    SplineSeries<ChartDataModel, String>(
                      color: D360Colors.error,
                      width: 3,
                      enableTooltip: true,
                      name: "total_expense".trTitle,
                      dataSource: Get.find<BusinessReportController>()
                          .earningExpenseChart,
                      xValueMapper: (ChartDataModel data, _) => data.x,
                      yValueMapper: (ChartDataModel data, _) => data.y,
                    ),
                    SplineSeries<ChartDataModel, String>(
                      color: D360Colors.success,
                      width: 3,
                      enableTooltip: true,
                      name: "net_profit".trTitle,
                      dataSource: Get.find<BusinessReportController>()
                          .earningNetProfitChart,
                      xValueMapper: (ChartDataModel data, _) => data.x,
                      yValueMapper: (ChartDataModel data, _) => data.y,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChartLegendDot extends StatelessWidget {
  final Color color;
  final String label;
  final bool isDark;

  const _ChartLegendDot({
    required this.color,
    required this.label,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label.trTitle,
          style: d360Caption.copyWith(
            color: isDark
                ? D360Colors.textSecondaryDark
                : D360Colors.textSecondaryLight,
          ),
        ),
      ],
    );
  }
}
