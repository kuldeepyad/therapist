import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';

import '../../../../core/constants/media_constants.dart';
import '../../../../core/constants/texts_constants.dart';
import '../../../../core/styles/app_text_styles.dart';

class BillingHistoryItem extends StatelessWidget {
  const BillingHistoryItem({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          child: Row(
            children: [
              ClipRRect(
                borderRadius:
                BorderRadius.circular(20.r),
                child: CachedNetworkImage(
                  imageUrl: "${AppMedia.profileUrl}chatUser.profilePicture",
                  fit: BoxFit.cover,
                  height: 32.h,
                  width: 32.w,
                  placeholder: (context, url) =>
                  const Center(
                    child: CircularProgressIndicator(),
                  ),
                  errorWidget: (context, url, error) =>
                      Image.asset(
                        AppMedia.profilePictureImage,
                      ),
                ),
              ),
              SizedBox(width: 10.w),
              Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Text(
                    AppTexts.clientName,
                    style: AppTextStyles
                        .nunito12w600.white10,
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    AppTexts.today,
                    style: AppTextStyles
                        .nunito12w400.white10,
                  )
                ],
              ),
              Spacer(),
              Column(
                crossAxisAlignment:
                CrossAxisAlignment.end,
                children: [
                  Row(
                    children: [
                      Text(
                        "-5000",
                        style: AppTextStyles
                            .nunito12w400.error,
                      ),
                      SizedBox(width: 10.w),
                      SvgPicture.asset(AppMedia.icnArrowRight,height: 15.h,width: 15.w,),
                    ],
                  ),
                  SizedBox(height: 2.h),
                  Row(
                    children: [
                      Text(
                        AppTexts.filterPayStatusPending,
                        style: AppTextStyles
                            .nunito12w400.error,
                      ),
                      SizedBox(width: 5.w),
                      SvgPicture.asset(AppMedia.icnWarning,height: 15.h,width: 15.w,),

                    ],
                  ),

                ],
              )
            ],
          ),
        ),
        Divider(),
      ],
    );
  }
}