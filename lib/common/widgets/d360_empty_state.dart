import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:d360captain/common/widgets/d360_icon.dart';
import 'package:d360captain/common/widgets/d360_button.dart';

class D360EmptyState extends StatelessWidget {
  final String svgAsset;
  final String title;
  final String? subtitle;
  final String? ctaLabel;
  final VoidCallback? onCta;

  const D360EmptyState({
    super.key,
    required this.svgAsset,
    required this.title,
    this.subtitle,
    this.ctaLabel,
    this.onCta,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            D360Icon(svgAsset, size: 120, color: Theme.of(context).primaryColor),
            const SizedBox(height: 24),
            Text(
              title,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w700,
                fontSize: 18,
                color: Theme.of(context).textTheme.titleLarge?.color,
              ),
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 8),
              Text(
                subtitle!,
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(fontSize: 13, color: Theme.of(context).hintColor),
              ),
            ],
            if (ctaLabel != null && onCta != null) ...[
              const SizedBox(height: 24),
              SizedBox(
                width: 200,
                child: D360Button(label: ctaLabel!, onTap: onCta),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
