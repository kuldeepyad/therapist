import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:therapist/core/constants/media_constants.dart';
import 'package:therapist/core/extentions/context_extensions.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';
import 'package:therapist/core/styles/app_colors.dart';
import 'package:therapist/core/styles/app_text_styles.dart';
import 'package:therapist/features/auth/presentation/pages/login_screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  static const path = '/welcome';

  @override
  _WelcomeScreenState createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final bool _isTermsChecked = true;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: PageView(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                children: [
                  _buildPage(
                      AppMedia.carousal1,
                      context.localization!.welcomeToSageTurtle,
                      context.localization!.expertiseHelp,
                      context),
                  _buildPage(
                      AppMedia.carousal2,
                      context.localization!.manageYourPractice,
                      context.localization!.intuitiveDashboard,
                      context),
                  _buildPage(
                      AppMedia.carousal3,
                      context.localization!.expandYourReach,
                      context.localization!.largerClientBase,
                      context),
                ],
              ),
            ),
            SizedBox(
              height: 20.h,
            ),
            _buildDotIndicator(),
            SizedBox(
              height: 20.h,
            ),
            Container(
              margin: EdgeInsets.fromLTRB(20.w, 0, 20.w, 0),
              width: context.width,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100.r),
                  ),
                  backgroundColor: AppColors.primary5Colour,
                  padding: EdgeInsets.fromLTRB(15.w, 15.h, 15.w, 15.h),
                ),
                onPressed: !_isTermsChecked
                    ? null
                    : () {
                        if (_currentPage < 2) {
                          _pageController.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut);
                        } else {
                          context.push(LoginScreen.path);
                        }
                      }, // Disable the button
                child: Text(
                  _currentPage == 2 ? 'Get Started' : 'Continue',
                  style: AppTextStyles.nunito16w600.white1,
                ),
              ),
            ),
            SizedBox(
              height: 46.h,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage(
      String image, String title, String description, BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SvgPicture.asset(
            image,
            height: 255.h,
          ),
          SizedBox(height: 36.h),
          Text(
            title,
            style: AppTextStyles.nunito20w800.primary7,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 12.h),
          Text(
            description,
            style: AppTextStyles.nunito16w600.white7,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildDotIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: EdgeInsets.symmetric(horizontal: 8.w),
          height: 10.h,
          width: 10.w,
          decoration: BoxDecoration(
            color: _currentPage == index
                ? AppColors.blackNormalColour
                : AppColors.whiteDarkColour,
            shape: BoxShape.circle,
          ),
        );
      }),
    );
  }
}
