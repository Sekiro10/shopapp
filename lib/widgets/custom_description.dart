import 'package:flutter/material.dart';
import '../themes/app_theme.dart';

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
    final colors = context.colors;

    return TextFormField(
      validator: validator,
      controller: controller,
      maxLines: 5,
      style: TextStyle(color: colors.primaryText),
      decoration: InputDecoration(
        hintText: textHint,
        hintStyle: TextStyle(color: colors.secondaryText),
        filled: true,
        fillColor: colors.imagePlaceholder,
        contentPadding: const EdgeInsets.all(16),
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