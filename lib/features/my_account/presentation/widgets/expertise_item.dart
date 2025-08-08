import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';

import '../../../../core/styles/app_text_styles.dart';
import '../../../auth/domain/entities/therapist_entity.dart';
import '../../../master/domain/entities/expertise_entity.dart';

class ExpertiseItem extends StatelessWidget {
  const ExpertiseItem({
    super.key,
    required this.expertise, // Added callback function
  });

  final ExpertiseEntity expertise;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.h),
      child: Row(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 5.h),
            child: Text(
              expertise.name,
              style: AppTextStyles.nunito14w400.primary9,
            ),
          ),
        ],
      ),
    );
  }
}
