import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:therapist/core/constants/media_constants.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';

import '../../../../core/constants/texts_constants.dart';
import '../../../../core/styles/app_colors.dart';
import '../../../../core/styles/app_text_styles.dart';

class LocationScreen extends StatelessWidget {
  const LocationScreen({super.key});

  static const path = '/locationScreen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.whiteLightColour,
        leading: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
          child: InkWell(
              onTap: () {
                context.pop();
              },
              child: SvgPicture.asset(
                AppMedia.downArrowVector,
                height: 14.h,
                width: 14.w,
              )),
        ),
        title: Text(
          AppTexts.locationPageTitle,
          style: AppTextStyles.nunito16w800.black10,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// Search
            Padding(
              padding: EdgeInsets.symmetric(vertical: 21.h),
              child: Row(
                children: [
                  SizedBox(
                    width: 16.w,
                  ),
                  Expanded(
                    child: TextFormField(
                      onChanged: (value) {},
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: AppColors.whiteLightColour,
                        hintText: AppTexts.searchYourLocationHere,
                        hintStyle: AppTextStyles.nunito14w400.white10,
                        contentPadding: EdgeInsets.symmetric(
                            vertical: 13.h, horizontal: 15.w),
                        border: OutlineInputBorder(
                          borderSide: BorderSide(
                              color: AppColors.blackDarkActiveColour,
                              width: 1.w),
                          borderRadius: BorderRadius.circular(40.r),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                              color: AppColors.primary6Colour, width: 1.w),
                          borderRadius: BorderRadius.circular(40.r),
                        ),
                        prefixIcon: Icon(Icons.search,
                            color: AppColors.whiteDarkerColour),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 16.w,
                  ),
                ],
              ),
            ),

            SizedBox(height: 37.h,),

            /// Card
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: 16.w),
              child: Card(
                elevation: 5,
                color: AppColors.whiteLightColour,
                shadowColor: AppColors.whiteDarkColour,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 13.h),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SvgPicture.asset(AppMedia.icnLocation3),

                          SizedBox(width: 4.w,),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Device location not enabled",
                                  style: AppTextStyles.nunito16w400.white8,
                                ),
                            
                                SizedBox(height: 10.h,),
                            
                                Padding(
                                  padding:EdgeInsets.only(right: 70.w),
                                  child: Text(
                                    AppTexts.tapToEnableLocation,
                                    style: AppTextStyles.nunito14w600.white6,
                                  ),
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                      SizedBox(height: 5.h,),
                      Divider(
                        height: 0.5.h,
                      ),
                      SizedBox(height: 16.h,),
                      Row(
                        children: [
                          SvgPicture.asset(
                            AppMedia.addIcon,
                            height: 20.h,
                            width: 20.w,
                          ),
                          SizedBox(width: 9.h,),
                          Text(
                            AppTexts.addAddress,
                            style: AppTextStyles.nunito14w400.white9,
                          ),
                          Spacer(),
                          SvgPicture.asset(
                            AppMedia.icnArrowRight,
                            height: 14.h,
                            width: 14.w,
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
