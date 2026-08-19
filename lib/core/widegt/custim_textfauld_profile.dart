import 'package:flutter/material.dart';
import 'package:food_app/core/utils/app_colors.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.labelText,
    this.controller,
    this.isPassword = false,
  });

  final String labelText;
  final TextEditingController? controller;
  final bool isPassword;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,

      // لو true يظهر الكلام نجوم
      obscureText: isPassword,

      style: TextStyle(
        color: AppColors.primary,

        fontSize: isPassword ? 25 : 16,
        fontWeight: FontWeight.bold,
      ),

      decoration: InputDecoration(
        labelText: labelText,

        labelStyle: TextStyle(color: AppColors.primary),

        floatingLabelStyle: TextStyle(
          color: AppColors.primary,
          fontWeight: FontWeight.w600,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.primary),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.primary, width: 2),
        ),

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 18,
        ),
      ),
    );
  }
}
