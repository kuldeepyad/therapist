import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CommonButton extends StatelessWidget {
  const CommonButton({
    super.key,
    required this.buttonText,
    required this.onTap,
    required this.textStyle,
    required this.buttonWidth,
    required this.backgroundColor,
  });

  final String buttonText;
  final Function() onTap;
  final TextStyle textStyle;
  final double buttonWidth;
  final Color backgroundColor;


  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: buttonWidth,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100.r),
          ),
          backgroundColor: backgroundColor,
          padding: EdgeInsets.fromLTRB(15.w, 15.h, 15.w, 15.h),
        ),
        onPressed: onTap, // Disable the button
        child: Text(
          buttonText,
          style: textStyle,
        ),
      ),
    );
  }
}