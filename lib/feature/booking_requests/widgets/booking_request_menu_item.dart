import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/helper/extension_helper.dart';

/// UC-style horizontal scrollable filter tab pill for booking requests.
class BookingRequestMenuItem extends GetView<BookingRequestController> {
  const BookingRequestMenuItem({
    super.key,
    required this.title,
    this.index,
    required this.bookingCount,
  });

  final String title;
  final int? index;
  final BookingCount? bookingCount;

  @override
  Widget build(BuildContext context) {
    final isSelected = controller.currentIndex == index;


    final int count = _getCount();

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? D360Colors.brandBlue : D360Colors.surfaceElevated,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isSelected ? D360Colors.brandBlue : D360Colors.cardBorder,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            title.trTitle,
            style: ucCaption.copyWith(
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected ? Colors.white : D360Colors.textSecondaryLight,
            ),
          ),
          if (bookingCount != null && count > 0) ...[
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: isSelected
                    ? Colors.white.withValues(alpha: 0.25)
                    : D360Colors.cardBorder,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '$count',
                style: ucCaption.copyWith(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: isSelected ? Colors.white : D360Colors.textPrimaryLight,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  int _getCount() {
    if (bookingCount == null) return 0;
    final total = (bookingCount!.pending ?? 0) +
        (bookingCount!.accepted ?? 0) +
        (bookingCount!.ongoing ?? 0) +
        (bookingCount!.completed ?? 0) +
        (bookingCount!.canceled ?? 0);

    switch (title.toLowerCase()) {
      case 'all':
        return total;
      case 'accepted':
        return bookingCount!.accepted ?? 0;
      case 'ongoing':
        return bookingCount!.ongoing ?? 0;
      case 'completed':
        return bookingCount!.completed ?? 0;
      case 'canceled':
        return bookingCount!.canceled ?? 0;
      default:
        return bookingCount!.pending ?? 0;
    }
  }
}