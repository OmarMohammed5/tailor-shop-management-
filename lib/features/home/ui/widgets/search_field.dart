import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tafseel_app/core/theming/colors.dart';
import 'package:tafseel_app/core/theming/styles.dart';

class SearchField extends StatelessWidget {
  final void Function(String)? onSearch;
  final Widget? suffixIcon;
  final TextEditingController controller;
  const SearchField({
    super.key,
    this.onSearch,
    this.suffixIcon,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onSearch,
      cursorColor: ColorsManager.mainGreenColor,
      decoration: InputDecoration(
        hintText: "ابحث بالاسم او رقم التليفون",
        hintStyle: TextStyles.font14GrayW500,
        suffixIcon: suffixIcon,
        prefixIcon: Icon(
          CupertinoIcons.search,
          fontWeight: FontWeight.bold,
          color: ColorsManager.mainGreenColor,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(
            color: ColorsManager.mainGreenColor.withValues(alpha: 0.2),
          ),
        ),
        fillColor: ColorsManager.filledColor.withValues(alpha: 0.5),
        filled: true,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(
            color: ColorsManager.mainGreenColor,
            width: 1.6,
          ),
        ),
      ),
    );
  }
}
