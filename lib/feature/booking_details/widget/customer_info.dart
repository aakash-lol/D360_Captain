import 'package:d360captain/helper/extension_helper.dart';
import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';

/// Task 5 – Premium customer information card.
/// Shows customer avatar, name, phone (tap-to-call), and service address.
class BookingDetailsCustomerInfo extends StatelessWidget {
  final BookingDetailsContent bookingDetails;
  const BookingDetailsCustomerInfo({super.key, required this.bookingDetails});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Get.isDarkMode;
    final Color primary = Theme.of(context).primaryColor;

    final String name = bookingDetails.serviceAddress?.contactPersonName ??
        bookingDetails.subBooking?.serviceAddress?.contactPersonName ??
        '${bookingDetails.customer?.firstName ?? ''} ${bookingDetails.customer?.lastName ?? ''}'
            .trim();

    final String phone = bookingDetails.serviceAddress?.contactPersonNumber ??
        bookingDetails.subBooking?.serviceAddress?.contactPersonNumber ??
        bookingDetails.customer?.phone ??
        bookingDetails.customer?.email ??
        '';

    final String image = bookingDetails.customer?.profileImageFullPath ??
        bookingDetails.subBooking?.customer?.profileImageFullPath ??
        '';

    final String address = bookingDetails.serviceAddress?.address ??
        bookingDetails.subBooking?.serviceAddress?.address ??
        'Address Not Found';

    return GetBuilder<BookingDetailsController>(
      builder: (ctrl) {
        return Container(
          margin: const EdgeInsets.symmetric(
            horizontal: Dimensions.paddingSizeDefault,
            vertical: Dimensions.paddingSizeSmall,
          ),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isDark ? Colors.white.withValues(alpha: 0.08) : const Color(0xFFF1F5F9),
              width: 0.8,
            ),
            boxShadow: [
              BoxShadow(
                color: isDark ? Colors.black.withValues(alpha: 0.18) : const Color(0x0A000000),
                blurRadius: 12,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Section header ─────────────────────────────────────────
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: primary.withValues(alpha: 0.10),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(Icons.person_rounded, size: 14, color: primary),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'customer_info'.trTitle,
                      style: robotoBold.copyWith(
                        fontSize: 14,
                        color: primary,
                      ),
                    ),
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

                // ── Customer card ──────────────────────────────────────────
                BottomCard(
                  name: name,
                  phone: phone,
                  image: image,
                  address: address,
                  onCall: phone.isNotEmpty
                      ? () => launchUrl(
                            Uri(scheme: 'tel', path: phone),
                            mode: LaunchMode.externalApplication,
                          )
                      : null,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
