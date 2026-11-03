import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:d360captain/utils/d360_colors.dart';

/// UC-style shimmer loading placeholder for stat cards.
class UcStatCardShimmer extends StatelessWidget {
  final int count;
  const UcStatCardShimmer({super.key, this.count = 4});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      runSpacing: 12,
      spacing: 12,
      children: List.generate(
        count,
        (_) => SizedBox(
          width: (MediaQuery.of(context).size.width - 42) / 2,
          child: _ShimmerBox(height: 100),
        ),
      ),
    );
  }
}

/// UC-style shimmer loading placeholder for booking list cards.
class UcBookingListShimmer extends StatelessWidget {
  final int count;
  const UcBookingListShimmer({super.key, this.count = 6});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
        count,
        (_) => Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: _ShimmerBox(height: 90),
        ),
      ),
    );
  }
}

/// UC-style shimmer placeholder for a chat list row.
class UcChatListShimmer extends StatelessWidget {
  final int count;
  const UcChatListShimmer({super.key, this.count = 6});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(count, (i) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Row(
            children: [
              _ShimmerBox(height: 48, width: 48, borderRadius: 24),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _ShimmerBox(height: 14, width: 140),
                    const SizedBox(height: 6),
                    _ShimmerBox(height: 11, width: 200),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              _ShimmerBox(height: 11, width: 40),
            ],
          ),
        );
      }),
    );
  }
}

/// Generic shimmer box.
class _ShimmerBox extends StatelessWidget {
  final double height;
  final double? width;
  final double borderRadius;

  const _ShimmerBox({
    required this.height,
    this.width,
    this.borderRadius = 12,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade200,
      highlightColor: Colors.grey.shade100,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }
}
