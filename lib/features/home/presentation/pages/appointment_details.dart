// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:intl/intl.dart';
// import 'package:therapist/core/constants/media_constants.dart';
// import 'package:therapist/core/extentions/context_extensions.dart';
// import 'package:therapist/core/extentions/text_style_extentions.dart';
// import 'package:therapist/features/auth/domain/entities/therapist_entity.dart';
//
// import '../../../../core/common/app/cache_helper.dart';
// import '../../../../core/common/widgets/common_outline_button.dart';
// import '../../../../core/constants/texts_constants.dart';
// import '../../../../core/services/injection/injectiontion_container.dart';
// import '../../../../core/styles/app_colors.dart';
// import '../../../../core/styles/app_text_styles.dart';
// import '../../../../core/utils/global_time_stream.dart';
// import '../../../../core/utils/utils.dart';
// import '../../../sessions/presentation/manager/appointment_details/appointment_details_bloc.dart';
// import 'package:url_launcher/url_launcher.dart';
//
// class AppointmentDetailsScreen extends StatefulWidget {
//   const AppointmentDetailsScreen({super.key, required this.appointmentId});
//
//   static const path = '/appointmentDetails';
//
//   final String appointmentId;
//
//   @override
//   State<AppointmentDetailsScreen> createState() =>
//       _AppointmentDetailsScreenState();
// }
//
// class _AppointmentDetailsScreenState extends State<AppointmentDetailsScreen> {
//   final cacheHelper = sl<CacheHelper>();
//   late final String? userId;
//   late final String? token;
//   late final TherapistEntity? user;
//
//   @override
//   void initState() {
//     token = cacheHelper.getAccessToken();
//     userId = cacheHelper.getTherapistId();
//     user = cacheHelper.getTherapist();
//
//     context.read<AppointmentDetailsBloc>().add(GetAppointmentDetailsEvent(
//         token: token!, appointmentId: widget.appointmentId));
//
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: AppColors.whiteLightColour,
//         title: Text(
//           AppTexts.appointmentDetailPageTitle,
//           style: AppTextStyles.nunito16w800.black10,
//         ),
//       ),
//       body: BlocBuilder<AppointmentDetailsBloc, AppointmentDetailsState>(
//         builder: (context, state) {
//           if (state is AppointmentDetailsLoading) {
//             return const Center(child: CircularProgressIndicator());
//           } else if (state is AppointmentDetailsSuccess) {
//             final appointmentDetails = state.appointmentDetails;
//
//             final bookingDate =
//                 appointmentDetails.appointmentDetails.bookingDate;
//             final startTime = parseTime(
//                 appointmentDetails
//                     .appointmentDetails.bookingSlots.first.scheduleFrom,
//                 bookingDate);
//             final endTime = parseTime(
//                 appointmentDetails
//                     .appointmentDetails.bookingSlots.last.scheduleTo,
//                 bookingDate);
//             final enableTime = startTime.subtract(const Duration(minutes: 15));
//
//             String appointmentDateStr = DateFormat('MMMM d, yyyy')
//                 .format(appointmentDetails.appointmentDetails.bookingDate);
//             String startTimeStr = convert12Hour(appointmentDetails
//                 .appointmentDetails.bookingSlots.first.scheduleFrom);
//             String endTimeStr = convert12Hour(appointmentDetails
//                 .appointmentDetails.bookingSlots.last.scheduleTo);
//
//             String paymentStatus = "";
//             String bookingStatus = "";
//
//             if (appointmentDetails.appointmentDetails.paymentStatus == 1) {
//               paymentStatus = "Paid";
//             } else {
//               paymentStatus = "Un-Paid";
//             }
//
//             if (appointmentDetails.appointmentDetails.bookingStatus == 1) {
//               bookingStatus = "Upcoming";
//             } else if (appointmentDetails.appointmentDetails.bookingStatus ==
//                 2) {
//               bookingStatus = "Completed";
//             } else {
//               bookingStatus = "Cancelled";
//             }
//
//             return Padding(
//               padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   /// Appointment id
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         children: [
//                           Text(
//                             AppTexts.appointmentId,
//                             style: AppTextStyles.nunito14w800.black10,
//                           ),
//                           Text(
//                             appointmentDetails.appointmentDetails.appointmentNo,
//                             style: AppTextStyles.nunito14w800.black10,
//                           ),
//                         ],
//                       ),
//
//                       SizedBox(
//                         height: 20.h,
//                       ),
//
//                       /// client id card
//                       Card(
//                         color: AppColors.whiteLightColour,
//                         elevation: 5,
//                         child: Padding(
//                           padding: EdgeInsets.symmetric(
//                               horizontal: 16.w, vertical: 10.h),
//                           child: Row(
//                             // crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               /// S LOGO
//                               Container(
//                                   height: 60.h,
//                                   width: 60.w,
//                                   decoration: BoxDecoration(
//                                     color: AppColors.primary3Colour,
//                                     borderRadius: BorderRadius.circular(500.r),
//                                   ),
//                                   child: Center(
//                                     child: Text(
//                                       appointmentDetails.userDetails.name
//                                           .substring(0, 1),
//                                       style: AppTextStyles.nunito36w600.white10,
//                                     ),
//                                   )),
//
//                               SizedBox(
//                                 width: 15.w,
//                               ),
//
//                               ///Client ids
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       appointmentDetails.userDetails.name,
//                                       style: AppTextStyles.nunito16w800.black10,
//                                     ),
//                                     SizedBox(
//                                       height: 5.h,
//                                     ),
//                                     Text(
//                                       "${AppTexts.clientId} ${appointmentDetails.userDetails.id}",
//                                       style: AppTextStyles.nunito12w400.white10,
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//
//                       SizedBox(
//                         height: 20.h,
//                       ),
//
//                       /// Scheduled Appointment
//
//                       Text(
//                         AppTexts.scheduledAppointment,
//                         style: AppTextStyles.nunito14w800.black10,
//                       ),
//
//                       SizedBox(
//                         height: 20.h,
//                       ),
//
//                       Padding(
//                         padding: EdgeInsets.symmetric(vertical: 10.h),
//                         child: Row(
//                           children: [
//                             Text(
//                               AppTexts.date,
//                               style: AppTextStyles.nunito12w600.white10,
//                             ),
//                             Spacer(),
//                             Text(
//                               appointmentDateStr,
//                               style: AppTextStyles.nunito12w600.white10,
//                             ),
//                           ],
//                         ),
//                       ),
//
//                       Padding(
//                         padding: EdgeInsets.symmetric(vertical: 10.h),
//                         child: Row(
//                           children: [
//                             Text(
//                               AppTexts.time,
//                               style: AppTextStyles.nunito12w600.white10,
//                             ),
//                             Spacer(),
//                             Text(
//                               "$startTimeStr - $endTimeStr",
//                               style: AppTextStyles.nunito12w600.white10,
//                             ),
//                           ],
//                         ),
//                       ),
//
//                       Padding(
//                         padding: EdgeInsets.symmetric(vertical: 10.h),
//                         child: Row(
//                           children: [
//                             Text(
//                               AppTexts.duration,
//                               style: AppTextStyles.nunito12w600.white10,
//                             ),
//                             Spacer(),
//                             Text(
//                               "${appointmentDetails.appointmentDetails.bookingDuration} Min",
//                               style: AppTextStyles.nunito12w600.white10,
//                             ),
//                           ],
//                         ),
//                       ),
//
//                       Padding(
//                         padding: EdgeInsets.symmetric(vertical: 10.h),
//                         child: Row(
//                           children: [
//                             Text(
//                               AppTexts.type,
//                               style: AppTextStyles.nunito12w600.white10,
//                             ),
//                             Spacer(),
//                             Text(
//                               appointmentDetails.appointmentDetails.type,
//                               style: AppTextStyles.nunito12w600.white10,
//                             ),
//                           ],
//                         ),
//                       ),
//
//                       Padding(
//                         padding: EdgeInsets.symmetric(vertical: 10.h),
//                         child: Row(
//                           children: [
//                             Text(
//                               AppTexts.appointmentStatus,
//                               style: AppTextStyles.nunito12w600.white10,
//                             ),
//                             Spacer(),
//                             Text(
//                               bookingStatus,
//                               style: AppTextStyles.nunito12w600.white10,
//                             ),
//                           ],
//                         ),
//                       ),
//
//                       Divider(),
//
//                       /// payment info
//                       SizedBox(
//                         height: 10.h,
//                       ),
//
//                       Text(
//                         AppTexts.paymentInfo,
//                         style: AppTextStyles.nunito14w800.black10,
//                       ),
//
//                       SizedBox(
//                         height: 10.h,
//                       ),
//
//                       Padding(
//                         padding: EdgeInsets.symmetric(vertical: 10.h),
//                         child: Row(
//                           children: [
//                             Text(
//                               AppTexts.sessionx1,
//                               style: AppTextStyles.nunito12w600.white10,
//                             ),
//                             Spacer(),
//                             Text(
//                               "\u{20B9} ${appointmentDetails.appointmentDetails.amount}/-",
//                               style: AppTextStyles.nunito12w600.white10,
//                             ),
//                           ],
//                         ),
//                       ),
//
//                       Padding(
//                         padding: EdgeInsets.symmetric(vertical: 10.h),
//                         child: Row(
//                           children: [
//                             Text(
//                               AppTexts.paymentStatus,
//                               style: AppTextStyles.nunito12w600.white10,
//                             ),
//                             Spacer(),
//                             Text(
//                               paymentStatus,
//                               style: AppTextStyles.nunito12w600.white10,
//                             ),
//                           ],
//                         ),
//                       ),
//
//                       Padding(
//                         padding: EdgeInsets.symmetric(vertical: 10.h),
//                         child: Row(
//                           children: [
//                             Text(
//                               AppTexts.invoice,
//                               style: AppTextStyles.nunito12w600.white10,
//                             ),
//                             Spacer(),
//                             SvgPicture.asset(
//                               AppMedia.fileDownloadVector,
//                               height: 20.h,
//                               width: 20.w,
//                             ),
//                           ],
//                         ),
//                       ),
//
//                       Padding(
//                         padding: EdgeInsets.symmetric(vertical: 10.h),
//                         child: Row(
//                           children: [
//                             Text(
//                               AppTexts.viewNote,
//                               style: AppTextStyles.nunito12w600.white10,
//                             ),
//                             Spacer(),
//                             SvgPicture.asset(
//                               AppMedia.icnEye,
//                               height: 20.h,
//                               width: 20.w,
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//
//                   /// Buttons
//
//                   StreamBuilder<DateTime>(
//                       stream: GlobalTimeStream.instance,
//                       initialData: DateTime.now(),
//                       builder: (context, snapshot) {
//                         final now = snapshot.data!;
//                         bool isSameDate = now.year == bookingDate.year &&
//                             now.month == bookingDate.month &&
//                             now.day == bookingDate.day;
//                         bool joinEnabled = isSameDate &&
//                             now.isAfter(enableTime) &&
//                             now.isBefore(endTime);
//
//                         return appointmentDetails
//                                     .appointmentDetails.bookingStatus ==
//                                 1
//                             ? Row(
//                                 children: [
//                                   Expanded(
//                                     child: joinEnabled
//                                         ? ElevatedButton(
//                                             style: ElevatedButton.styleFrom(
//                                               shape: RoundedRectangleBorder(
//                                                 borderRadius:
//                                                     BorderRadius.circular(
//                                                         100.r),
//                                               ),
//                                               backgroundColor:
//                                                   AppColors.primary4Colour,
//                                               padding: EdgeInsets.fromLTRB(
//                                                   8.w, 8.h, 8.w, 8.h),
//                                             ),
//                                             onPressed: () async {
//                                               final meetLink =
//                                                   appointmentDetails
//                                                       .appointmentDetails
//                                                       .meetLink;
//
//                                               // --- START: ROBUST CHECKS ---
//
//                                               // Check 1: Handle if the link from the API is null or an empty string.
//                                               if (meetLink.isEmpty) {
//                                                 ScaffoldMessenger.of(context)
//                                                     .showSnackBar(
//                                                   const SnackBar(
//                                                       content: Text(
//                                                           'Meeting link is not available.')),
//                                                 );
//
//                                                 return; // Stop execution
//                                               }
//
//                                               // Check 2: Safely try to parse the URL. Uri.tryParse returns null if the string is not a valid URL format.
//                                               final Uri? url =
//                                                   Uri.tryParse(meetLink);
//                                               if (url == null) {
//                                                 ScaffoldMessenger.of(context)
//                                                     .showSnackBar(
//                                                   const SnackBar(
//                                                       content: Text(
//                                                           'The meeting link is invalid or malformed.')),
//                                                 );
//
//                                                 return; // Stop execution
//                                               }
//
//                                               // Check 3: If all checks pass, attempt to launch the valid URL.
//                                               if (!await launchUrl(
//                                                 url,
//                                                 mode: LaunchMode
//                                                     .externalApplication,
//                                               )) {
//                                                 // This handles cases where the OS fails to open the link.
//
//                                                 ScaffoldMessenger.of(context)
//                                                     .showSnackBar(
//                                                   const SnackBar(
//                                                       content: Text(
//                                                           'Could not open the meeting link.')),
//                                                 );
//                                               }
//                                               // --- END: ROBUST CHECKS ---
//                                             },
//                                             child: Text(
//                                               maxLines: 1,
//                                               AppTexts.joinNowButtonText,
//                                               style: AppTextStyles
//                                                   .nunito14w800.white1,
//                                             ),
//                                           )
//                                         : CommonOutLineButton(
//                                             buttonText:
//                                                 AppTexts.joinNowButtonText,
//                                             textStyle: AppTextStyles
//                                                 .nunito14w600.white8,
//                                             backgroundColor:
//                                                 AppColors.whiteLightColour,
//                                             borderColor:
//                                                 AppColors.whiteDarkColour,
//                                             ontap: () {
//
//
//                                               ScaffoldMessenger.of(context).showSnackBar(
//                                                   const SnackBar(
//                                                       content: Text(
//                                                           "You can join 15 minutes before the session starts.")));
//
//                                             },
//                                             buttonWidth: 8.w,
//                                           ),
//                                   ),
//                                   SizedBox(width: 16.h),
//                                   Expanded(
//                                       child: ElevatedButton(
//                                     style: ElevatedButton.styleFrom(
//                                       shape: RoundedRectangleBorder(
//                                         borderRadius:
//                                             BorderRadius.circular(100.r),
//                                         side: BorderSide(
//                                           color: AppColors.errorColour,
//                                           // Change this to your desired border color
//                                           width: 1
//                                               .w, // Adjust the width of the border
//                                         ),
//                                       ),
//                                       backgroundColor:
//                                           AppColors.whiteLightColour,
//                                       padding: EdgeInsets.fromLTRB(
//                                           6.w, 15.h, 6.w, 15.h),
//                                     ),
//                                     onPressed: () {},
//                                     child: Text(
//                                       maxLines: 1,
//                                       AppTexts.cancelAppointmentButtonText,
//                                       style: AppTextStyles.nunito14w800.error,
//                                     ),
//                                   )),
//                                 ],
//                               )
//                             : SizedBox(
//                                 width: context.width,
//                                 child: ElevatedButton(
//                                   style: ElevatedButton.styleFrom(
//                                     shape: RoundedRectangleBorder(
//                                       borderRadius:
//                                           BorderRadius.circular(100.r),
//                                     ),
//                                     backgroundColor: AppColors.primary4Colour,
//                                     padding:
//                                         EdgeInsets.fromLTRB(8.w, 8.h, 8.w, 8.h),
//                                   ),
//                                   onPressed: () {},
//                                   child: Text(
//                                     maxLines: 1,
//                                     AppTexts.reBookButtonText,
//                                     style: AppTextStyles.nunito14w800.white1,
//                                   ),
//                                 ),
//                               );
//                       }),
//                 ],
//               ),
//             );
//           } else if (state is AppointmentDetailsError) {
//             return Center(child: Text(AppTexts.noSlotsAvailable));
//           } else {
//             return Container();
//           }
//         },
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:therapist/core/constants/media_constants.dart';
import 'package:therapist/core/extentions/context_extensions.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';
import 'package:therapist/features/auth/domain/entities/therapist_entity.dart';

import '../../../../core/common/app/cache_helper.dart';
import '../../../../core/common/widgets/common_outline_button.dart';
import '../../../../core/common/widgets/shimmer_effect.dart';
import '../../../../core/constants/texts_constants.dart';
import '../../../../core/services/injection/injectiontion_container.dart';
import '../../../../core/styles/app_colors.dart';
import '../../../../core/styles/app_text_styles.dart';
import '../../../../core/utils/global_time_stream.dart';
import '../../../../core/utils/utils.dart';
import '../../../sessions/presentation/manager/appointment_details/appointment_details_bloc.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../sessions/presentation/manager/session_notes/session_notes_bloc.dart';
import '../../../sessions/presentation/manager/session_notes/session_notes_evet.dart';
import '../../../sessions/presentation/manager/session_notes/session_notes_state.dart';
import '../../../sessions/presentation/widgets/session_notes_item.dart';

class AppointmentDetailsScreen extends StatelessWidget {
  const AppointmentDetailsScreen({super.key, required this.appointmentId});

  static const path = '/appointmentDetails';
  final String appointmentId;

  @override
  Widget build(BuildContext context) {
    // Scoping the SessionNotesBloc to this screen
    return BlocProvider(
      create: (context) => sl<SessionNotesBloc>(),
      child: AppointmentDetailsView(appointmentId: appointmentId),
    );
  }
}

class AppointmentDetailsView extends StatefulWidget {
  const AppointmentDetailsView({super.key, required this.appointmentId});
  final String appointmentId;

  @override
  State<AppointmentDetailsView> createState() => _AppointmentDetailsViewState();
}

class _AppointmentDetailsViewState extends State<AppointmentDetailsView> {
  final cacheHelper = sl<CacheHelper>();
  late final String? userId;
  late final String? token;
  late final TherapistEntity? user;

  bool viewSessionNotes = true;

  @override
  void initState() {
    super.initState();
    token = cacheHelper.getAccessToken();
    userId = cacheHelper.getTherapistId();
    user = cacheHelper.getTherapist();

    context.read<AppointmentDetailsBloc>().add(GetAppointmentDetailsEvent(
        token: token!, appointmentId: widget.appointmentId));

    // Dispatch the event to fetch session notes for this specific appointment
    context.read<SessionNotesBloc>().add(GetSessionNotesAppointmentEvent(
        token: token!, appointmentId: widget.appointmentId));
  }

  // Reusable widget for empty/error states
  Widget _buildEmptyState(String message) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 20.h),
      child: Center(
        child: Column(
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

  // Shimmer loading widget for the session notes list
  Widget _buildShimmerList() {
    return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 2,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 4.h),
            child: Container(
              decoration: BoxDecoration(
                  color: AppColors.whiteLightColour,
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(color: AppColors.primary2Colour)),
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 18.h, horizontal: 8.w),
                child: Row(
                  children: [
                    Container(
                      width: 40.w,
                      height: 40.h,
                      decoration: BoxDecoration(
                          color: AppColors.whiteNormalColour,
                          borderRadius: BorderRadius.circular(100.r)),
                      child: Center(
                          child: SvgPicture.asset(AppMedia.icnCalendar1,
                              height: 20.h, width: 20.w)),
                    ),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ShimmerEffect(
                                width: 120.w,
                                height: 20.h,
                                color: AppColors.whiteDarkActiveColour,
                                radius: 10.r),
                            SizedBox(height: 5.h),
                            ShimmerEffect(
                                width: 150.w,
                                height: 10.h,
                                color: AppColors.whiteDarkActiveColour,
                                radius: 10.r),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          );
        });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.whiteLightColour,
        title: Text(
          AppTexts.appointmentDetailPageTitle,
          style: AppTextStyles.nunito16w800.black10,
        ),
      ),
      body: BlocBuilder<AppointmentDetailsBloc, AppointmentDetailsState>(
        builder: (context, state) {
          if (state is AppointmentDetailsLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is AppointmentDetailsSuccess) {
            final appointmentDetails = state.appointmentDetails;
            final bookingDate = appointmentDetails.appointmentDetails.bookingDate;
            final startTime = parseTime(appointmentDetails.appointmentDetails.bookingSlots.first.scheduleFrom, bookingDate);
            final endTime = parseTime(appointmentDetails.appointmentDetails.bookingSlots.last.scheduleTo, bookingDate);
            final enableTime = startTime.subtract(const Duration(minutes: 15));
            String appointmentDateStr = DateFormat('MMMM d, yyyy').format(appointmentDetails.appointmentDetails.bookingDate);
            String startTimeStr = convert12Hour(appointmentDetails.appointmentDetails.bookingSlots.first.scheduleFrom);
            String endTimeStr = convert12Hour(appointmentDetails.appointmentDetails.bookingSlots.last.scheduleTo);
            String paymentStatus = appointmentDetails.appointmentDetails.paymentStatus == 1 ? "Paid" : "Un-Paid";
            String bookingStatus = "";
            if (appointmentDetails.appointmentDetails.bookingStatus == 1) {
              bookingStatus = "Upcoming";
            } else if (appointmentDetails.appointmentDetails.bookingStatus == 2) {
              bookingStatus = "Completed";
            } else {
              bookingStatus = "Cancelled";
            }

            return SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Appointment id
                    Row(
                      children: [
                        Text(
                          AppTexts.appointmentId,
                          style: AppTextStyles.nunito14w800.black10,
                        ),
                        Text(
                          appointmentDetails.appointmentDetails.appointmentNo,
                          style: AppTextStyles.nunito14w800.black10,
                        ),
                      ],
                    ),
                    SizedBox(height: 20.h),

                    /// client id card
                    Card(
                      color: AppColors.whiteLightColour,
                      elevation: 5,
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 16.w, vertical: 10.h),
                        child: Row(
                          children: [
                            Container(
                                height: 60.h,
                                width: 60.w,
                                decoration: BoxDecoration(
                                  color: AppColors.primary3Colour,
                                  borderRadius: BorderRadius.circular(500.r),
                                ),
                                child: Center(
                                  child: Text(
                                    appointmentDetails.userDetails.name
                                        .substring(0, 1),
                                    style: AppTextStyles.nunito36w600.white10,
                                  ),
                                )),
                            SizedBox(width: 15.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    appointmentDetails.userDetails.name,
                                    style: AppTextStyles.nunito16w800.black10,
                                  ),
                                  SizedBox(height: 5.h),
                                  Text(
                                    "${AppTexts.clientId} ${appointmentDetails.userDetails.id}",
                                    style: AppTextStyles.nunito12w400.white10,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h),

                    /// Scheduled Appointment
                    Text(
                      AppTexts.scheduledAppointment,
                      style: AppTextStyles.nunito14w800.black10,
                    ),
                    SizedBox(height: 20.h),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 10.h),
                      child: Row(
                        children: [
                          Text(AppTexts.date, style: AppTextStyles.nunito12w600.white10),
                          const Spacer(),
                          Text(appointmentDateStr, style: AppTextStyles.nunito12w600.white10),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 10.h),
                      child: Row(
                        children: [
                          Text(AppTexts.time, style: AppTextStyles.nunito12w600.white10),
                          const Spacer(),
                          Text("$startTimeStr - $endTimeStr", style: AppTextStyles.nunito12w600.white10),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 10.h),
                      child: Row(
                        children: [
                          Text(AppTexts.duration, style: AppTextStyles.nunito12w600.white10),
                          const Spacer(),
                          Text("${appointmentDetails.appointmentDetails.bookingDuration} Min", style: AppTextStyles.nunito12w600.white10),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 10.h),
                      child: Row(
                        children: [
                          Text(AppTexts.type, style: AppTextStyles.nunito12w600.white10),
                          const Spacer(),
                          Text(appointmentDetails.appointmentDetails.type, style: AppTextStyles.nunito12w600.white10),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 10.h),
                      child: Row(
                        children: [
                          Text(AppTexts.appointmentStatus, style: AppTextStyles.nunito12w600.white10),
                          const Spacer(),
                          Text(bookingStatus, style: AppTextStyles.nunito12w600.white10),
                        ],
                      ),
                    ),
                    Divider(),
                    SizedBox(height: 10.h),

                    /// payment info
                    Text(AppTexts.paymentInfo, style: AppTextStyles.nunito14w800.black10),
                    SizedBox(height: 10.h),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 10.h),
                      child: Row(
                        children: [
                          Text(AppTexts.sessionx1, style: AppTextStyles.nunito12w600.white10),
                          const Spacer(),
                          Text("\u20B9 ${appointmentDetails.appointmentDetails.amount}/-", style: AppTextStyles.nunito12w600.white10),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 10.h),
                      child: Row(
                        children: [
                          Text(AppTexts.paymentStatus, style: AppTextStyles.nunito12w600.white10),
                          const Spacer(),
                          Text(paymentStatus, style: AppTextStyles.nunito12w600.white10),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 10.h),
                      child: Row(
                        children: [
                          Text(AppTexts.invoice, style: AppTextStyles.nunito12w600.white10),
                          const Spacer(),
                          SvgPicture.asset(AppMedia.fileDownloadVector, height: 20.h, width: 20.w),
                        ],
                      ),
                    ),
                    Divider(),

                    // --- NEW SESSION NOTES SECTION ---
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 20.h),
                      child: Row(
                        children: [
                          Text(
                            AppTexts.sessionNotes,
                            style: AppTextStyles.nunito16w800.primary8,
                          ),
                          const Spacer(),
                          InkWell(
                            onTap: () {
                              setState(() {
                                viewSessionNotes = !viewSessionNotes;
                              });
                            },
                            child: SvgPicture.asset(
                              viewSessionNotes
                                  ? AppMedia.upArrowVector
                                  : AppMedia.downArrowVector,
                              height: 15.h,
                              width: 15.w,
                            ),
                          )
                        ],
                      ),
                    ),

                    if (viewSessionNotes)
                      BlocBuilder<SessionNotesBloc, SessionNotesState>(
                        builder: (context, sessionState) {
                          if (sessionState is SessionNotesLoading) {
                            return _buildShimmerList();
                          } else if (sessionState is SessionNotesSuccess) {
                            final sessionNotes = sessionState.sessionNotes;
                            if (sessionNotes.isEmpty) {
                              return _buildEmptyState("No Session Notes Found for this Appointment");
                            }
                            return ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: sessionNotes.length,
                                itemBuilder: (context, index) {
                                  return SessionNotesItem(
                                      sessionNotesEntity: sessionNotes[index]);
                                });
                          } else if (sessionState is SessionNotesError) {
                            return _buildEmptyState("No Session Notes Found for this Appointment");
                          } else {
                            return Container();
                          }
                        },
                      ),

                    SizedBox(height: 20.h),

                    /// Buttons
                    StreamBuilder<DateTime>(
                        stream: GlobalTimeStream.instance,
                        initialData: DateTime.now(),
                        builder: (context, snapshot) {
                          final now = snapshot.data!;
                          bool isSameDate = now.year == bookingDate.year &&
                              now.month == bookingDate.month &&
                              now.day == bookingDate.day;
                          bool joinEnabled = isSameDate &&
                              now.isAfter(enableTime) &&
                              now.isBefore(endTime);

                          return appointmentDetails
                              .appointmentDetails.bookingStatus == 1
                              ? Row(
                            children: [
                              Expanded(
                                child: joinEnabled
                                    ? ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100.r)),
                                    backgroundColor: AppColors.primary4Colour,
                                    padding: EdgeInsets.fromLTRB(8.w, 8.h, 8.w, 8.h),
                                  ),
                                  onPressed: () async {
                                    final meetLink = appointmentDetails.appointmentDetails.meetLink;
                                    if (meetLink.isEmpty) {
                                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Meeting link is not available.')));
                                      return;
                                    }
                                    final Uri? url = Uri.tryParse(meetLink);
                                    if (url == null) {
                                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('The meeting link is invalid or malformed.')));
                                      return;
                                    }
                                    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
                                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Could not open the meeting link.')));
                                    }
                                  },
                                  child: Text(
                                    maxLines: 1,
                                    AppTexts.joinNowButtonText,
                                    style: AppTextStyles.nunito14w800.white1,
                                  ),
                                )
                                    : CommonOutLineButton(
                                  buttonText: AppTexts.joinNowButtonText,
                                  textStyle: AppTextStyles.nunito14w600.white8,
                                  backgroundColor: AppColors.whiteLightColour,
                                  borderColor: AppColors.whiteDarkColour,
                                  ontap: () {
                                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("You can join 15 minutes before the session starts.")));
                                  },
                                  buttonWidth: 8.w,
                                ),
                              ),
                              SizedBox(width: 16.h),
                              Expanded(
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(100.r),
                                        side: BorderSide(color: AppColors.errorColour, width: 1.w),
                                      ),
                                      backgroundColor: AppColors.whiteLightColour,
                                      padding: EdgeInsets.fromLTRB(6.w, 15.h, 6.w, 15.h),
                                    ),
                                    onPressed: () {},
                                    child: Text(
                                      maxLines: 1,
                                      AppTexts.cancelAppointmentButtonText,
                                      style: AppTextStyles.nunito14w800.error,
                                    ),
                                  )),
                            ],
                          )
                              : SizedBox(
                            width: context.width,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100.r)),
                                backgroundColor: AppColors.primary4Colour,
                                padding: EdgeInsets.fromLTRB(8.w, 8.h, 8.w, 8.h),
                              ),
                              onPressed: () {},
                              child: Text(
                                maxLines: 1,
                                AppTexts.reBookButtonText,
                                style: AppTextStyles.nunito14w800.white1,
                              ),
                            ),
                          );
                        }),
                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            );
          } else if (state is AppointmentDetailsError) {
            return Center(child: Text(AppTexts.noSlotsAvailable));
          } else {
            return Container();
          }
        },
      ),
    );
  }
}