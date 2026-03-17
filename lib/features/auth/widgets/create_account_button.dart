import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:tafseel_app/core/helpers/extensions.dart';
import 'package:tafseel_app/core/routing/routes.dart';
import 'package:tafseel_app/core/theming/colors.dart';
import 'package:tafseel_app/core/widgets/custom_text.dart';

class CreateAccountButton extends StatelessWidget {
  const CreateAccountButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          spacing: 3.w,
          children: [
            Expanded(child: Divider(indent: 10, endIndent: 10)),
            CustomText("أو", color: Colors.black45, fontSize: 13.sp),
            Expanded(child: Divider(indent: 10, endIndent: 10)),
          ],
        ),
        Gap(20.h),
        CustomText("ليس لديك حساب؟", color: Colors.black54, fontSize: 13.sp),
        Gap(20.h),
        GestureDetector(
          onTap: () {
            context.pushNamed(Routes.signupScreen);
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 110.w, vertical: 14.h),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: ColorsManager.mainGreenColor,
                width: 1.5,
              ),
            ),
            child: CustomText(
              "انشاء حساب",
              color: ColorsManager.mainGreenColor,
              fontSize: 13.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
