import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:d360captain/utils/d360_colors.dart';

class D360AppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget> actions;
  final Widget? leading;
  final bool centerTitle;

  const D360AppBar({
    super.key,
    required this.title,
    this.actions = const [],
    this.leading,
    this.centerTitle = false,
  });

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        border: const Border(
          bottom: BorderSide(color: D360Colors.goldTint10, width: 1),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: preferredSize.height,
          child: NavigationToolbar(
            leading: leading ??
                (Navigator.of(context).canPop()
                    ? IconButton(
                        icon: Icon(Icons.arrow_back_ios_new, color: Theme.of(context).primaryColor, size: 20),
                        onPressed: () => Navigator.of(context).maybePop(),
                      )
                    : null),
            middle: Text(
              title,
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w700,
                fontSize: 18,
                color: isDark ? D360Colors.textPrimaryDark : D360Colors.textPrimaryLight,
              ),
            ),
            centerMiddle: centerTitle,
            trailing: actions.isEmpty
                ? null
                : Row(mainAxisSize: MainAxisSize.min, children: actions),
          ),
        ),
      ),
    );
  }
}
