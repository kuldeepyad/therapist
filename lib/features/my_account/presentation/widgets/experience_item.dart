import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';
import 'package:therapist/features/my_account/presentation/pages/edit_experience.dart';

import '../../../../core/constants/media_constants.dart';
import '../../../../core/constants/texts_constants.dart';
import '../../../../core/styles/app_colors.dart';
import '../../../../core/styles/app_text_styles.dart';
class ExperienceItem extends StatelessWidget {
  const ExperienceItem({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ///Svg Design
        Column(
          children: [
            SvgPicture.asset(AppMedia.icnBullet, height: 20.h, width: 20.w),
            Container(
              width: 1.w,
              // Thickness of the vertical divider
              height: 50.h,
              // Height of the divider
              color: AppColors.blackDarkColour, // Color of the divider
            ),
          ],
        ),
        SizedBox(
          width: 10.w,
        ),

        /// Test Data
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppTexts.psychologist,
              style: AppTextStyles.nunito14w400.black10,
            ),
            SizedBox(
              height: 5.h,
            ),
            Row(
              children: [
                Text(
                  AppTexts.psychologist,
                  style: AppTextStyles.nunito10w400.black10,
                ),
                SizedBox(
                  width: 5.w,
                ),
                Container(
                  height: 15.h,
                  width: 1.w,
                  color: AppColors.blackDarkColour,
                ),
                SizedBox(
                  width: 5.w,
                ),
                Text(
                  AppTexts.yea2030,
                  style: AppTextStyles.nunito10w400.black10,
                ),
              ],
            ),
          ],
        ),

        Spacer(),

        InkWell(
            onTap: (){
              context.push(EditExperienceScreen.path);
            },
            child: SvgPicture.asset(AppMedia.icnEdit, height: 30.h, width: 30.w)),
      ],
    );
  }
}