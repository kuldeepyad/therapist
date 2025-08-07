import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';

import '../../../../core/common/app/cache_helper.dart';
import '../../../../core/constants/texts_constants.dart';
import '../../../../core/services/injection/injectiontion_container.dart';
import '../../../../core/styles/app_colors.dart';
import '../../../../core/styles/app_text_styles.dart';
import '../widgets/client_page.dart';
import '../widgets/my_appointment_page.dart';

class SessionScreen extends StatefulWidget {
  const SessionScreen({super.key});

  static const path = '/session';

  @override
  State<SessionScreen> createState() => _SessionScreenState();
}

class _SessionScreenState extends State<SessionScreen> {


  final cacheHelper = sl<CacheHelper>();
  late final String? userId;
  late final String? token;

  @override
  void initState() {
    token = cacheHelper.getAccessToken();
    userId = cacheHelper.getTherapistId();

    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        backgroundColor: AppColors.whiteLightColour,
        title: Text(
          AppTexts.session,
          style: AppTextStyles.nunito16w800.black10,
        ),
      ),
      body: DefaultTabController(
        length: 2,
        child: Column(
          children: [
            SizedBox(height: 10.h),
            Container(
              height: 50.h,
              margin: EdgeInsets.symmetric(horizontal: 15.w),
              padding: EdgeInsets.fromLTRB(6.w, 6.h, 6.w, 6.h),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(52.r),
                  color: AppColors.whiteLightColour,
                  border: Border.all(
                      color: AppColors.blackDarkerColour, width: 1.w)),
              child: TabBar(
                labelStyle: AppTextStyles.nunito16w600,
                unselectedLabelStyle: AppTextStyles.nunito16w600,
                labelColor: AppColors.whiteLightColour,
                unselectedLabelColor: AppColors.blackDarkerColour,
                indicatorColor: AppColors.primary5Colour,
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                indicator: BoxDecoration(
                  color: AppColors.primary5Colour,
                  borderRadius: BorderRadius.circular(52.r),
                ),
                tabs: [
                  Tab(
                    text: AppTexts.sessionMyAppointmentTab,
                  ),
                  Tab(
                    text: AppTexts.sessionClientTab,
                  ),
                ],
              ),
            ),
            Expanded(
                child: TabBarView(
              physics: NeverScrollableScrollPhysics(),
              children: [
                /// MY Appointment

                Padding(
                  padding: EdgeInsets.symmetric(vertical: 10.h),
                  child: MyAppointmentsPage(),
                ),

                /// Client

                ClientPage(),
              ],
            ))
          ],
        ),
      ),
    );
  }
}


