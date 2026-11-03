import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:d360captain/utils/d360_colors.dart';

class DashboardShimmer extends StatelessWidget {
  const DashboardShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Get.isDarkMode;
    final baseColor = isDark ? const Color(0xFF1F2937) : const Color(0xFFE2E8F0);
    final highlightColor = isDark ? const Color(0xFF374151) : const Color(0xFFF8FAFC);
    final cardBg = isDark ? D360Colors.darkCard : Colors.white;

    return Shimmer.fromColors(
      baseColor: baseColor,
      highlightColor: highlightColor,
      child: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ① Hero Insight Card Placeholder
              Container(
                height: 120,
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(height: 12, width: 100, decoration: BoxDecoration(color: baseColor, borderRadius: BorderRadius.circular(4))),
                          const SizedBox(height: 12),
                          Container(height: 24, width: 140, decoration: BoxDecoration(color: baseColor, borderRadius: BorderRadius.circular(6))),
                          const SizedBox(height: 8),
                          Container(height: 10, width: 120, decoration: BoxDecoration(color: baseColor, borderRadius: BorderRadius.circular(4))),
                        ],
                      ),
                    ),
                    Container(height: 60, width: 1, color: baseColor),
                    const SizedBox(width: 20),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(height: 44, width: 44, decoration: BoxDecoration(color: baseColor, borderRadius: BorderRadius.circular(14))),
                        const SizedBox(height: 8),
                        Container(height: 12, width: 40, decoration: BoxDecoration(color: baseColor, borderRadius: BorderRadius.circular(4))),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // ② Availability Toggle Card Placeholder
              Container(
                height: 64,
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Container(height: 40, width: 40, decoration: BoxDecoration(color: baseColor, borderRadius: BorderRadius.circular(10))),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(height: 14, width: 160, decoration: BoxDecoration(color: baseColor, borderRadius: BorderRadius.circular(4))),
                          const SizedBox(height: 6),
                          Container(height: 11, width: 180, decoration: BoxDecoration(color: baseColor, borderRadius: BorderRadius.circular(4))),
                        ],
                      ),
                    ),
                    Container(height: 28, width: 50, decoration: BoxDecoration(color: baseColor, borderRadius: BorderRadius.circular(14))),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // ③ Quick Stats 2x2 Grid Placeholder
              Container(height: 16, width: 130, decoration: BoxDecoration(color: baseColor, borderRadius: BorderRadius.circular(4))),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(child: _buildStatCardSkeleton(cardBg, baseColor)),
                  const SizedBox(width: 12),
                  Expanded(child: _buildStatCardSkeleton(cardBg, baseColor)),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(child: _buildStatCardSkeleton(cardBg, baseColor)),
                  const SizedBox(width: 12),
                  Expanded(child: _buildStatCardSkeleton(cardBg, baseColor)),
                ],
              ),
              const SizedBox(height: 24),

              // ④ Reports Banner Placeholder
              Container(
                height: 72,
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    Container(height: 44, width: 44, decoration: BoxDecoration(color: baseColor, borderRadius: BorderRadius.circular(12))),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(height: 14, width: 150, decoration: BoxDecoration(color: baseColor, borderRadius: BorderRadius.circular(4))),
                          const SizedBox(height: 6),
                          Container(height: 11, width: 200, decoration: BoxDecoration(color: baseColor, borderRadius: BorderRadius.circular(4))),
                        ],
                      ),
                    ),
                    Container(height: 28, width: 60, decoration: BoxDecoration(color: baseColor, borderRadius: BorderRadius.circular(20))),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // ⑤ Earning Chart Placeholder
              Container(
                height: 220,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              const SizedBox(height: 24),

              // ⑥ Advertisement Banner Placeholder
              Container(
                height: 120,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              const SizedBox(height: 24),

              // ⑦ Recent Bookings List Placeholder
              Container(height: 16, width: 180, decoration: BoxDecoration(color: baseColor, borderRadius: BorderRadius.circular(4))),
              const SizedBox(height: 12),
              _buildBookingCardSkeleton(cardBg, baseColor),
              const SizedBox(height: 10),
              _buildBookingCardSkeleton(cardBg, baseColor),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCardSkeleton(Color cardBg, Color baseColor) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(height: 38, width: 38, decoration: BoxDecoration(color: baseColor, borderRadius: BorderRadius.circular(10))),
              Container(height: 12, width: 12, decoration: BoxDecoration(color: baseColor, borderRadius: BorderRadius.circular(3))),
            ],
          ),
          const SizedBox(height: 12),
          Container(height: 18, width: 80, decoration: BoxDecoration(color: baseColor, borderRadius: BorderRadius.circular(4))),
          const SizedBox(height: 6),
          Container(height: 11, width: 100, decoration: BoxDecoration(color: baseColor, borderRadius: BorderRadius.circular(4))),
        ],
      ),
    );
  }

  Widget _buildBookingCardSkeleton(Color cardBg, Color baseColor) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(height: 44, width: 44, decoration: BoxDecoration(color: baseColor, shape: BoxShape.circle)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(height: 14, width: 120, decoration: BoxDecoration(color: baseColor, borderRadius: BorderRadius.circular(4))),
                const SizedBox(height: 6),
                Container(height: 11, width: 160, decoration: BoxDecoration(color: baseColor, borderRadius: BorderRadius.circular(4))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}