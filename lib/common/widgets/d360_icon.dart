import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Renders an SVG asset tinted to [color] (defaults to the theme primary).
/// Uses flutter_svg 1.x `color:` tint parameter (not 2.x `colorFilter:`).
class D360Icon extends StatelessWidget {
  final String asset;
  final double size;
  final Color? color;

  const D360Icon(this.asset, {super.key, this.size = 24, this.color});

  @override
  Widget build(BuildContext context) {
    final tint = color ?? Theme.of(context).primaryColor;
    return SizedBox(
      width: size,
      height: size,
      child: SvgPicture.asset(
        asset,
        width: size,
        height: size,
        color: tint,
      ),
    );
  }
}
