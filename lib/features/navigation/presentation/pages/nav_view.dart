import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:therapist/core/constants/media_constants.dart';
import 'package:therapist/core/constants/texts_constants.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';
import 'package:therapist/core/styles/app_colors.dart';
import 'package:therapist/core/styles/app_text_styles.dart';
import 'package:therapist/features/home/presentation/pages/home.dart';
import 'package:therapist/features/insights/presentation/pages/insights.dart';
import 'package:therapist/features/sessions/presentation/pages/session.dart';

import '../../../my_account/presentation/pages/my_account.dart';

class NaigationScreen extends StatelessWidget {
  // const NavView({super.key});
  final Widget child;

  const NaigationScreen({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: child),


      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppColors.whiteLightColour,
        currentIndex: _calculateSelectedIndex(context),
        onTap: (int index) {
          _onItemTapped(index, context);
        },
        selectedLabelStyle: AppTextStyles.nunito12w800.primary4,
        unselectedLabelStyle: AppTextStyles.nunito12w400.white10,
        selectedItemColor: AppColors.primary4Colour,
        unselectedItemColor: AppColors.whiteDarkerColour,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: Padding(
              padding: EdgeInsets.symmetric(vertical: 5.h),
              child: SvgPicture.asset(
                height: 20.h,
                width: 20.h,
                AppMedia.homePageIconActiveVector,
                colorFilter: ColorFilter.mode(
                    _calculateSelectedIndex(context) == 0
                        ? AppColors.primary4Colour
                        : AppColors.whiteDarkerColour,
                    BlendMode.srcIn),
              ),
            ),
            label: AppTexts.home,
            tooltip: AppTexts.home,
          ),
          BottomNavigationBarItem(
            icon: Padding(
              padding: EdgeInsets.symmetric(vertical: 5.h),
              child: SvgPicture.asset(
                height: 20.h,
                width: 20.h,
                AppMedia.bottomInsights,
                colorFilter: ColorFilter.mode(
                    _calculateSelectedIndex(context) == 1
                        ? AppColors.primary4Colour
                        : AppColors.whiteDarkerColour,
                    BlendMode.srcIn),
              ),
            ),
            label: AppTexts.insights,
            tooltip: AppTexts.insights,
          ),
          BottomNavigationBarItem(
            icon: Padding(
              padding: EdgeInsets.symmetric(vertical: 5.h),
              child: SvgPicture.asset(
                height: 20.h,
                width: 20.h,
                AppMedia.bottomSession,
                colorFilter: ColorFilter.mode(
                    _calculateSelectedIndex(context) == 2
                        ? AppColors.primary4Colour
                        : AppColors.whiteDarkerColour,
                    BlendMode.srcIn),
              ),
            ),
            label: AppTexts.session,
            tooltip: AppTexts.session,
          ),
          BottomNavigationBarItem(
            icon: Padding(
              padding: EdgeInsets.symmetric(vertical: 5.h),
              child: SvgPicture.asset(
                height: 20.h,
                width: 20.h,
                AppMedia.bottomMyAccount,
                colorFilter: ColorFilter.mode(
                    _calculateSelectedIndex(context) == 3
                        ? AppColors.primary4Colour
                        : AppColors.whiteDarkerColour,
                    BlendMode.srcIn),
              ),
            ),
            label: AppTexts.myAccount,
            tooltip: AppTexts.myAccount,
          ),
        ],
      ),
    );
  }
}

int _calculateSelectedIndex(BuildContext context) {
  final GoRouter router = GoRouter.of(context);
  final String location =
      router.routerDelegate.currentConfiguration.uri.toString();

  if (location.startsWith(HomeScreen.path)) {
    return 0;
  }
  if (location.startsWith(InsightsScreen.path)) {
    return 1;
  }
  if (location.startsWith(SessionScreen.path)) {
    return 2;
  }
  if (location.startsWith(MyAccountScreen.path)) {
    return 3;
  }
  return 0;
}

void _onItemTapped(int index, BuildContext context) {
  switch (index) {
    case 0:
      context.go(HomeScreen.path);
      break;
    case 1:
      context.go(InsightsScreen.path);
      break;
    case 2:
      context.go(SessionScreen.path);
      break;
    case 3:
      context.go(MyAccountScreen.path);
      break;
  }
}
