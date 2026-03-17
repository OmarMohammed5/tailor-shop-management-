import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tafseel_app/core/theming/colors.dart';
import 'package:tafseel_app/core/theming/styles.dart';

class CustomerCard extends StatelessWidget {
  const CustomerCard({
    super.key,
    required this.abbriviation,
    required this.name,
    required this.phoneNumber,
    required this.status,
    required this.price,
    this.onTap,
  });

  final String abbriviation;
  final String name;
  final String phoneNumber;
  final String status;
  final String price;
  final void Function()? onTap;
  Color get _satusColor {
    switch (status) {
      case "خالص":
        return Colors.green.shade600;
      case "دفع جزء":
        return Colors.orange.shade600;
      default:
        return Colors.red.shade600;
    }
  }

  Color get _statusBgColor {
    switch (status) {
      case "خالص":
        return Colors.green.shade50;
      case "دفع جزء":
        return Colors.orange.shade50;
      default:
        return Colors.red.shade50;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        padding: EdgeInsets.all(10.w),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
            color: ColorsManager.filledColor.withValues(alpha: 0.9),
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Name & Phone & Abbriviation
            Row(
              spacing: 10.w,
              children: [
                // Abbreviation
                CircleAvatar(
                  backgroundColor: ColorsManager.filledColor,
                  child: Center(
                    child: Text(
                      // "أم",
                      abbriviation,
                      style: TextStyles.font16GreenW500,
                    ),
                  ),
                ),
                // Name && Phone
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 4.h,
                  children: [
                    // Name
                    Text(
                      // "عمر محمد",
                      name,
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 16.sp,
                        fontFamily: "Rubik",
                      ),
                    ),
                    // Phone
                    Text(
                      // "010123456789",
                      phoneNumber,
                      style: TextStyle(
                        color: ColorsManager.numberColor,
                        fontWeight: FontWeight.w400,
                        fontSize: 14.sp,
                        fontFamily: "Rubik",
                      ),
                    ),
                  ],
                ),
              ],
            ),

            Column(
              spacing: 4.h,
              children: [
                Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    color: _statusBgColor,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Text(
                    // "مدفوع",
                    status,
                    style: TextStyle(
                      color: _satusColor,
                      fontSize: 11.sp,
                      fontWeight: FontWeight.bold,
                      fontFamily: "Rubik",
                    ),
                  ),
                ),

                Text(
                  // "0 ج",
                  "${price}ج",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 15.sp,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
