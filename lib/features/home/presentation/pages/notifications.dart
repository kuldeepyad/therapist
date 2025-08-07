import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';

import '../../../../core/constants/texts_constants.dart';
import '../../../../core/styles/app_colors.dart';
import '../../../../core/styles/app_text_styles.dart';
import '../widgets/notifications_item.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  static const path = '/notifications';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.whiteLightColour,
        title: Text(
          AppTexts.notificationPageTitle,
          style: AppTextStyles.nunito16w800.black10,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: 16.w,vertical: 10),
          child: Column(
            children: [

              /// Notification list.

              ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  scrollDirection: Axis.vertical,
                  itemCount: 6,
                  itemBuilder: (context, index) {
                    return NotificationItem();
                  }),

              // NotificationItem(),
            ],
          ),
        ),
      ),
    );
  }
}

