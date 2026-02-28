import 'package:flutter/material.dart';
import 'package:scalex_rfid_scanner/core/theme/app_colors.dart';

class AppTextField extends StatelessWidget {
  final String hintText;
  final String label;
  final bool obscureText;
  final TextEditingController? controller;
  final Widget? suffixIcon;
  final String? errorText;
  final bool enabled;

  const AppTextField({
    super.key,
    required this.hintText,
    required this.label,
    this.obscureText = false,
    this.controller,
    this.suffixIcon,
    this.errorText,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: AppColors.mainWhite,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: obscureText,
          enabled: enabled,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: const TextStyle(
              color: AppColors.mainPlaceholder,
            ),
            filled: true,
            fillColor: const Color(0x1ADCDDE1),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            suffixIcon: suffixIcon,
          ),
          style: const TextStyle(
            color: AppColors.mainWhite,
          ),
        ),
        if (errorText != null)
          Padding(
            padding: const EdgeInsets.only(top: 4, left: 4),
            child: Text(
              errorText!,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.helpRed,
              ),
            ),
          ),
      ],
    );
  }
}