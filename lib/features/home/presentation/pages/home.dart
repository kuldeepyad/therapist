// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:go_router/go_router.dart';
// import 'package:therapist/core/common/widgets/shimmer_effect.dart';
// import 'package:therapist/core/constants/media_constants.dart';
// import 'package:therapist/core/extentions/context_extensions.dart';
// import 'package:therapist/core/extentions/text_style_extentions.dart';
// import 'package:therapist/core/styles/app_colors.dart';
// import 'package:therapist/core/utils/utils.dart';
// import 'package:therapist/features/chats/presentation/pages/chats_screen.dart';
// import 'package:therapist/features/home/presentation/pages/book_appointment.dart';
// import 'package:therapist/features/home/presentation/pages/notifications.dart';
//
// import '../../../../core/common/app/cache_helper.dart';
// import '../../../../core/constants/texts_constants.dart';
// import '../../../../core/services/injection/injectiontion_container.dart';
// import '../../../../core/styles/app_text_styles.dart';
// import '../../../insights/presentation/pages/insights.dart';
// import '../../../sessions/presentation/manager/upcoming_appointment/upcoming_appointment_bloc.dart';
// import '../manager/earnings_counts/earning_bloc.dart';
// import '../widgets/up_coming_appointment_item.dart';
// import 'location_screen.dart';
//
// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});
//
//   static const path = '/home';
//
//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen> {
//   final cacheHelper = sl<CacheHelper>();
//   late final String? therapistId;
//   late final String? token;
//   String formattedNow = "";
//   String formattedFirstDay = "";
//
//   @override
//   void initState() {
//     token = cacheHelper.getAccessToken();
//     therapistId = cacheHelper.getTherapistId();
//     getCurrentUTC();
//
//     context.read<UpcomingAppointmentBloc>().add(GetUpcomingAppointmentEvent(token: token!, therapistId: therapistId ?? ""));
//
//     super.initState();
//   }
//
//   void getCurrentUTC(){
//     DateTime now = DateTime.now();
//     DateTime firstDayOfMonth = DateTime(now.year, now.month, 1);
//      formattedNow = formatDateTimeToUTC(now);
//      formattedFirstDay = formatDateTimeToUTC(firstDayOfMonth);
//
//     context.read<EarningBloc>().add(GetEarningEvent(token: token!, therapistId: therapistId ?? "", endDate: formattedNow, startDate: formattedFirstDay));
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: AppColors.whiteLightColour,
//         title: Row(
//           children: [
//             SvgPicture.asset(AppMedia.icnLocation, height: 20.h, width: 14.w),
//             SizedBox(
//               width: 9.w,
//             ),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 InkWell(
//                   onTap: () {
//                     context.push(LocationScreen.path);
//                   },
//                   child: Row(
//                     children: [
//                       Text(
//                         AppTexts.location,
//                         style: AppTextStyles.nunito14w800.black10,
//                       ),
//                       SvgPicture.asset(AppMedia.downArrowVector,
//                           height: 24.h, width: 24.w)
//                     ],
//                   ),
//                 ),
//                 InkWell(
//                   onTap: () {
//                     context.push(LocationScreen.path);
//                   },
//                   child: Text(
//                     AppTexts.locatAddress,
//                     style: AppTextStyles.nunito12w600.white8,
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//         actions: [
//           InkWell(
//             onTap: () {
//               context.push(NotificationsScreen.path);
//             },
//             child: SvgPicture.asset(AppMedia.icnNotifications,
//                 height: 24.h, width: 24.w),
//           ),
//           SizedBox(width: 14.w),
//           InkWell(
//               onTap: () {
//                 context.push(ChatsScreen.path);
//               },
//               child: SvgPicture.asset(AppMedia.icnMessage, height: 20.h, width: 20.w)),
//           SizedBox(width: 16.w),
//         ],
//       ),
//       body: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 16.w),
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               /// Card Total Earning.
//
//               SizedBox(
//                 height: 21.h,
//               ),
//
//
//               BlocBuilder<EarningBloc, EarningState>(
//                 builder: (context, state) {
//                   if (state is EarningLoading) {
//                     return Card(
//                       color: AppColors.whiteNormalColour,
//                       child: SizedBox(
//                         width: context.width,
//                         child: Padding(
//                           padding:
//                           EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               ShimmerEffect(width: 150.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//
//                               SizedBox(
//                                 height: 10.h,
//                               ),
//                               ShimmerEffect(width: 150.w,height: 30.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                               SizedBox(
//                                 height: 12.h,
//                               ),
//                               Row(
//                                 children: [
//                                   ShimmerEffect(width: 150.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                   Spacer(),
//                                   ShimmerEffect(width: 120.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                 ],
//                               ),
//                               SizedBox(
//                                 height: 2.h,
//                               ),
//                               Row(
//                                 children: [
//                                   ShimmerEffect(width: 50.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                   Spacer(),
//                                   ShimmerEffect(width: 50.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     );
//                   } else if (state is EarningSuccess) {
//                     final earnings = state.earning;
//                     return InkWell(
//                       onTap: (){
//                         context.go(InsightsScreen.path);
//                       },
//                       child: Card(
//                         elevation: 8,
//                         color: AppColors.whiteLightColour,
//                         shadowColor: AppColors.whiteDarkColour,
//                         child: SizedBox(
//                           width: context.width,
//                           child: Padding(
//                             padding:
//                             EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   AppTexts.totalEarning,
//                                   style: AppTextStyles.nunito14w600.white8,
//                                 ),
//                                 SizedBox(
//                                   height: 10.h,
//                                 ),
//                                 Row(
//                                   children: [
//                                     SvgPicture.asset(AppMedia.icnRupee,
//                                         height: 20.h, width: 20.w),
//                                     Text(
//                                       "${earnings.totalEarnings.toString()}/-",
//                                       style: AppTextStyles.nunito24w800.black10,
//                                     ),
//                                     Spacer(),
//                                     SvgPicture.asset(AppMedia.icnArrowRight,
//                                         height: 20.h, width: 20.w),
//                                   ],
//                                 ),
//                                 SizedBox(
//                                   height: 12.h,
//                                 ),
//                                 Row(
//                                   children: [
//                                     Text(
//                                       AppTexts.appointments,
//                                       style: AppTextStyles.nunito14w400.black10,
//                                     ),
//                                     Spacer(),
//                                     Text(
//                                       AppTexts.liveChat,
//                                       style: AppTextStyles.nunito14w400.black10,
//                                     ),
//                                   ],
//                                 ),
//                                 SizedBox(
//                                   height: 2.h,
//                                 ),
//                                 Row(
//                                   children: [
//                                     Text(
//                                       earnings.appointmentsCount.toString(),
//                                       style: AppTextStyles.nunito12w400.white9,
//                                     ),
//                                     Spacer(),
//                                     Text(
//                                       earnings.liveChatCount.toString(),
//                                       style: AppTextStyles.nunito12w400.white9,
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                     );
//                   } else if (state is EarningError) {
//                     return Center(child: Text(state.message));
//                   } else {
//                     return Container();
//                   }
//                 },
//               ),
//
//               /// card Book session & Live Chat
//               SizedBox(
//                 height: 15.h,
//               ),
//               Row(
//                 children: [
//                   Expanded(
//                     child: Card(
//                       elevation: 8,
//                       color: AppColors.whiteLightColour,
//                       shadowColor: AppColors.whiteDarkColour,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(
//                             16.r), // Adjust radius as needed
//                       ),
//                       child: Column(
//                         children: [
//                           Container(
//                             width: context.width,
//                             height: 100.h,
//                             decoration: BoxDecoration(
//                                 color: AppColors.primary2Colour,
//                                 borderRadius: BorderRadius.only(
//                                   topLeft: Radius.circular(16.r),
//                                   topRight: Radius.circular(16.r),
//                                 )),
//
//                             child: Padding(
//                               padding: EdgeInsets.symmetric(
//                                   horizontal: 10.w, vertical: 10.h),
//                               child: SvgPicture.asset(
//                                 AppMedia.bookSession,
//                               ),
//                             ),
//                             // Image.asset(AppMedia.bookAppointment,height: 40.h,width: 60.w,),
//                           ),
//                           Padding(
//                             padding: EdgeInsets.symmetric(
//                                 horizontal: 6.w, vertical: 6.h),
//                             child: SizedBox(
//                               width: context.width,
//                               child: ElevatedButton(
//                                 style: ElevatedButton.styleFrom(
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(100.r),
//                                     side: BorderSide(
//                                       color: AppColors.primary4Colour,
//                                       // Change this to your desired border color
//                                       width: 1.w, // Adjust the width of the border
//                                     ),
//                                   ),
//                                   backgroundColor: AppColors.primary4Colour,
//                                   padding: EdgeInsets.fromLTRB(1.w, 12.h, 1.w, 12.h),
//                                 ),
//                                 onPressed: () {
//                                   context.push(BookAppointmentScreen.path);
//                                 },
//                                 child: Text(
//                                   AppTexts.bookASessionButtonText,
//                                   style: AppTextStyles.nunito14w800.white1,
//                                 ),
//                               ),
//                             ),
//                           )
//                         ],
//                       ),
//                     ),
//                   ),
//                   SizedBox(width: 8.w,),
//                   Expanded(
//                     child: Card(
//                       elevation: 8,
//                       color: AppColors.whiteLightColour,
//                       shadowColor: AppColors.whiteDarkColour,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(
//                             16.r), // Adjust radius as needed
//                       ),
//                       child: Column(
//                         children: [
//                           Container(
//                             width: context.width,
//                             height: 100.h,
//                             decoration: BoxDecoration(
//                                 color: AppColors.primary2Colour,
//                                 borderRadius: BorderRadius.only(
//                                   topLeft: Radius.circular(16.r),
//                                   topRight: Radius.circular(16.r),
//                                 )),
//                             child: Padding(
//                               padding: EdgeInsets.symmetric(
//                                   horizontal: 10.w, vertical: 10.h),
//                               child: SvgPicture.asset(
//                                 AppMedia.icnChat,
//                               ),
//                             ),
//                             // Image.asset(AppMedia.bookAppointment,height: 40.h,width: 60.w,),
//                           ),
//                           Padding(
//                             padding: EdgeInsets.symmetric(
//                                 horizontal: 6.w, vertical: 6.h),
//                             child:
//                             SizedBox(
//                               width: context.width,
//                               child: ElevatedButton(
//                                 style: ElevatedButton.styleFrom(
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(100.r),
//                                     side: BorderSide(
//                                       color: AppColors.primary4Colour,
//                                       // Change this to your desired border color
//                                       width: 1.w, // Adjust the width of the border
//                                     ),
//                                   ),
//                                   backgroundColor: AppColors.primary4Colour,
//                                   padding: EdgeInsets.fromLTRB(1.w, 12.h, 1.w, 12.h),
//                                 ),
//                                 onPressed: () {
//                                   context.push(ChatsScreen.path);
//                                 },
//                                 child: Text(
//                                   AppTexts.liveChat,
//                                   style: AppTextStyles.nunito14w800.white1,
//                                 ),
//                               ),
//                             ),
//                           )
//                         ],
//                       ),
//                     ),
//                   )
//
//                   // CommonButton(buttonText: "buttonText", onTap: (){}, textStyle: AppTextStyles.nunito14w800.white1, buttonWidth: context.width, backgroundColor:  AppColors.primary5Colour)
//                 ],
//               ),
//
//               SizedBox(
//                 height: 12.h,
//               ),
//
//               /// upcoming Appointments
//               Text(
//                 AppTexts.upcomingAppointments,
//                 style: AppTextStyles.nunito16w600.black10,
//               ),
//               SizedBox(
//                 height: 12.h,
//               ),
//
//               BlocBuilder<UpcomingAppointmentBloc, UpcomingAppointmentState>(
//                 builder: (context, state) {
//                   if (state is UpcomingAppointmentLoading) {
//                     return
//
//                       ListView.builder(
//                           shrinkWrap: true,
//                           physics: const NeverScrollableScrollPhysics(),
//                           scrollDirection: Axis.vertical,
//                           itemCount: 2,
//                           itemBuilder: (context, index) {
//                             return  Padding(
//                               padding:  EdgeInsets.symmetric(vertical: 8.h),
//                               child: Card(
//                                 color: AppColors.whiteNormalColour,
//                                 child: SizedBox(
//                                   width: context.width,
//                                   child: Padding(
//                                     padding:
//                                     EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
//                                     child: Column(
//                                       children: [
//                                         Row(
//                                           children: [
//                                             ShimmerEffect(width: 80.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                             Expanded(
//                                               child: ShimmerEffect(width: 150.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                             ),
//                                           ],
//                                         ),
//                                         SizedBox(
//                                           height: 10.h,
//                                         ),
//                                         Row(
//                                           children: [
//                                             Container(
//                                               height: 38.h,
//                                               width: 38.w,
//                                               decoration: BoxDecoration(
//                                                 color: AppColors.whiteNormalActiveColour,
//                                                 borderRadius: BorderRadius.circular(100.r),
//                                               ),
//                                               child: Center(
//                                                 child: ShimmerEffect(width: 20.w,height: 20.h,color: AppColors.whiteDarkActiveColour,radius: 20.r,),
//                                               ),
//                                             ),
//                                             SizedBox(
//                                               width: 10.w,
//                                             ),
//                                             Column(
//                                               crossAxisAlignment: CrossAxisAlignment.start,
//                                               children: [
//                                                 ShimmerEffect(width: 150.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                                 SizedBox(height: 5.h,),
//                                                 ShimmerEffect(width: 150.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                               ],
//                                             ),
//                                           ],
//                                         ),
//                                         SizedBox(
//                                           height: 10.h,
//                                         ),
//                                         Divider(),
//                                         SizedBox(
//                                           height: 10.h,
//                                         ),
//                                         Row(
//                                           children: [
//                                             ShimmerEffect(width: 80.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                             Spacer(),
//                                             ShimmerEffect(width: 80.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                           ],
//                                         ),
//                                         SizedBox(
//                                           height: 10.h,
//                                         ),
//                                         Row(
//                                           children: [
//                                             Container(
//                                               height: 18.h,
//                                               width: 18.w,
//                                               decoration: BoxDecoration(
//                                                 color: AppColors.whiteNormalHoverColour,
//                                                 borderRadius: BorderRadius.circular(10.r),
//                                               ),
//                                             ),
//                                             SizedBox(
//                                               width: 10.w,
//                                             ),
//                                             ShimmerEffect(width: 50.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                             Spacer(),
//                                             ShimmerEffect(width: 110.w,height: 40.h,color: AppColors.whiteDarkActiveColour,radius: 50.r,),
//                                           ],
//                                         )
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             );
//                           });
//
//                   } else if (state is UpcomingAppointmentSuccess) {
//                     final appointments = state.appointments;
//                     return ListView.builder(
//                         shrinkWrap: true,
//                         physics: const NeverScrollableScrollPhysics(),
//                         scrollDirection: Axis.vertical,
//                         itemCount: appointments.length>10?10:appointments.length,
//                         itemBuilder: (context, index) {
//                           return UpComingAppointmentItem(
//                             appointment: appointments[index],
//                           );
//                         });
//                   } else if (state is UpcomingAppointmentError) {
//                     return Center(child: Text(state.message));
//                   } else {
//                     return Container();
//                   }
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:therapist/core/common/widgets/shimmer_effect.dart';
import 'package:therapist/core/constants/media_constants.dart';
import 'package:therapist/core/extentions/context_extensions.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';
import 'package:therapist/core/styles/app_colors.dart';
import 'package:therapist/core/utils/utils.dart';
import 'package:therapist/features/chats/presentation/pages/chats_screen.dart';
import 'package:therapist/features/home/presentation/pages/book_appointment.dart';
import 'package:therapist/features/home/presentation/pages/notifications.dart';

import '../../../../core/common/app/cache_helper.dart';
import '../../../../core/constants/texts_constants.dart';
import '../../../../core/services/injection/injectiontion_container.dart';
import '../../../../core/styles/app_text_styles.dart';
import '../../../insights/presentation/pages/insights.dart';
import '../../../sessions/presentation/manager/upcoming_appointment/upcoming_appointment_bloc.dart';
import '../manager/earnings_counts/earning_bloc.dart';
import '../widgets/up_coming_appointment_item.dart';
import 'location_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static const path = '/home';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final cacheHelper = sl<CacheHelper>();
  late final String? therapistId;
  late final String? token;
  String formattedNow = "";
  String formattedFirstDay = "";

  @override
  void initState() {
    token = cacheHelper.getAccessToken();
    therapistId = cacheHelper.getTherapistId();
    getCurrentUTC();

    context.read<UpcomingAppointmentBloc>().add(GetUpcomingAppointmentEvent(
        token: token!, therapistId: therapistId ?? ""));

    super.initState();
  }

  void getCurrentUTC() {
    DateTime now = DateTime.now();
    DateTime firstDayOfMonth = DateTime(now.year, now.month, 1);
    formattedNow = formatDateTimeToUTC(now);
    formattedFirstDay = formatDateTimeToUTC(firstDayOfMonth);

    context.read<EarningBloc>().add(GetEarningEvent(
        token: token!,
        therapistId: therapistId ?? "",
        endDate: formattedNow,
        startDate: formattedFirstDay));
  }

  // Reusable widget for empty/error states
  Widget _buildEmptyState(String message) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 40.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              AppMedia.icnNoData,
              height: 70.h,
              width: 90.w,
            ),
            SizedBox(height: 16.h),
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTextStyles.nunito14w600.primary4,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.whiteLightColour,
        title: Row(
          children: [
            SvgPicture.asset(AppMedia.icnLocation, height: 20.h, width: 14.w),
            SizedBox(
              width: 9.w,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InkWell(
                  onTap: () {
                    context.push(LocationScreen.path);
                  },
                  child: Row(
                    children: [
                      Text(
                        AppTexts.location,
                        style: AppTextStyles.nunito14w800.black10,
                      ),
                      SvgPicture.asset(AppMedia.downArrowVector,
                          height: 24.h, width: 24.w)
                    ],
                  ),
                ),
                InkWell(
                  onTap: () {
                    context.push(LocationScreen.path);
                  },
                  child: Text(
                    AppTexts.locatAddress,
                    style: AppTextStyles.nunito12w600.white8,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          InkWell(
            onTap: () {
              context.push(NotificationsScreen.path);
            },
            child: SvgPicture.asset(AppMedia.icnNotifications,
                height: 24.h, width: 24.w),
          ),
          SizedBox(width: 14.w),
          InkWell(
              onTap: () {
                context.push(ChatsScreen.path);
              },
              child: SvgPicture.asset(AppMedia.icnMessage,
                  height: 20.h, width: 20.w)),
          SizedBox(width: 16.w),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Card Total Earning.
              SizedBox(height: 21.h),
              BlocBuilder<EarningBloc, EarningState>(
                builder: (context, state) {
                  if (state is EarningLoading) {
                    return Card(
                      color: AppColors.whiteNormalColour,
                      child: SizedBox(
                        width: context.width,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: 16.w, vertical: 16.h),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ShimmerEffect(
                                width: 150.w,
                                height: 10.h,
                                color: AppColors.whiteDarkActiveColour,
                                radius: 10.r,
                              ),
                              SizedBox(height: 10.h),
                              ShimmerEffect(
                                width: 150.w,
                                height: 30.h,
                                color: AppColors.whiteDarkActiveColour,
                                radius: 10.r,
                              ),
                              SizedBox(height: 12.h),
                              Row(
                                children: [
                                  ShimmerEffect(
                                    width: 150.w,
                                    height: 10.h,
                                    color: AppColors.whiteDarkActiveColour,
                                    radius: 10.r,
                                  ),
                                  Spacer(),
                                  ShimmerEffect(
                                    width: 120.w,
                                    height: 10.h,
                                    color: AppColors.whiteDarkActiveColour,
                                    radius: 10.r,
                                  ),
                                ],
                              ),
                              SizedBox(height: 2.h),
                              Row(
                                children: [
                                  ShimmerEffect(
                                    width: 50.w,
                                    height: 10.h,
                                    color: AppColors.whiteDarkActiveColour,
                                    radius: 10.r,
                                  ),
                                  Spacer(),
                                  ShimmerEffect(
                                    width: 50.w,
                                    height: 10.h,
                                    color: AppColors.whiteDarkActiveColour,
                                    radius: 10.r,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  } else if (state is EarningSuccess) {
                    final earnings = state.earning;
                    return InkWell(
                      onTap: () {
                        context.go(InsightsScreen.path);
                      },
                      child: Card(
                        elevation: 8,
                        color: AppColors.whiteLightColour,
                        shadowColor: AppColors.whiteDarkColour,
                        child: SizedBox(
                          width: context.width,
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 16.w, vertical: 16.h),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  AppTexts.totalEarning,
                                  style: AppTextStyles.nunito14w600.white8,
                                ),
                                SizedBox(height: 10.h),
                                Row(
                                  children: [
                                    SvgPicture.asset(AppMedia.icnRupee,
                                        height: 20.h, width: 20.w),
                                    Text(
                                      "${earnings.totalEarnings.toStringAsFixed(0)}/-",
                                      style: AppTextStyles.nunito24w800.black10,
                                    ),
                                    Spacer(),
                                    SvgPicture.asset(AppMedia.icnArrowRight,
                                        height: 20.h, width: 20.w),
                                  ],
                                ),
                                SizedBox(height: 12.h),
                                Row(
                                  children: [
                                    Text(
                                      AppTexts.appointments,
                                      style: AppTextStyles.nunito14w400.black10,
                                    ),
                                    Spacer(),
                                    Text(
                                      AppTexts.liveChat,
                                      style: AppTextStyles.nunito14w400.black10,
                                    ),
                                  ],
                                ),
                                SizedBox(height: 2.h),
                                Row(
                                  children: [
                                    Text(
                                      earnings.appointmentsCount.toStringAsFixed(0),
                                      style: AppTextStyles.nunito12w400.white9,
                                    ),
                                    Spacer(),
                                    Text(
                                      earnings.liveChatCount.toStringAsFixed(0),
                                      style: AppTextStyles.nunito12w400.white9,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  } else if (state is EarningError) {
                    return Center(child: Text(state.message));
                  } else {
                    return Container();
                  }
                },
              ),

              /// card Book session & Live Chat
              SizedBox(height: 15.h),
              Row(
                children: [
                  Expanded(
                    child: Card(
                      elevation: 8,
                      color: AppColors.whiteLightColour,
                      shadowColor: AppColors.whiteDarkColour,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Column(
                        children: [
                          Container(
                            width: context.width,
                            height: 100.h,
                            decoration: BoxDecoration(
                                color: AppColors.primary2Colour,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(16.r),
                                  topRight: Radius.circular(16.r),
                                )),
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 10.w, vertical: 10.h),
                              child: SvgPicture.asset(AppMedia.bookSession),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 6.w, vertical: 6.h),
                            child: SizedBox(
                              width: context.width,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(100.r),
                                    side: BorderSide(
                                      color: AppColors.primary4Colour,
                                      width: 1.w,
                                    ),
                                  ),
                                  backgroundColor: AppColors.primary4Colour,
                                  padding: EdgeInsets.fromLTRB(1.w, 12.h, 1.w, 12.h),
                                ),
                                onPressed: () {
                                  context.push(BookAppointmentScreen.path);
                                },
                                child: Text(
                                  AppTexts.bookASessionButtonText,
                                  style: AppTextStyles.nunito14w800.white1,
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Card(
                      elevation: 8,
                      color: AppColors.whiteLightColour,
                      shadowColor: AppColors.whiteDarkColour,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Column(
                        children: [
                          Container(
                            width: context.width,
                            height: 100.h,
                            decoration: BoxDecoration(
                                color: AppColors.primary2Colour,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(16.r),
                                  topRight: Radius.circular(16.r),
                                )),
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 10.w, vertical: 10.h),
                              child: SvgPicture.asset(AppMedia.icnChat),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 6.w, vertical: 6.h),
                            child: SizedBox(
                              width: context.width,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(100.r),
                                    side: BorderSide(
                                      color: AppColors.primary4Colour,
                                      width: 1.w,
                                    ),
                                  ),
                                  backgroundColor: AppColors.primary4Colour,
                                  padding: EdgeInsets.fromLTRB(1.w, 12.h, 1.w, 12.h),
                                ),
                                onPressed: () {
                                  context.push(ChatsScreen.path);
                                },
                                child: Text(
                                  AppTexts.liveChat,
                                  style: AppTextStyles.nunito14w800.white1,
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  )
                ],
              ),

              SizedBox(height: 12.h),

              /// upcoming Appointments
              Text(
                AppTexts.upcomingAppointments,
                style: AppTextStyles.nunito16w600.black10,
              ),
              SizedBox(height: 12.h),
              BlocBuilder<UpcomingAppointmentBloc, UpcomingAppointmentState>(
                builder: (context, state) {
                  if (state is UpcomingAppointmentLoading) {
                    return ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: 2,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: EdgeInsets.symmetric(vertical: 8.h),
                            child: Card(
                              color: AppColors.whiteNormalColour,
                              child: SizedBox(
                                width: context.width,
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 16.w, vertical: 16.h),
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          ShimmerEffect(
                                            width: 80.w,
                                            height: 10.h,
                                            color: AppColors.whiteDarkActiveColour,
                                            radius: 10.r,
                                          ),
                                          Expanded(
                                            child: ShimmerEffect(
                                              width: 150.w,
                                              height: 10.h,
                                              color: AppColors.whiteDarkActiveColour,
                                              radius: 10.r,
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 10.h),
                                      Row(
                                        children: [
                                          Container(
                                            height: 38.h,
                                            width: 38.w,
                                            decoration: BoxDecoration(
                                              color: AppColors.whiteNormalActiveColour,
                                              borderRadius: BorderRadius.circular(100.r),
                                            ),
                                            child: Center(
                                              child: ShimmerEffect(
                                                width: 20.w,
                                                height: 20.h,
                                                color: AppColors.whiteDarkActiveColour,
                                                radius: 20.r,
                                              ),
                                            ),
                                          ),
                                          SizedBox(width: 10.w),
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              ShimmerEffect(
                                                width: 150.w,
                                                height: 10.h,
                                                color: AppColors.whiteDarkActiveColour,
                                                radius: 10.r,
                                              ),
                                              SizedBox(height: 5.h),
                                              ShimmerEffect(
                                                width: 150.w,
                                                height: 10.h,
                                                color: AppColors.whiteDarkActiveColour,
                                                radius: 10.r,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 10.h),
                                      Divider(),
                                      SizedBox(height: 10.h),
                                      Row(
                                        children: [
                                          ShimmerEffect(
                                            width: 80.w,
                                            height: 10.h,
                                            color: AppColors.whiteDarkActiveColour,
                                            radius: 10.r,
                                          ),
                                          Spacer(),
                                          ShimmerEffect(
                                            width: 80.w,
                                            height: 10.h,
                                            color: AppColors.whiteDarkActiveColour,
                                            radius: 10.r,
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 10.h),
                                      Row(
                                        children: [
                                          Container(
                                            height: 18.h,
                                            width: 18.w,
                                            decoration: BoxDecoration(
                                              color: AppColors.whiteNormalHoverColour,
                                              borderRadius: BorderRadius.circular(10.r),
                                            ),
                                          ),
                                          SizedBox(width: 10.w),
                                          ShimmerEffect(
                                            width: 50.w,
                                            height: 10.h,
                                            color: AppColors.whiteDarkActiveColour,
                                            radius: 10.r,
                                          ),
                                          Spacer(),
                                          ShimmerEffect(
                                            width: 110.w,
                                            height: 40.h,
                                            color: AppColors.whiteDarkActiveColour,
                                            radius: 50.r,
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        });
                  } else if (state is UpcomingAppointmentSuccess) {
                    final appointments = state.appointments;
                    if (appointments.isEmpty) {
                      return _buildEmptyState("No Upcoming Appointments Found!");
                    }
                    return ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: appointments.length > 10 ? 10 : appointments.length,
                        itemBuilder: (context, index) {
                          return UpComingAppointmentItem(
                            appointment: appointments[index],
                          );
                        });
                  } else if (state is UpcomingAppointmentError) {
                    return _buildEmptyState("No Upcoming Appointments Found!");
                  } else {
                    return Container();
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}