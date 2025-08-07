import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CommonOutLineButton extends StatelessWidget {
  const CommonOutLineButton({
    super.key,
    required this.buttonText,
    required this.ontap,
    required this.buttonWidth,
    required this.textStyle,
    required this.backgroundColor,
    required this.borderColor,
  });

  final String buttonText;
  final Function() ontap;
  final double buttonWidth;
  final TextStyle textStyle;
  final Color backgroundColor,borderColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: buttonWidth,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100.r),
            side: BorderSide(
              color: borderColor,
              // Change this to your desired border color
              width: 1.w, // Adjust the width of the border
            ),
          ),
          backgroundColor: backgroundColor,
          padding: EdgeInsets.fromLTRB(15.w, 15.h, 15.w, 15.h),
        ),
        onPressed: ontap,
        child: Text(
          buttonText,
          style: textStyle  /*textStyle*/,
        ),
      ),
    );
  }
}