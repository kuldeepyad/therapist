import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';

import '../../../../core/styles/app_text_styles.dart';
class ConsultationPriceItem extends StatelessWidget {
  const ConsultationPriceItem({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: Row(
        children: [
          Text(
            "30 Mins",
            style: AppTextStyles.nunito14w400.black10,
          ),
          Spacer(),
          Text(
            "800",
            style: AppTextStyles.nunito14w400.black10,
          ),
        ],
      ),
    );
  }
}