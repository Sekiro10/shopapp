import 'package:flutter/material.dart';

class CustomDescription extends StatelessWidget {
  final String textHint;
  final TextEditingController controller;
  final String? Function(String?)? validator;

  const CustomDescription({
    super.key,
    required this.textHint,
    required this.controller,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final fillColor = isDark ? const Color(0xFF2B2D3B) : Colors.grey.shade50;
    final hintColor = isDark ? Colors.grey.shade500 : Colors.grey.shade600;
    final borderColor = isDark ? Colors.grey.shade700 : Colors.grey.shade400;
    final focusedBorderColor =
    isDark ? Colors.grey.shade300 : Theme.of(context).colorScheme.primary;
    final textColor = isDark ? Colors.white70 : Colors.black87;

    return TextFormField(
      validator: validator,
      controller: controller,
      maxLines: 5,
      style: TextStyle(color: textColor),
      decoration: InputDecoration(
        hintText: textHint,
        hintStyle: TextStyle(color: hintColor),
        filled: true,
        fillColor: fillColor,
        contentPadding: const EdgeInsets.all(16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: focusedBorderColor, width: 2),
        ),
      ),
    );
  }
}
