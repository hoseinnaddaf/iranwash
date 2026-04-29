
import 'package:flutter/material.dart';

import '../../config/app_colors.dart';


class CustomTextFormField extends StatelessWidget {
  final TextEditingController? controller;
  final String? hintText;
  final bool obscureText;
  final TextInputType? keyboardType;
  final void Function(String)? onChanged;
  final String? Function(String?)? validator;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool? enabled;
  final int? maxLines;


  const CustomTextFormField({
    super.key,
    this.controller,
    this.hintText,
    this.obscureText = false,
    this.keyboardType,
    this.onChanged,
    this.validator,
    this.prefixIcon,
    this.suffixIcon,
    this.enabled,
    this.maxLines = 1,

  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      enabled: enabled,
      maxLines: maxLines,
      keyboardType: keyboardType,
      textAlign: TextAlign.right,
      textAlignVertical: TextAlignVertical.center,
      cursorColor: AppColors.primaryColor,
      style: Theme.of(context).textTheme.headlineMedium!.apply(color: AppColors.textTitle , heightDelta: 1),
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.backgroundBorder,
        hintText: hintText,
        hintStyle:Theme.of(context).textTheme.headlineMedium!.apply(color: AppColors.subText , heightDelta: 1),

        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        // Border styling
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red),
        ),
        // Padding
        contentPadding: const EdgeInsets.fromLTRB(14, 12, 14, 12)
      ),
      onChanged: onChanged,
      validator: validator,
    );
  }
}