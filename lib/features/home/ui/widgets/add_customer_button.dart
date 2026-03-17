import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddCustomerButton extends StatelessWidget {
  const AddCustomerButton({super.key, this.onAdd});
  final void Function()? onAdd;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      child: ElevatedButton.icon(
        onPressed: onAdd,
        icon: const Icon(
          Icons.add,
          color: Colors.white,
          size: 22,
          fontWeight: FontWeight.bold,
        ),
        label: Text(
          'إضافة زبون',
          style: TextStyle(
            color: Colors.white,
            fontSize: 13.sp,
            fontFamily: "Rubik",
            fontWeight: FontWeight.bold,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF4CAF50),
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25.r),
          ),
          elevation: 4,
          shadowColor: const Color(0xFF4CAF50).withValues(alpha: 0.4),
        ),
      ),
    );
  }
}
