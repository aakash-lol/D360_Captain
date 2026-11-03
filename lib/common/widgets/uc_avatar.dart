import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:d360captain/utils/d360_colors.dart';

/// UC-style circular avatar with optional online/offline ring indicator.
class UcAvatar extends StatelessWidget {
  final String? imageUrl;
  final String? name;
  final double radius;
  final bool showOnlineIndicator;
  final bool isOnline;

  const UcAvatar({
    super.key,
    this.imageUrl,
    this.name,
    this.radius = 22,
    this.showOnlineIndicator = false,
    this.isOnline = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Get.isDarkMode;
    final initials = _getInitials(name);

    return Stack(
      clipBehavior: Clip.none,
      children: [
        CircleAvatar(
          radius: radius,
          backgroundColor:
              isDark ? D360Colors.darkSurfaceVariant : D360Colors.surfaceElevated,
          child: (imageUrl != null && imageUrl!.isNotEmpty)
              ? ClipOval(
                  child: CachedNetworkImage(
                    imageUrl: imageUrl!,
                    width: radius * 2,
                    height: radius * 2,
                    fit: BoxFit.cover,
                    errorWidget: (_, __, ___) => _InitialsWidget(
                        initials: initials, radius: radius, isDark: isDark),
                    placeholder: (_, __) => _ShimmerPlaceholder(radius: radius),
                  ),
                )
              : _InitialsWidget(initials: initials, radius: radius, isDark: isDark),
        ),
        if (showOnlineIndicator)
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: radius * 0.55,
              height: radius * 0.55,
              decoration: BoxDecoration(
                color: isOnline ? D360Colors.onlineGreen : D360Colors.offlineGray,
                shape: BoxShape.circle,
                border: Border.all(
                  color: isDark ? D360Colors.blackBase : Colors.white,
                  width: 1.5,
                ),
              ),
            ),
          ),
      ],
    );
  }

  String _getInitials(String? name) {
    if (name == null || name.isEmpty) return '?';
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name[0].toUpperCase();
  }
}

class _InitialsWidget extends StatelessWidget {
  final String initials;
  final double radius;
  final bool isDark;

  const _InitialsWidget({
    required this.initials,
    required this.radius,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      initials,
      style: TextStyle(
        fontSize: radius * 0.6,
        fontWeight: FontWeight.w700,
        color: isDark ? D360Colors.textPrimaryDark : D360Colors.ucBlack,
      ),
    );
  }
}

class _ShimmerPlaceholder extends StatelessWidget {
  final double radius;
  const _ShimmerPlaceholder({required this.radius});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: radius * 2,
      height: radius * 2,
      color: Colors.grey.shade200,
    );
  }
}
