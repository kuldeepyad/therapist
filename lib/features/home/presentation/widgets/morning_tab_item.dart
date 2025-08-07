import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';

import '../../../../core/constants/texts_constants.dart';
import '../../../../core/styles/app_colors.dart';
import '../../../../core/styles/app_text_styles.dart';

class MorningTabItem extends StatefulWidget {
  const MorningTabItem({super.key});

  @override
  _MorningTabItemState createState() => _MorningTabItemState();
}

class _MorningTabItemState extends State<MorningTabItem> {
  bool isSelected = false; // Track selection state

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          isSelected = !isSelected; // Toggle color on click
        });
      },
      child: Container(
        height: 40.h, // Increased size for better click response
        width: 80.w,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary4Colour : AppColors.whiteNormalColour, // Change color on click
          borderRadius: BorderRadius.circular(10.r),
        ),
        alignment: Alignment.center, // Center text
        child: Text(
          AppTexts.timing,
          style: isSelected
              ? AppTextStyles.nunito14w600.white1 // Style when selected
              : AppTextStyles.nunito14w600.black10, // Style when not selected
        ),
      ),
    );
  }
}