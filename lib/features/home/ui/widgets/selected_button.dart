import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SelectedButton extends StatelessWidget {
  final void Function()? onTap;
  final String title;
  final Color cardColor;
  final Color textColor;
  final Color borderColor;
  const SelectedButton({
    super.key,
    this.onTap,
    required this.title,
    required this.cardColor,
    required this.textColor,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 100),
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(25.r),
          border: Border.all(color: borderColor),
        ),
        child: Center(
          child: Text(
            title,
            maxLines: 5,
            style: TextStyle(
              color: textColor,
              fontSize: 12.5.sp,
              fontWeight: FontWeight.bold,
              fontFamily: "Rubik",
            ),
          ),
        ),
      ),
    );
  }
}
