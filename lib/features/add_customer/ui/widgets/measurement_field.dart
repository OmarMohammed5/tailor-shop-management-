import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:tafseel_app/core/theming/colors.dart';
import 'package:tafseel_app/core/widgets/custom_text.dart';

class MeasurementField extends StatelessWidget {
  const MeasurementField({
    super.key,
    required this.controller,
    required this.label,
    this.focusNode,
    this.onSubmitted,
  });
  final TextEditingController controller;
  final String label;
  final FocusNode? focusNode;
  final void Function(String)? onSubmitted;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: AlignmentDirectional.topStart,
          child: CustomText(label, fontSize: 13.sp),
        ),
        Gap(6.h),
        TextField(
          cursorColor: ColorsManager.mainGreenColor,
          onSubmitted: onSubmitted,
          focusNode: focusNode,
          controller: controller,
          keyboardType: TextInputType.number,
          textAlign: TextAlign.center,
          decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(
              horizontal: 8.w,
              vertical: 10.h,
            ),
            filled: true,
            fillColor: Colors.white,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: BorderSide(color: ColorsManager.mainGreenColor),
            ),
          ),
        ),
      ],
    );
  }
}
