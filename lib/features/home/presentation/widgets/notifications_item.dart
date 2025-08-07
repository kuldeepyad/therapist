import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';

import '../../../../core/constants/texts_constants.dart';
import '../../../../core/styles/app_colors.dart';
import '../../../../core/styles/app_text_styles.dart';
class NotificationItem extends StatelessWidget {
  const NotificationItem({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        /// Today / Yesterday
        Padding(
          padding:  EdgeInsets.symmetric(vertical: 10.h),
          child: Text(
            AppTexts.today,
            style: AppTextStyles.nunito12w600.black10,
          ),
        ),


        /// message body and logo.


        Row(
          children: [
            Container(
              height: 48.h,
                width: 48.w,
                decoration: BoxDecoration(
                  color: AppColors.primary3Colour,
                  borderRadius: BorderRadius.circular(500),
                ),
                child: Center(
                  child: Text(
                    "S",
                    style: AppTextStyles.nunito24w600.white10,
                  ),
                )),

            SizedBox(width: 10.w,),

            Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    AppTexts.upcomingAppointments,
                    style: AppTextStyles.nunito14w800.black10,
                  ),

                  Text(
                    AppTexts.notificationMsg,
                    style: AppTextStyles.nunito10w400.white10,
                  ),

                  Text(
                    AppTexts.min22,
                    style: AppTextStyles.nunito10w400.black10,
                  ),
                ]
            )

          ],
        )
      ],
    );
  }
}
