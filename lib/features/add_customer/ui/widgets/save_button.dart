import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tafseel_app/core/theming/colors.dart';
import 'package:tafseel_app/core/widgets/custom_text.dart';

class SaveButton extends StatelessWidget {
  const SaveButton({
    super.key,
    this.onSave,
    required this.title,
    required this.icon,
  });
  final void Function()? onSave;
  final String title;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h, left: 20.w, right: 20.w),
      child: SizedBox(
        width: double.infinity,
        height: 50.h,
        child: ElevatedButton.icon(
          onPressed: onSave,
          icon: Icon(icon, color: Colors.white, size: 20.sp),
          label: CustomText(
            // "حفظ البيانات",
            title,
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16.sp,
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: ColorsManager.mainGreenColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
            elevation: 0,
          ),
        ),
      ),
    );
  }
}
