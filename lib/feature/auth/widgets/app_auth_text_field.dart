import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:d360captain/utils/d360_colors.dart';
import 'package:d360captain/utils/styles.dart';
import 'package:d360captain/common/widgets/code_picker_widget.dart';

class AppAuthTextField extends StatefulWidget {
  final String label;
  final String? hintText;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final FocusNode? nextFocus;
  final TextInputType inputType;
  final TextInputAction inputAction;
  final bool isPassword;
  final bool isEnabled;
  final bool isRequired;
  final IconData? prefixIcon;
  final Widget? prefixWidget;
  final Widget? suffixWidget;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final String? countryDialCode;
  final ValueChanged<CountryCode>? onCountryChanged;
  final TextCapitalization capitalization;
  final int maxLines;
  final List<TextInputFormatter>? inputFormatters;

  const AppAuthTextField({
    super.key,
    required this.label,
    this.hintText,
    this.controller,
    this.focusNode,
    this.nextFocus,
    this.inputType = TextInputType.text,
    this.inputAction = TextInputAction.next,
    this.isPassword = false,
    this.isEnabled = true,
    this.isRequired = false,
    this.prefixIcon,
    this.prefixWidget,
    this.suffixWidget,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.countryDialCode,
    this.onCountryChanged,
    this.capitalization = TextCapitalization.none,
    this.maxLines = 1,
    this.inputFormatters,
  });

  @override
  State<AppAuthTextField> createState() => _AppAuthTextFieldState();
}

class _AppAuthTextFieldState extends State<AppAuthTextField> {
  bool _obscureText = true;
  bool _isFocused = false;
  late FocusNode _effectiveFocusNode;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword;
    _effectiveFocusNode = widget.focusNode ?? FocusNode();
    _effectiveFocusNode.addListener(_handleFocusChange);
  }

  @override
  void dispose() {
    if (widget.focusNode == null) {
      _effectiveFocusNode.dispose();
    } else {
      _effectiveFocusNode.removeListener(_handleFocusChange);
    }
    super.dispose();
  }

  void _handleFocusChange() {
    if (mounted) {
      setState(() {
        _isFocused = _effectiveFocusNode.hasFocus;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final Color labelColor = _isFocused
        ? D360Colors.blue600
        : (isDark ? D360Colors.mediumGray : D360Colors.darkGray);

    final Color backgroundColor = isDark
        ? D360Colors.darkSurfaceVariant
        : (widget.isEnabled ? D360Colors.cardWhite : D360Colors.dividerGray);

    final Color borderColor = _isFocused
        ? D360Colors.blue600
        : D360Colors.cardBorder;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              widget.label,
              style: robotoMedium.copyWith(
                fontSize: 13,
                color: labelColor,
                fontWeight: FontWeight.w500,
              ),
            ),
            if (widget.isRequired)
              const Text(
                ' *',
                style: TextStyle(
                  color: Colors.redAccent,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
        ),
        const SizedBox(height: 6),
        AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: borderColor,
              width: _isFocused ? 1.5 : 1.0,
            ),
            boxShadow: _isFocused
                ? [
                    BoxShadow(
                      color: D360Colors.blue600.withValues(alpha: 0.12),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    )
                  ]
                : [],
          ),
          child: Row(
            children: [
              if (widget.countryDialCode != null && widget.onCountryChanged != null)
                CodePickerWidget(
                  onChanged: widget.onCountryChanged,
                  initialSelection: widget.countryDialCode,
                  favorite: [widget.countryDialCode!],
                  showDropDownButton: true,
                  padding: EdgeInsets.zero,
                  showFlagMain: true,
                  textStyle: robotoRegular.copyWith(
                    fontSize: 14,
                    color: isDark ? Colors.white : D360Colors.textPrimaryLight,
                  ),
                )
              else if (widget.prefixIcon != null)
                Padding(
                  padding: const EdgeInsets.only(left: 14, right: 8),
                  child: Icon(
                    widget.prefixIcon,
                    size: 20,
                    color: _isFocused
                        ? D360Colors.blue600
                        : (isDark ? D360Colors.mediumGray : D360Colors.textSecondaryLight),
                  ),
                )
              else if (widget.prefixWidget != null)
                Padding(
                  padding: const EdgeInsets.only(left: 14, right: 8),
                  child: widget.prefixWidget,
                ),
              Expanded(
                child: TextFormField(
                  controller: widget.controller,
                  focusNode: _effectiveFocusNode,
                  enabled: widget.isEnabled,
                  obscureText: widget.isPassword ? _obscureText : false,
                  keyboardType: widget.inputType,
                  textInputAction: widget.inputAction,
                  textCapitalization: widget.capitalization,
                  maxLines: widget.isPassword ? 1 : widget.maxLines,
                  inputFormatters: widget.inputFormatters,
                  onChanged: widget.onChanged,
                  onFieldSubmitted: (val) {
                    if (widget.nextFocus != null) {
                      FocusScope.of(context).requestFocus(widget.nextFocus);
                    }
                    if (widget.onSubmitted != null) {
                      widget.onSubmitted!(val);
                    }
                  },
                  validator: widget.validator,
                  style: robotoRegular.copyWith(
                    fontSize: 15,
                    color: isDark ? Colors.white : D360Colors.textPrimaryLight,
                  ),
                  decoration: InputDecoration(
                    hintText: widget.hintText,
                    hintStyle: robotoRegular.copyWith(
                      fontSize: 14,
                      color: isDark
                          ? D360Colors.mediumGray.withValues(alpha: 0.6)
                          : D360Colors.mediumGray,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 14,
                    ),
                    border: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    errorBorder: InputBorder.none,
                    focusedErrorBorder: InputBorder.none,
                    isDense: true,
                  ),
                ),
              ),
              if (widget.isPassword)
                IconButton(
                  icon: Icon(
                    _obscureText
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    size: 20,
                    color: isDark ? D360Colors.mediumGray : D360Colors.textSecondaryLight,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                )
              else if (widget.suffixWidget != null)
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: widget.suffixWidget,
                ),
            ],
          ),
        ),
      ],
    );
  }
}
