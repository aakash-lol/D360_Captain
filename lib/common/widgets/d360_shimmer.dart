import 'package:flutter/material.dart';
import 'package:d360captain/utils/d360_colors.dart';

/// A self-animating gold-tinted shimmer placeholder block.
class D360ShimmerBox extends StatefulWidget {
  final double width;
  final double height;
  final double radius;

  const D360ShimmerBox({
    super.key,
    required this.width,
    required this.height,
    this.radius = 8,
  });

  @override
  State<D360ShimmerBox> createState() => _D360ShimmerBoxState();
}

class _D360ShimmerBoxState extends State<D360ShimmerBox>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final base = isDark ? D360Colors.darkCard : const Color(0xFFF0EDE4);
    final highlight = isDark ? D360Colors.darkElevated : const Color(0xFFFBF8EF);
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.radius),
            gradient: LinearGradient(
              begin: Alignment(-1 - 2 * _controller.value, 0),
              end: Alignment(1 - 2 * _controller.value, 0),
              colors: [base, highlight, base],
              stops: const [0.35, 0.5, 0.65],
            ),
          ),
        );
      },
    );
  }
}
