import 'package:flutter/material.dart';

/// Lightweight entrance animation: fades from 0→1 and slides up [offsetY] px.
/// Uses a single [TweenAnimationBuilder] — no external package required.
class D360FadeSlideIn extends StatelessWidget {
  final Widget child;
  final Duration duration;
  final double offsetY;
  final Duration delay;

  const D360FadeSlideIn({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 220),
    this.offsetY = 12,
    this.delay = Duration.zero,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: duration,
      curve: Curves.easeOut,
      builder: (context, value, _) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, offsetY * (1 - value)),
            child: child,
          ),
        );
      },
    );
  }
}
