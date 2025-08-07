import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


import '../../../../core/styles/app_colors.dart';


class SocialButtonsWidget extends StatelessWidget {
  const SocialButtonsWidget({
    super.key,
    this.onTap,
    required this.image,
  });

  final void Function()? onTap;
  final String image;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 50.h,
        width: 50.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25.r),
          color: AppColors.blackDarkerColour,
          border: Border.all(color: AppColors.whiteLightColour, width: 1),
        ),
        padding: EdgeInsets.fromLTRB(12.w, 12.h, 12.w, 12.h),
        child: Image.asset(
          image,
        ),
      ),
    );
  }
}