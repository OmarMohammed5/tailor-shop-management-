import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tafseel_app/core/theming/colors.dart';

class TextStyles {
  static TextStyle font20BlackBold = TextStyle(
    fontSize: 20.sp,
    fontWeight: FontWeight.w500,
    color: Colors.black,
    fontFamily: "Rubik",
  );

  static TextStyle font16WhiteBold = TextStyle(
    fontSize: 14.5.sp,
    fontWeight: FontWeight.bold,
    fontFamily: "Rubik",
    color: Colors.white,
  );
  static TextStyle font16GreenW500 = TextStyle(
    fontSize: 16.sp,
    fontFamily: "Rubik",
    fontWeight: FontWeight.w500,
    color: ColorsManager.mainGreenColor,
  );
  static TextStyle font14GrayW500 = TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    fontFamily: "Rubik",
    color: ColorsManager.numberColor,
  );
}
