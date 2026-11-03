import 'package:flutter/material.dart';
import 'package:d360captain/utils/d360_colors.dart';

class D360Card extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final bool showLeftAccent;
  final double radius;
  final VoidCallback? onTap;

  const D360Card({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.showLeftAccent = false,
    this.radius = 16,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final card = Container(
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 12, offset: const Offset(0, 4)),
        ],
        border: showLeftAccent
            ? Border(left: BorderSide(color: theme.primaryColor, width: 3))
            : null,
      ),
      padding: padding,
      child: child,
    );

    if (onTap == null) return card;
    return GestureDetector(onTap: onTap, child: card);
  }
}
