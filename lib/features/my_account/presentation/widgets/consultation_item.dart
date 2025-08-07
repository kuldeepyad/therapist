import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:therapist/core/extentions/context_extensions.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';

import '../../../../core/styles/app_colors.dart';
import '../../../../core/styles/app_text_styles.dart';
import 'consultation_price_item.dart';
class ConsultationItem extends StatelessWidget {
  const ConsultationItem({
    super.key, required this.title,

  });

 final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: Container(
        width: context.width,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.r),
            border: Border.all(color: AppColors.whiteDarkColour, width: 0.5.w),
            color: AppColors.primary1Colour),
        child: Padding(
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTextStyles.nunito16w800.black10,
              ),

              ConsultationPriceItem()

             /* ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  scrollDirection: Axis.vertical,
                  itemCount: 3,
                  itemBuilder: (context, index) {
                    return ConsultationPriceItem();
                  }),*/
            ],
          ),
        ),
      ),
    );
  }
}