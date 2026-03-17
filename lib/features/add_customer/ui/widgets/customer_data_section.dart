import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:tafseel_app/core/theming/colors.dart';
import 'package:tafseel_app/core/widgets/custom_text.dart';
import 'package:tafseel_app/features/add_customer/ui/widgets/build_text_field.dart';

class CustomerDataSection extends StatelessWidget {
  const CustomerDataSection({
    super.key,
    required this.nameController,
    required this.phoneController,
    required this.nameFocus,
    required this.phoneFocus,
    required this.lengthFocus,
  });
  final TextEditingController nameController;
  final TextEditingController phoneController;
  final FocusNode nameFocus;
  final FocusNode phoneFocus;
  final FocusNode lengthFocus;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              Icons.person_add_alt_1_outlined,
              color: ColorsManager.mainGreenColor,
              size: 20.sp,
            ),
            Gap(5.w),
            CustomText(
              "بيانات الزبون",
              fontWeight: FontWeight.w600,
              color: ColorsManager.mainGreenColor,
            ),
          ],
        ),
        Gap(12.h),

        CustomText("اسم الزبون", fontSize: 13.sp),
        Gap(6.h),
        BuildTextField(
          controller: nameController,
          focusNode: nameFocus,
          hintText: 'أدخل اسم الزبون الكامل',
          onSubmitted: (_) => FocusScope.of(context).requestFocus(phoneFocus),
        ),
        Gap(12.h),

        CustomText("رقم الهاتف", fontSize: 13.sp),
        Gap(6.h),
        BuildTextField(
          controller: phoneController,
          hintText: '05xxxxxxxx',
          focusNode: phoneFocus,
          keyboardType: TextInputType.phone,
          prefixIcon: Icon(
            Icons.phone_outlined,
            color: ColorsManager.mainGreenColor,
            size: 18.sp,
          ),
          onSubmitted: (_) => FocusScope.of(context).requestFocus(lengthFocus),
        ),
        Gap(33.h),
      ],
    );
  }
}
