import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:d360captain/utils/d360_colors.dart';

class D360TextField extends StatelessWidget {
  final TextEditingController? controller;
  final String hint;
  final bool obscureText;
  final TextInputType? keyboardType;
  final Widget? prefix;
  final Widget? suffix;
  final ValueChanged<String>? onChanged;

  const D360TextField({
    super.key,
    this.controller,
    this.hint = '',
    this.obscureText = false,
    this.keyboardType,
    this.prefix,
    this.suffix,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final gold = Theme.of(context).primaryColor;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return TextField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      onChanged: onChanged,
      cursorColor: gold,
      style: GoogleFonts.poppins(
        fontSize: 15,
        color: isDark ? D360Colors.textPrimaryDark : D360Colors.textPrimaryLight,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.poppins(fontSize: 15, color: Theme.of(context).hintColor),
        filled: true,
        fillColor: isDark ? D360Colors.darkSurfaceVariant : Colors.white,
        prefixIcon: prefix,
        suffixIcon: suffix,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: isDark ? D360Colors.dividerDark : D360Colors.dividerLight,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: gold, width: 1.5),
        ),
      ),
    );
  }
}
