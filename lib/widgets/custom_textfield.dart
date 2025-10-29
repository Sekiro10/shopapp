import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../themes/app_theme.dart';

class CustomTextfield extends StatelessWidget {
  final String textHint;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final int? maxLines;
  final String? Function(String?)? validator;
  final String? label;
  final IconData? prefixIcon;

  const CustomTextfield({
    super.key,
    required this.textHint,
    required this.controller,
    this.keyboardType,
    this.maxLines = 1,
    this.validator,
    this.label,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      style: TextStyle(color: colors.primaryText),
      validator: validator,
      inputFormatters: keyboardType == TextInputType.number ||
          keyboardType == const TextInputType.numberWithOptions(decimal: true)
          ? [FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}'))]
          : null,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: colors.secondaryText),
        hintText: textHint,
        hintStyle: TextStyle(color: colors.secondaryText),
        prefixIcon: prefixIcon != null
            ? Icon(prefixIcon, color: colors.iconPlaceholder)
            : null,
        filled: true,
        fillColor: colors.imagePlaceholder,
        contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.primary,
            width: 2,
          ),
        ),
      ),
    );
  }
}