import 'package:d360captain/helper/extension_helper.dart';
import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';

/// Redesigned Hero status card inspired by top service marketplace apps.
/// Displays booking status badge, readable ID, schedule, and quick payment indicator.
class BookingInformationView extends StatelessWidget {
  final BookingDetailsContent bookingDetails;
  final bool isSubBooking;
  const BookingInformationView({super.key, required this.bookingDetails, required this.isSubBooking});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<BookingDetailsController>(builder: (ctrl) {
      final Color primary = Theme.of(context).primaryColor;
      final bool isDark = Get.isDarkMode;
      final String status = bookingDetails.bookingStatus ?? 'pending';
      final bool isPaid = bookingDetails.isPaid == 1;

      // Dynamic status color mapping
      final Color statusColor = context.customThemeColors.buttonTextColorMap[status] ?? primary;
      final Color statusBg = statusColor.withValues(alpha: isDark ? 0.18 : 0.10);

      // Icon for booking status
      IconData statusIcon = Icons.info_outline_rounded;
      if (status == 'pending') {
        statusIcon = Icons.hourglass_top_rounded;
      } else if (status == 'accepted') {
        statusIcon = Icons.thumb_up_alt_rounded;
      } else if (status == 'ongoing') {
        statusIcon = Icons.autorenew_rounded;
      } else if (status == 'completed') {
        statusIcon = Icons.check_circle_rounded;
      } else if (status == 'canceled') {
        statusIcon = Icons.cancel_rounded;
      }

      return Container(
        margin: const EdgeInsets.symmetric(
          horizontal: Dimensions.paddingSizeDefault,
          vertical: Dimensions.paddingSizeSmall,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Theme.of(context).cardColor,
          border: Border.all(
            color: isDark ? Colors.white.withValues(alpha: 0.08) : const Color(0xFFF1F5F9),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: isDark ? Colors.black.withValues(alpha: 0.18) : const Color(0x0A000000),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            // ── Top Gradient Status Header Banner ──────────────────────────
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: Dimensions.paddingSizeDefault,
                vertical: Dimensions.paddingSizeSmall + 2,
              ),
              decoration: BoxDecoration(
                color: statusBg,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
              ),
              child: Row(
                children: [
                  Icon(statusIcon, size: 18, color: statusColor),
                  const SizedBox(width: 8),
                  Text(
                    status.trTitle,
                    style: robotoBold.copyWith(
                      fontSize: 13,
                      color: statusColor,
                    ),
                  ),
                  const Spacer(),
                  // Quick Payment Status Badge
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                    decoration: BoxDecoration(
                      color: isPaid
                          ? Colors.green.withValues(alpha: 0.12)
                          : Theme.of(context).colorScheme.error.withValues(alpha: 0.10),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isPaid
                            ? Colors.green.withValues(alpha: 0.25)
                            : Theme.of(context).colorScheme.error.withValues(alpha: 0.25),
                        width: 0.8,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          isPaid ? Icons.check_circle_outline_rounded : Icons.pending_rounded,
                          size: 11,
                          color: isPaid ? Colors.green : Theme.of(context).colorScheme.error,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          isPaid ? 'paid'.trTitle : 'unpaid'.trTitle,
                          style: robotoMedium.copyWith(
                            fontSize: 11,
                            color: isPaid ? Colors.green : Theme.of(context).colorScheme.error,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // ── Main Card Body ──────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Booking ID & Sub-booking indicator
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.receipt_long_rounded,
                        size: 16,
                        color: primary.withValues(alpha: 0.7),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Booking ID #',
                        style: robotoRegular.copyWith(
                          fontSize: 13,
                          color: Theme.of(context).hintColor,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          '${bookingDetails.readableId}',
                          overflow: TextOverflow.ellipsis,
                          style: robotoBold.copyWith(
                            fontSize: 18,
                            color: Theme.of(context).textTheme.bodyLarge!.color,
                          ),
                        ),
                      ),
                      if (isSubBooking) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: Colors.blue.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Colors.blue.withValues(alpha: 0.25),
                              width: 0.8,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.repeat_rounded, color: Colors.blue, size: 11),
                              const SizedBox(width: 3),
                              Text(
                                'Repeat Service',
                                style: robotoMedium.copyWith(
                                  fontSize: 10,
                                  color: Colors.blue,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),

                  const SizedBox(height: 14),
                  Divider(
                    height: 1,
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.08)
                        : const Color(0xFFF1F5F9),
                  ),
                  const SizedBox(height: 14),

                  // Dates Grid / List
                  _InfoRow(
                    icon: Icons.calendar_today_rounded,
                    label: 'booking_date'.trTitle,
                    value: DateConverter.dateMonthYearTime(
                      DateConverter.isoUtcStringToLocalDate(bookingDetails.createdAt!),
                    ),
                    primary: primary,
                  ),

                  if (bookingDetails.serviceSchedule != null) ...[
                    const SizedBox(height: 10),
                    _InfoRow(
                      icon: Icons.schedule_rounded,
                      label: 'scheduled_date'.trTitle,
                      value: DateConverter.dateMonthYearTime(
                        DateTime.tryParse(bookingDetails.serviceSchedule!),
                      ),
                      primary: primary,
                      valueColor: primary,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      );
    });
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color primary;
  final Color? valueColor;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.primary,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            color: primary.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 14, color: primary),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: robotoRegular.copyWith(
                  fontSize: 11,
                  color: Theme.of(context).hintColor,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: robotoMedium.copyWith(
                  fontSize: 13,
                  color: valueColor ?? Theme.of(context).textTheme.bodyLarge!.color,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

