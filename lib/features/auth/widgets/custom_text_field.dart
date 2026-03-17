import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tafseel_app/core/theming/colors.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.hint,
    required this.prefixIcon,
    this.suffixIcon,
    this.onChanged,
    this.controller,
    this.validator,
    required this.obscureText,
    this.inputFormatters,
  });
  final String hint;
  final IconData prefixIcon;
  final Widget? suffixIcon;
  final void Function(String)? onChanged;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final bool obscureText;
  final List<TextInputFormatter>? inputFormatters;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      inputFormatters: inputFormatters,
      controller: controller,
      cursorColor: ColorsManager.mainGreenColor,
      obscureText: obscureText,
      onChanged: onChanged,
      validator: validator,
      decoration: InputDecoration(
        // hintText: "example@gmail.com",
        errorMaxLines: 1,
        errorStyle: TextStyle(height: 0),
        contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
        hintText: hint,
        prefixIcon: Icon(prefixIcon, color: Colors.black45),
        suffixIcon: suffixIcon,
        hintStyle: TextStyle(color: Colors.black45, fontFamily: "Rubik"),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: Colors.grey.shade300, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(
            width: 1.5,
            color: ColorsManager.mainGreenColor,
          ),
        ),
      ),
    );
  }
}
