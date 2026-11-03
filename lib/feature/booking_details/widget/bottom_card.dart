import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';

/// Task 5 – Redesigned BottomCard.
/// Uses a horizontal layout: avatar on the left, name + phone + address on the right.
/// Optional [onCall] callback shows a tap-to-call action button.
class BottomCard extends StatelessWidget {
  const BottomCard({
    super.key,
    required this.name,
    required this.phone,
    required this.image,
    this.address,
    this.onCall,
  });

  final String name;
  final String phone;
  final String image;
  final String? address;
  final VoidCallback? onCall;

  @override
  Widget build(BuildContext context) {
    final bool isDark = Get.isDarkMode;
    final Color primary = Theme.of(context).primaryColor;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: isDark
            ? Colors.white.withValues(alpha: 0.05)
            : primary.withValues(alpha: 0.04),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.08)
              : primary.withValues(alpha: 0.10),
          width: 0.8,
        ),
      ),
      child: Row(
        children: [
          // Avatar
          ClipRRect(
            borderRadius: BorderRadius.circular(40),
            child: CustomImage(
              height: 52,
              width: 52,
              image: image,
              placeholder: Images.userPlaceHolder,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 14),

          // Name + phone + optional address
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name.isNotEmpty ? name : '—',
                  style: robotoBold.copyWith(
                    fontSize: Dimensions.fontSizeDefault,
                    color: Theme.of(context).textTheme.bodyLarge!.color,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),

                if (phone.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(
                        Icons.phone_rounded,
                        size: 13,
                        color: Theme.of(context).hintColor,
                      ),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          phone,
                          style: robotoRegular.copyWith(
                            fontSize: 13,
                            color: Theme.of(context).textTheme.bodyLarge!.color!
                                .withValues(alpha: 0.7),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],

                if (address != null && address!.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.location_on_rounded,
                        size: 13,
                        color: Theme.of(context).hintColor,
                      ),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          address!,
                          style: robotoRegular.copyWith(
                            fontSize: 12,
                            color: Theme.of(context).hintColor,
                            height: 1.4,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),

          // Optional call button
          if (onCall != null) ...[
            const SizedBox(width: 8),
            GestureDetector(
              onTap: onCall,
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.green.withValues(alpha: 0.12),
                  border: Border.all(
                    color: Colors.green.withValues(alpha: 0.25),
                    width: 0.8,
                  ),
                ),
                child: const Icon(
                  Icons.call_rounded,
                  color: Colors.green,
                  size: 18,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}