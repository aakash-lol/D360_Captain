import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/styles.dart';
import 'package:d360captain/helper/extension_helper.dart';
import 'package:d360captain/feature/reporting/model/booking_report_model.dart';
import 'package:get/get.dart';

/// D360 Premium Booking Report List View
/// Completely rebuilt from raw Theme.of(context) to D360 design system.
class BookingReportListView extends StatelessWidget {
  final List<BookingFilterData> bookingFilterData;

  const BookingReportListView({super.key, required this.bookingFilterData});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<BookingReportController>(
        builder: (bookingReportController) {
      final isDark = Get.isDarkMode;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),

          if (bookingFilterData.isNotEmpty) ...[
            // Section header row with status filter
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 3,
                        height: 14,
                        decoration: BoxDecoration(
                          color: D360Colors.brandBlue,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'booking_list'.trTitle,
                        style: d360H3.copyWith(
                          color: isDark
                              ? D360Colors.textPrimaryDark
                              : D360Colors.textPrimaryLight,
                        ),
                      ),
                    ],
                  ),
                  // Status Filter Dropdown
                  _StatusFilterChip(
                    isDark: isDark,
                    selectedValue: bookingReportController.selectedBookingStatus,
                    options: bookingReportController.bookingStatus,
                    onSelected: (value) async {
                      bookingReportController.setSelectedDropdownValue(
                          value, type: 'booking_status');
                      await bookingReportController.getBookingReportData(1);
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Booking list
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: bookingFilterData.length,
              itemBuilder: (context, index) {
                return BookingReportListItem(
                  bookingFilterData: bookingFilterData[index],
                  isDark: isDark,
                );
              },
            ),
          ] else
            SizedBox(
              height: Get.height * 0.33,
              child: const Center(
                child: NoDataScreen(text: "", type: NoDataType.others),
              ),
            ),

          if (bookingReportController.isLoading)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Center(
                child: CircularProgressIndicator(
                  color: D360Colors.brandBlue,
                  strokeWidth: 2,
                ),
              ),
            ),

          const SizedBox(height: 24),
        ],
      );
    });
  }
}

// ── Status Filter Chip ─────────────────────────────────────────────────────────
class _StatusFilterChip extends StatelessWidget {
  final bool isDark;
  final String? selectedValue;
  final List<String> options;
  final ValueChanged<String> onSelected;

  const _StatusFilterChip({
    required this.isDark,
    required this.selectedValue,
    required this.options,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      onSelected: onSelected,
      color: isDark ? D360Colors.darkCard : Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      itemBuilder: (BuildContext context) {
        return options.map((String value) {
          return PopupMenuItem<String>(
            value: value,
            child: Text(
              value.trTitle,
              style: d360Body.copyWith(
                color: isDark
                    ? D360Colors.textPrimaryDark
                    : D360Colors.textPrimaryLight,
              ),
            ),
          );
        }).toList();
      },
      child: Container(
        padding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isDark ? D360Colors.darkSurfaceVariant : D360Colors.blue50,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isDark
                ? D360Colors.cardBorderDark
                : D360Colors.brandBlue.withValues(alpha: 0.3),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              (selectedValue ?? 'all').trTitle,
              style: d360Caption.copyWith(
                color: isDark ? Colors.white : D360Colors.brandBlue,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 16,
              color: isDark ? Colors.white70 : D360Colors.brandBlue,
            ),
          ],
        ),
      ),
    );
  }
}

// ── Booking Report List Item ───────────────────────────────────────────────────
class BookingReportListItem extends StatelessWidget {
  final BookingFilterData bookingFilterData;
  final bool isDark;

  const BookingReportListItem({
    super.key,
    required this.bookingFilterData,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final isPaid = bookingFilterData.isPaid == 1;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: isDark ? D360Colors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isDark ? D360Colors.cardBorderDark : D360Colors.cardBorder,
        ),
        boxShadow: isDark ? null : ucCardShadow,
      ),
      child: InkWell(
        onTap: () {
          if (bookingFilterData.id != null) {
            Get.toNamed(RouteHelper.getBookingDetailsRoute(bookingId: bookingFilterData.id!));
          }
        },
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top row: booking ID + customer name
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Booking ID
                Row(
                  children: [
                    Text(
                      'booking_id'.trTitle + ' ',
                      style: d360Caption.copyWith(
                        color: isDark
                            ? D360Colors.textSecondaryDark
                            : D360Colors.textSecondaryLight,
                      ),
                    ),
                    Text(
                      '#${bookingFilterData.readableId}',
                      style: d360Label.copyWith(
                        color: D360Colors.brandBlue,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                // Customer name
                Expanded(
                  child: Text(
                    '${bookingFilterData.customer?.firstName ?? ''} ${bookingFilterData.customer?.lastName ?? ''}',
                    style: d360Label.copyWith(
                      color: isDark
                          ? D360Colors.textPrimaryDark
                          : D360Colors.textPrimaryLight,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.end,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),

            // Date
            if (bookingFilterData.createdAt != null)
              Text(
                DateConverter.dateMonthYearLocalTime(
                    DateTime.parse(bookingFilterData.createdAt!)),
                style: d360Caption.copyWith(
                  color: isDark
                      ? D360Colors.textSecondaryDark
                      : D360Colors.textSecondaryLight,
                ),
              ),

            const SizedBox(height: 10),

            // Amount row
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: isDark
                    ? D360Colors.blackBase.withValues(alpha: 0.3)
                    : D360Colors.backgroundGray,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text(
                        'total_booking_amount'.trTitle,
                        style: d360Caption.copyWith(
                          color: isDark
                              ? D360Colors.textSecondaryDark
                              : D360Colors.textSecondaryLight,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: isPaid
                              ? (isDark
                                  ? D360Colors.darkCompletedBg
                                  : D360Colors.completedBg)
                              : (isDark
                                  ? D360Colors.darkCancelledBg
                                  : D360Colors.cancelledBg),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          isPaid ? 'paid'.trTitle : 'unpaid'.trTitle,
                          style: d360Caption.copyWith(
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                            color: isPaid
                                ? (isDark
                                    ? D360Colors.darkCompletedText
                                    : D360Colors.completedText)
                                : (isDark
                                    ? D360Colors.darkCancelledText
                                    : D360Colors.cancelledText),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    PriceConverter.convertPrice(double.tryParse(
                        bookingFilterData.totalBookingAmount.toString())),
                    style: d360H3.copyWith(
                      color: D360Colors.brandBlue,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
}
