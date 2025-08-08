import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:therapist/core/common/widgets/common_button.dart';
import 'package:therapist/core/constants/texts_constants.dart';
import 'package:therapist/core/extentions/context_extensions.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';
import 'package:therapist/core/styles/app_text_styles.dart';
import 'package:therapist/features/my_account/presentation/pages/consultation_pricing_page.dart';
import 'package:therapist/features/my_account/presentation/pages/profile.dart';

import '../../../../core/common/app/cache_helper.dart';
import '../../../../core/constants/media_constants.dart';
import '../../../../core/services/injection/injectiontion_container.dart';
import '../../../../core/styles/app_colors.dart';
import '../../../auth/presentation/pages/welcome_screen.dart';
import 'calendar.dart';

class MyAccountScreen extends StatefulWidget {
  const MyAccountScreen({super.key});

  static const path = '/my_account';

  @override
  State<MyAccountScreen> createState() => _MyAccountScreenState();
}

class _MyAccountScreenState extends State<MyAccountScreen> {

  final cacheHelper = sl<CacheHelper>();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppTexts.myAccount,
          style: AppTextStyles.nunito16w800.black10,
        ),
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.whiteLightColour,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
          child: Column(
            children: [
              /// Profile
              InkWell(
                onTap: () {
                  context.push(ProfileScreen.path);
                },
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  child: Row(
                    children: [
                      Text(
                        AppTexts.profilePageTitle,
                        style: AppTextStyles.nunito14w600.black10,
                      ),
                      Spacer(),
                      SvgPicture.asset(AppMedia.icnArrowRight,
                          height: 20.h, width: 20.w)
                    ],
                  ),
                ),
              ),
              Divider(
                height: 1.h,
              ),

              /// Calendar

              InkWell(
                onTap: () {
                  context.push(CalendarScreenProvider.path);
                },
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  child: Row(
                    children: [
                      Text(
                        AppTexts.calendarPageTitle,
                        style: AppTextStyles.nunito14w600.black10,
                      ),
                      Spacer(),
                      SvgPicture.asset(AppMedia.icnArrowRight,
                          height: 20.h, width: 20.w)
                    ],
                  ),
                ),
              ),
              Divider(
                height: 1.h,
              ),

              /// Consultation Pricing
              InkWell(
                onTap: () {
                  context.push(ConsultationPricingScreen.path);
                },
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  child: Row(
                    children: [
                      Text(
                        AppTexts.consultationPricingPageTitle,
                        style: AppTextStyles.nunito14w600.black10,
                      ),
                      Spacer(),
                      SvgPicture.asset(AppMedia.icnArrowRight,
                          height: 20.h, width: 20.w)
                    ],
                  ),
                ),
              ),
              Divider(
                height: 1.h,
              ),

              /// Notifications
              InkWell(
                onTap: () {},
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  child: Row(
                    children: [
                      Text(
                        AppTexts.notificationsPageTitle,
                        style: AppTextStyles.nunito14w600.black10,
                      ),
                      Spacer(),
                      SvgPicture.asset(AppMedia.icnArrowRight,
                          height: 20.h, width: 20.w)
                    ],
                  ),
                ),
              ),
              Divider(
                height: 1.h,
              ),

              /// Privacy Policy
              InkWell(
                onTap: () {},
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  child: Row(
                    children: [
                      Text(
                        AppTexts.privacyPolicyPageTitle,
                        style: AppTextStyles.nunito14w600.black10,
                      ),
                      Spacer(),
                      SvgPicture.asset(AppMedia.icnArrowRight,
                          height: 20.h, width: 20.w)
                    ],
                  ),
                ),
              ),
              Divider(
                height: 1.h,
              ),

              /// Terms And Conditions

              InkWell(
                onTap: () {},
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  child: Row(
                    children: [
                      Text(
                        AppTexts.myAccountTermsAndConditions,
                        style: AppTextStyles.nunito14w600.black10,
                      ),
                      Spacer(),
                      SvgPicture.asset(AppMedia.icnArrowRight,
                          height: 20.h, width: 20.w)
                    ],
                  ),
                ),
              ),
              Divider(
                height: 1.h,
              ),

              /// Logout
              InkWell(
                onTap: () {

                  /// Logout Dialog

                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return Dialog(
                        backgroundColor: AppColors.whiteLightColour,
                        insetPadding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 16.h),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 16.h),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(AppTexts.myAccountLogout,style: AppTextStyles.nunito20w600.black4,),
                              SizedBox(height: 10.h,),
                              Text(AppTexts.logoutDesc,style: AppTextStyles.nunito14w400.white9),

                              SizedBox(height: 20.h,),
                              Row(
                                children: [
                                  Expanded(
                                      child: Padding(
                                        padding:  EdgeInsets.symmetric(horizontal: 5.w),
                                        child: ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(100.r),
                                              side: BorderSide(
                                                color: AppColors.errorColour,
                                                // Change this to your desired border color
                                                width: 1.w, // Adjust the width of the border
                                              ),
                                            ),
                                            backgroundColor: AppColors.whiteLightColour,
                                            padding: EdgeInsets.fromLTRB(15.w, 15.h, 15.w, 15.h),
                                          ),
                                          onPressed: (){
                                            cacheHelper.resetSession();
                                            context.pop();
                                            context.go(WelcomeScreen.path);

                                          },
                                          child: Text(
                                            AppTexts.logout,
                                            style: AppTextStyles.nunito14w800.error,
                                          ),
                                        ),
                                      )),



                                  Expanded(
                                    child: Padding(
                                      padding:  EdgeInsets.symmetric(horizontal: 5.w),
                                      child:
                                      CommonButton(
                                        buttonText: AppTexts.cancel,
                                        onTap: () {
                                          context.pop();
                                        }, textStyle: AppTextStyles.nunito14w800.white1,
                                        buttonWidth: context.width  ,
                                        backgroundColor: AppColors.primary5Colour,
                                      ),
                                    ),
                                  ),

                                ],
                              )
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  child: Row(
                    children: [
                      Text(
                        AppTexts.myAccountLogout,
                        style: AppTextStyles.nunito14w600.error,
                      ),
                      Spacer(),
                      SvgPicture.asset(AppMedia.icnLogout,
                          height: 20.h, width: 20.w),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
