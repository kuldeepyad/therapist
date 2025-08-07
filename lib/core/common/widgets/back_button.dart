import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../styles/app_colors.dart';

class BackButtonWidget extends StatelessWidget {
  const BackButtonWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.pop();
      },
      child: Padding(
        padding: EdgeInsets.fromLTRB(5.w, 5.h, 5.w, 5.h),
        child: const Icon(
          Icons.arrow_back_ios_new,
          color: AppColors.primary6Colour,
        ),
      ),
    );
  }
}
