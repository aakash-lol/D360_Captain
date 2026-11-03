import 'package:get/get.dart';
import 'package:d360captain/utils/core_export.dart';

// ────────────────────────────────────────────────────────────────────────────
// D360PageHeroBanner
//
// A reusable full-width dark-gold hero banner for page headers, matching the
// style of the User app's Offers page. Drop it at the top of any Scaffold body.
//
// Parameters:
//   title        – large headline in white
//   subtitle     – smaller muted line below title (optional)
//   badgeLabel   – pill badge above title e.g. "EXCLUSIVE" (optional)
//   icon         – decorative icon shown in a glowing circle on the right
//   height       – banner height (default 140)
//   showBack     – show a back-chevron button on the left (default false)
//   onBack       – callback for back button (defaults to Get.back())
//   trailing     – completely custom widget replacing the icon circle (optional)
// ────────────────────────────────────────────────────────────────────────────

class D360PageHeroBanner extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String? badgeLabel;
  final IconData? icon;
  final double height;
  final bool showBack;
  final VoidCallback? onBack;
  final Widget? trailing;

  const D360PageHeroBanner({
    super.key,
    required this.title,
    this.subtitle,
    this.badgeLabel,
    this.icon,
    this.height = 140.0,
    this.showBack = false,
    this.onBack,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final gold = Theme.of(context).colorScheme.primary;

    return SizedBox(
      height: height,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // ── Painted dark-gold background ─────────────────────────────────
          CustomPaint(painter: _HeroBannerPainter(gold: gold)),

          // ── Content row ──────────────────────────────────────────────────
          Positioned(
            left: Dimensions.paddingSizeDefault,
            right: Dimensions.paddingSizeDefault,
            bottom: Dimensions.paddingSizeDefault,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // Back button (optional)
                if (showBack) ...[
                  GestureDetector(
                    onTap: onBack ?? () => Get.back(),
                    child: Container(
                      width: 34,
                      height: 34,
                      margin: const EdgeInsets.only(right: 10, bottom: 2),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.28),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.20),
                          width: 0.8,
                        ),
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        size: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],

                // ── Text block ───────────────────────────────────────────
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Badge pill
                      if (badgeLabel != null && badgeLabel!.isNotEmpty) ...[
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.35),
                              width: 0.8,
                            ),
                          ),
                          child: Text(
                            badgeLabel!.toUpperCase(),
                            style: robotoBold.copyWith(
                              fontSize: 9,
                              color: Colors.white,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                      ],

                      // Title
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: robotoBold.copyWith(
                          fontSize: Dimensions.fontSizeExtraLarge,
                          color: Colors.white,
                          shadows: [
                            Shadow(
                              color: Colors.black.withValues(alpha: 0.30),
                              blurRadius: 6,
                            ),
                          ],
                        ),
                      ),

                      // Subtitle
                      if (subtitle != null && subtitle!.isNotEmpty)
                        Text(
                          subtitle!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: robotoRegular.copyWith(
                            fontSize: Dimensions.fontSizeSmall,
                            color: Colors.white.withValues(alpha: 0.78),
                          ),
                        ),
                    ],
                  ),
                ),

                // ── Trailing widget / icon circle ────────────────────────
                if (trailing != null)
                  trailing!
                else if (icon != null)
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withValues(alpha: 0.10),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.20),
                            width: 1,
                          ),
                        ),
                      ),
                      Icon(icon!, size: 26,
                          color: Colors.white.withValues(alpha: 0.90)),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ────────────────────────────────────────────────────────────────────────────
// Shared painter — matches the User app Offers page dark-gold aesthetic exactly.
// ────────────────────────────────────────────────────────────────────────────
class _HeroBannerPainter extends CustomPainter {
  final Color gold;
  const _HeroBannerPainter({required this.gold});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final Rect rect = Offset.zero & size;

    // 1. Dark diagonal gradient base
    canvas.drawRect(
      rect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1A1408), Color(0xFF0D0D0D), Color(0xFF111008)],
          stops: [0.0, 0.55, 1.0],
        ).createShader(rect),
    );

    // 2. Radial gold glow — top-right
    canvas.drawRect(
      rect,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(0.72, -0.65),
          radius: 0.75,
          colors: [
            gold.withValues(alpha: 0.35),
            gold.withValues(alpha: 0.09),
            Colors.transparent,
          ],
          stops: const [0.0, 0.45, 1.0],
        ).createShader(rect),
    );

    // 3. Secondary glow — bottom-left
    canvas.drawRect(
      rect,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.85, 0.90),
          radius: 0.55,
          colors: [gold.withValues(alpha: 0.12), Colors.transparent],
        ).createShader(rect),
    );

    final strokeGold = Paint()
      ..color = gold.withValues(alpha: 0.20)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    final strokeFaint = Paint()
      ..color = gold.withValues(alpha: 0.09)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.7;

    final fillGold = Paint()
      ..color = gold.withValues(alpha: 0.11)
      ..style = PaintingStyle.fill;

    // 4. Decorative circles
    canvas.drawCircle(Offset(w * 0.88, h * 0.18), h * 0.72, strokeFaint);
    canvas.drawCircle(Offset(w * 0.82, h * 0.55), h * 0.40, strokeGold);
    canvas.drawCircle(Offset(w * 0.91, -4), h * 0.22, fillGold);

    // 5. Perforation dots
    final holeFill = Paint()
      ..color = gold.withValues(alpha: 0.16)
      ..style = PaintingStyle.fill;
    for (int i = 0; i < 5; i++) {
      canvas.drawCircle(
          Offset(w * 0.60 + i * (w * 0.09), h * 0.82), 3.2, holeFill);
    }

    // 6. Diagonal stripes
    final dashPaint = Paint()
      ..color = gold.withValues(alpha: 0.07)
      ..strokeWidth = 18
      ..style = PaintingStyle.stroke;
    canvas.save();
    canvas.rotate(-0.26);
    canvas.drawLine(Offset(-w * 0.1, h * 1.1), Offset(w * 1.0, -h * 0.05), dashPaint);
    canvas.drawLine(Offset(-w * 0.1, h * 1.4), Offset(w * 1.1, h * 0.25), dashPaint);
    canvas.restore();

    // 7. Dot grid (left half)
    final dotPaint = Paint()
      ..color = gold.withValues(alpha: 0.06)
      ..style = PaintingStyle.fill;
    const double sp = 22, dr = 1.2;
    for (double x = sp / 2; x < w * 0.55; x += sp) {
      for (double y = sp / 2; y < h; y += sp) {
        canvas.drawCircle(Offset(x, y), dr, dotPaint);
      }
    }

    // 8. Bottom fade
    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.transparent, Colors.black.withValues(alpha: 0.52)],
          stops: const [0.50, 1.0],
        ).createShader(rect),
    );
  }

  @override
  bool shouldRepaint(covariant _HeroBannerPainter old) => old.gold != gold;
}
