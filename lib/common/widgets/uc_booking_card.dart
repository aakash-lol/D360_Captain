import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/styles.dart';
import 'package:d360captain/common/widgets/uc_avatar.dart';
import 'package:d360captain/common/widgets/uc_status_chip.dart';

/// UC/Uber-driver-style booking row card.
/// Used in booking lists (pending, accepted, ongoing, etc.)
class UcBookingCard extends StatelessWidget {
  final String customerName;
  final String? customerImageUrl;
  final String serviceName;
  final String time;
  final String? address;
  final String price;
  final String status;
  final VoidCallback? onTap;

  const UcBookingCard({
    super.key,
    required this.customerName,
    this.customerImageUrl,
    required this.serviceName,
    required this.time,
    this.address,
    required this.price,
    required this.status,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Get.isDarkMode;
    final bg = isDark ? D360Colors.darkCard : Colors.white;
    final border = isDark ? D360Colors.cardBorderDark : D360Colors.cardBorder;
    final textPrimary = isDark ? D360Colors.textPrimaryDark : D360Colors.textPrimaryLight;
    final textSecondary = isDark ? D360Colors.textSecondaryDark : D360Colors.textSecondaryLight;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 10),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: border, width: 1),
          boxShadow: isDark ? null : ucCardShadow,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Customer avatar
            UcAvatar(
              imageUrl: customerImageUrl,
              name: customerName,
              radius: 24,
            ),

            const SizedBox(width: 12),

            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top row: customer name + status
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          customerName,
                          style: robotoBold.copyWith(
                            fontSize: 14,
                            color: textPrimary,
                            fontWeight: FontWeight.w700,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      UcStatusChip(status: status),
                    ],
                  ),

                  const SizedBox(height: 4),

                  // Service name
                  Text(
                    serviceName,
                    style: ucLabelSm.copyWith(
                      color: textSecondary,
                      fontSize: 12,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: 6),

                  // Bottom row: time + price
                  Row(
                    children: [
                      Icon(Icons.access_time_rounded,
                          size: 12, color: textSecondary),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          time,
                          style: ucLabelSm.copyWith(
                              color: textSecondary, fontSize: 11),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        price,
                        style: robotoBold.copyWith(
                          fontSize: 14,
                          color: textPrimary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),

                  // Optional address
                  if (address != null && address!.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.location_on_outlined,
                            size: 12, color: textSecondary),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            address!,
                            style: ucLabelSm.copyWith(
                                color: textSecondary, fontSize: 11),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),

            // Chevron
            const SizedBox(width: 8),
            Icon(
              Icons.chevron_right_rounded,
              color: textSecondary,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
