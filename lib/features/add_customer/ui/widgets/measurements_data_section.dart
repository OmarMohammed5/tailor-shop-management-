import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:tafseel_app/core/theming/colors.dart';
import 'package:tafseel_app/core/widgets/custom_text.dart';
import 'package:tafseel_app/features/add_customer/ui/widgets/build_text_field.dart';
import 'package:tafseel_app/features/add_customer/ui/widgets/measurement_field.dart';

class MeasurementsDataSection extends StatelessWidget {
  const MeasurementsDataSection({
    super.key,
    required this.lengthController,
    required this.shoulderController,
    required this.chestController,
    required this.waistController,
    required this.neckController,
    required this.sleeveController,
    required this.notesController,
    required this.lengthFocus,
    required this.shoulderFocus,
    required this.chestFocus,
    required this.waistFocus,
    required this.neckFocus,
    required this.sleeveFocus,
    required this.notesFocus,
    required this.widthController,
    required this.elZeelController,
    required this.widthFocus,
    required this.elZeelFocus,
  });

  // Controllers
  final TextEditingController lengthController;
  final TextEditingController shoulderController;
  final TextEditingController chestController;
  final TextEditingController waistController;
  final TextEditingController neckController;
  final TextEditingController sleeveController;
  final TextEditingController widthController;
  final TextEditingController elZeelController;
  final TextEditingController notesController;

  // Nodes
  final FocusNode lengthFocus;
  final FocusNode shoulderFocus;
  final FocusNode chestFocus;
  final FocusNode waistFocus;
  final FocusNode neckFocus;
  final FocusNode sleeveFocus;
  final FocusNode widthFocus;
  final FocusNode elZeelFocus;
  final FocusNode notesFocus;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              Icons.straighten_outlined,
              color: ColorsManager.mainGreenColor,
              size: 20.sp,
            ),
            Gap(5.w),
            CustomText(
              "المقاسات (سم)",
              fontWeight: FontWeight.w600,
              color: ColorsManager.mainGreenColor,
            ),
          ],
        ),
        Gap(12.h),

        _buildMeasurementRow(
          label1: 'الطول',
          onSubmitted1: (_) =>
              FocusScope.of(context).requestFocus(shoulderFocus),
          focusNode1: lengthFocus,
          controller1: lengthController,
          label2: 'الكتف',
          onSubmitted2: (_) => FocusScope.of(context).requestFocus(chestFocus),
          controller2: shoulderController,
          focusNode2: shoulderFocus,
        ),
        Gap(12.h),

        _buildMeasurementRow(
          label1: 'الصدر',
          onSubmitted1: (_) => FocusScope.of(context).requestFocus(waistFocus),
          focusNode1: chestFocus,
          controller1: chestController,
          label2: 'الوسط',
          onSubmitted2: (_) => FocusScope.of(context).requestFocus(neckFocus),
          controller2: waistController,
          focusNode2: waistFocus,
        ),
        Gap(12.h),

        _buildMeasurementRow(
          label1: 'الرقبة',
          onSubmitted1: (_) => FocusScope.of(context).requestFocus(sleeveFocus),
          controller1: neckController,
          focusNode1: neckFocus,
          label2: 'طول الكم',
          onSubmitted2: (_) => FocusScope.of(context).requestFocus(widthFocus),
          controller2: sleeveController,
          focusNode2: sleeveFocus,
        ),
        Gap(12.h),
        _buildMeasurementRow(
          label1: 'العرض',
          onSubmitted1: (_) => FocusScope.of(context).requestFocus(elZeelFocus),
          controller1: widthController,
          focusNode1: widthFocus,
          label2: "الذيل",
          onSubmitted2: (_) => FocusScope.of(context).requestFocus(notesFocus),
          controller2: elZeelController,
          focusNode2: elZeelFocus,
        ),
        Gap(12.h),
        CustomText("ملاحظات", fontSize: 13.sp),
        Gap(6.h),
        BuildTextField(
          controller: notesController,
          focusNode: notesFocus,
          hintText: 'اضافة أي ملاحظات أو مقاسات أخرى ...',
          maxLines: 7,
          onSubmitted: (_) => FocusScope.of(context).unfocus(),
        ),
        Gap(20.h),
        Divider(color: Colors.grey.shade300, thickness: 8),
        Gap(20.h),
      ],
    );
  }

  Widget _buildMeasurementRow({
    required String label1,
    required TextEditingController controller1,
    required String label2,
    required TextEditingController controller2,
    required FocusNode focusNode1,
    required FocusNode focusNode2,
    required void Function(String)? onSubmitted1,
    required void Function(String)? onSubmitted2,
  }) {
    return Row(
      spacing: 12.w,
      children: [
        Expanded(
          child: MeasurementField(
            onSubmitted: onSubmitted1,
            label: label1,
            controller: controller1,
            focusNode: focusNode1,
          ),
        ),
        Gap(12.w),
        Expanded(
          child: MeasurementField(
            onSubmitted: onSubmitted2,
            label: label2,
            controller: controller2,
            focusNode: focusNode2,
          ),
        ),
      ],
    );
  }
}
