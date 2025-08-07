// import 'package:dotted_border/dotted_border.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:go_router/go_router.dart';
// import 'package:intl/intl.dart';
// import 'package:therapist/core/constants/media_constants.dart';
// import 'package:therapist/core/extentions/context_extensions.dart';
// import 'package:therapist/core/extentions/text_style_extentions.dart';
// import 'package:therapist/core/styles/app_colors.dart';
// import 'package:therapist/core/styles/app_text_styles.dart';
// import 'package:therapist/features/home/presentation/pages/book_appointment.dart';
// import 'package:therapist/features/sessions/presentation/manager/appointment_history/appointment_history_bloc.dart';
// import 'package:therapist/features/sessions/presentation/manager/appointment_history/appointment_history_event.dart';
// import 'package:therapist/features/sessions/presentation/manager/appointment_history/appointment_history_state.dart';
// import 'package:therapist/features/sessions/presentation/manager/client_history/client_history_bloc.dart';
// import 'package:therapist/features/sessions/presentation/manager/session_notes/session_notes_bloc.dart';
// import 'package:therapist/features/sessions/presentation/manager/session_notes/session_notes_evet.dart';
// import 'package:therapist/features/sessions/presentation/manager/session_notes/session_notes_state.dart';
//
// import '../../../../core/common/app/cache_helper.dart';
// import '../../../../core/common/widgets/shimmer_effect.dart';
// import '../../../../core/constants/texts_constants.dart';
// import '../../../../core/services/injection/injectiontion_container.dart';
// import '../../domain/entities/client_history_entity.dart';
// import '../manager/get_client_details/profile_bloc.dart';
// import '../widgets/appointment_time_line_item.dart';
// import '../widgets/session_notes_item.dart';
//
// class SessionClientDetail extends StatefulWidget {
//   const SessionClientDetail({super.key, required this.clientId});
//
//   static const path = '/session_client_detail';
//
//   final String clientId;
//
//   @override
//   State<SessionClientDetail> createState() => _SessionClientDetailState();
// }
//
// class _SessionClientDetailState extends State<SessionClientDetail> {
//   final cacheHelper = sl<CacheHelper>();
//   late final String? therapistId;
//   late final String? token;
//
//   @override
//   void initState() {
//     token = cacheHelper.getAccessToken();
//     therapistId = cacheHelper.getTherapistId();
//
//     context
//         .read<ProfileBloc>()
//         .add(GetUserEvent(token: token!, userId: widget.clientId));
//
//     context.read<ClientHistoryBloc>().add(GetClientHistoryEvent(
//           token: token!,
//           clientId: widget.clientId,
//         ));
//
//     context.read<AppointmentHistoryBloc>().add(
//         GetAppointmentHistoryEvent(token: token!, clientId: widget.clientId));
//
//     context.read<SessionNotesBloc>().add(GetSessionNotesEvent(
//         token: token!, clientId: widget.clientId, therapistId: therapistId!));
//
//     super.initState();
//   }
//
//   bool viewAppointTimeLine = true;
//   bool viewSessionNotes = true;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.whiteLightColour,
//       appBar: AppBar(
//         backgroundColor: AppColors.whiteLightColour,
//         title: Text(
//           AppTexts.clientProfile,
//           style: AppTextStyles.nunito16w800.black10,
//         ),
//       ),
//       body: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 16.w),
//         child: Column(
//           children: [
//             Expanded(
//               child: SingleChildScrollView(
//                 child: Column(
//                   children: [
//                     /// user Data
//
//                     BlocBuilder<ProfileBloc, ProfileState>(
//                       builder: (context, state) {
//                         if (state is ProfileLoading) {
//                           return Column(
//                             children: [
//                               /// Client Name & Id.
//                               Row(
//                                 children: [
//                                   Expanded(
//                                     flex: 0,
//                                     child: Container(
//                                       width: 69.w,
//                                       height: 69.h,
//                                       decoration: BoxDecoration(
//                                           color:
//                                               AppColors.whiteNormalHoverColour,
//                                           borderRadius:
//                                               BorderRadius.circular(50.r)),
//                                       child: Center(
//                                           child: ShimmerEffect(
//                                         width: 20.w,
//                                         height: 20.h,
//                                         color: AppColors.whiteDarkActiveColour,
//                                         radius: 20.r,
//                                       )),
//                                     ),
//                                   ),
//                                   SizedBox(
//                                     width: 20.w,
//                                   ),
//                                   Expanded(
//                                     child: Column(
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       children: [
//                                         ShimmerEffect(
//                                           width: 120.w,
//                                           height: 20.h,
//                                           color:
//                                               AppColors.whiteDarkActiveColour,
//                                           radius: 10.r,
//                                         ),
//                                         SizedBox(
//                                           height: 5.h,
//                                         ),
//
//                                         ShimmerEffect(
//                                           width: 120.w,
//                                           height: 10.h,
//                                           color:
//                                               AppColors.whiteDarkActiveColour,
//                                           radius: 10.r,
//                                         ),
//                                       ],
//                                     ),
//                                   )
//                                 ],
//                               ),
//
//                               Padding(
//                                 padding: EdgeInsets.symmetric(vertical: 10.h),
//                                 child: Divider(),
//                               ),
//
//                               /// Joined, Number, Age
//                               Row(
//                                 children: [
//                                   ///Joined On
//                                   Expanded(
//                                     child: Column(
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       children: [
//                                         ShimmerEffect(
//                                           width: 90.w,
//                                           height: 15.h,
//                                           color:
//                                               AppColors.whiteDarkActiveColour,
//                                           radius: 10.r,
//                                         ),
//                                         SizedBox(height: 4.h,),
//                                         ShimmerEffect(
//                                           width: 80.w,
//                                           height: 10.h,
//                                           color:
//                                               AppColors.whiteDarkActiveColour,
//                                           radius: 10.r,
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//
//                                   /// Number
//                                   Expanded(
//                                     child: Column(
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       children: [
//                                         ShimmerEffect(
//                                           width: 80.w,
//                                           height: 15.h,
//                                           color:
//                                               AppColors.whiteDarkActiveColour,
//                                           radius: 10.r,
//                                         ),
//                                         SizedBox(height: 4.h,),
//                                         ShimmerEffect(
//                                           width: 80.w,
//                                           height: 10.h,
//                                           color:
//                                               AppColors.whiteDarkActiveColour,
//                                           radius: 10.r,
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//
//                                   ///Age
//                                   Expanded(
//                                     child: Column(
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       children: [
//                                         ShimmerEffect(
//                                           width: 40.w,
//                                           height: 15.h,
//                                           color:
//                                               AppColors.whiteDarkActiveColour,
//                                           radius: 10.r,
//                                         ),
//                                         SizedBox(height: 4.h,),
//                                         ShimmerEffect(
//                                           width: 40.w,
//                                           height: 10.h,
//                                           color:
//                                               AppColors.whiteDarkActiveColour,
//                                           radius: 10.r,
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ],
//                               ),
//
//                               /// Gender, Email
//                               Padding(
//                                 padding: EdgeInsets.symmetric(vertical: 16.h),
//                                 child: Row(
//                                   children: [
//                                     /// Gender
//                                     Expanded(
//                                       flex: 1,
//                                       child: Column(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         children: [
//                                           ShimmerEffect(
//                                             width: 40.w,
//                                             height: 15.h,
//                                             color:
//                                                 AppColors.whiteDarkActiveColour,
//                                             radius: 10.r,
//                                           ),
//                                           SizedBox(height: 4.h,),
//                                           ShimmerEffect(
//                                             width: 30.w,
//                                             height: 10.h,
//                                             color:
//                                                 AppColors.whiteDarkActiveColour,
//                                             radius: 10.r,
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//
//                                     /// Email
//                                     Expanded(
//                                       flex: 2,
//                                       child: Column(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         children: [
//                                           ShimmerEffect(
//                                             width: 40.w,
//                                             height: 15.h,
//                                             color:
//                                                 AppColors.whiteDarkActiveColour,
//                                             radius: 10.r,
//                                           ),
//                                           SizedBox(height: 4.h,),
//                                           ShimmerEffect(
//                                             width: 100.w,
//                                             height: 10.h,
//                                             color:
//                                                 AppColors.whiteDarkActiveColour,
//                                             radius: 10.r,
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//
//                               /// Address , DOB.
//                               Row(
//                                 children: [
//                                   /// Address
//                                   Expanded(
//                                     flex: 2,
//                                     child: Column(
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       children: [
//                                         ShimmerEffect(
//                                           width: 70.w,
//                                           height: 15.h,
//                                           color:
//                                               AppColors.whiteDarkActiveColour,
//                                           radius: 10.r,
//                                         ),
//                                         SizedBox(height: 4.h,),
//                                         ShimmerEffect(
//                                           width: 90.w,
//                                           height: 10.h,
//                                           color:
//                                               AppColors.whiteDarkActiveColour,
//                                           radius: 10.r,
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//
//                                   /// DOB
//                                   Expanded(
//                                     flex: 1,
//                                     child: Column(
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       children: [
//                                         ShimmerEffect(
//                                           width: 40.w,
//                                           height: 15.h,
//                                           color:
//                                               AppColors.whiteDarkActiveColour,
//                                           radius: 10.r,
//                                         ),
//                                         SizedBox(height: 4.h,),
//                                         ShimmerEffect(
//                                           width: 50.w,
//                                           height: 10.h,
//                                           color:
//                                               AppColors.whiteDarkActiveColour,
//                                           radius: 10.r,
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           );
//                         } else if (state is ProfileSuccess) {
//                           final clientDetails = state.user;
//
//                           String joinAt = DateFormat('d-MM-yyyy')
//                               .format(clientDetails.createdAt);
//                           String dob = DateFormat('d-MM-yyyy')
//                               .format(clientDetails.profileDetails!.dob);
//
//                           return Column(
//                             children: [
//                               /// Client Name & Id.
//                               Row(
//                                 children: [
//                                   Expanded(
//                                     flex: 0,
//                                     child: Container(
//                                       width: 69.w,
//                                       height: 69.h,
//                                       decoration: BoxDecoration(
//                                           color: AppColors.primary2Colour,
//                                           borderRadius:
//                                               BorderRadius.circular(50.r)),
//                                       child: Center(
//                                           child: Text(
//                                         clientDetails.name.substring(0, 1),
//                                         style:
//                                             AppTextStyles.nunito36w600.white10,
//                                       )),
//                                     ),
//                                   ),
//                                   SizedBox(
//                                     width: 20.w,
//                                   ),
//                                   Expanded(
//                                     child: Column(
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       children: [
//                                         Text(
//                                           clientDetails.name,
//                                           style: AppTextStyles
//                                               .nunito16w800.primary9,
//                                         ),
//                                         SizedBox(
//                                           height: 5.h,
//                                         ),
//                                         Text(
//                                           "${AppTexts.clientId} ${clientDetails.id}",
//                                           style: AppTextStyles
//                                               .nunito12w600.white10,
//                                         ),
//                                       ],
//                                     ),
//                                   )
//                                 ],
//                               ),
//
//                               Padding(
//                                 padding: EdgeInsets.symmetric(vertical: 10.h),
//                                 child: Divider(),
//                               ),
//
//                               /// Joined, Number, Age
//                               Row(
//                                 children: [
//                                   ///Joined On
//                                   Expanded(
//                                     child: Column(
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       children: [
//                                         Text(
//                                           AppTexts.joinedOn,
//                                           style: AppTextStyles
//                                               .nunito14w800.primary9,
//                                         ),
//                                         Text(
//                                           joinAt,
//                                           style: AppTextStyles
//                                               .nunito12w400.white10,
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//
//                                   /// Number
//                                   Expanded(
//                                     child: Column(
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       children: [
//                                         Text(
//                                           AppTexts.number,
//                                           style: AppTextStyles
//                                               .nunito14w800.primary9,
//                                         ),
//                                         Text(
//                                           clientDetails.phone,
//                                           style: AppTextStyles
//                                               .nunito12w400.white10,
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//
//                                   ///Age
//                                   Expanded(
//                                     child: Column(
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       children: [
//                                         Text(
//                                           AppTexts.age,
//                                           style: AppTextStyles
//                                               .nunito14w800.primary9,
//                                         ),
//                                         Text(
//                                           (clientDetails.profileDetails?.age ??
//                                                   "")
//                                               .toString(),
//                                           style: AppTextStyles
//                                               .nunito12w400.white10,
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ],
//                               ),
//
//                               /// Gender, Email
//                               Padding(
//                                 padding: EdgeInsets.symmetric(vertical: 16.h),
//                                 child: Row(
//                                   children: [
//                                     /// Gender
//                                     Expanded(
//                                       flex: 1,
//                                       child: Column(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         children: [
//                                           Text(
//                                             AppTexts.gender,
//                                             style: AppTextStyles
//                                                 .nunito14w800.primary9,
//                                           ),
//                                           Text(
//                                             clientDetails
//                                                 .profileDetails!.gender,
//                                             style: AppTextStyles
//                                                 .nunito12w400.white10,
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//
//                                     /// Email
//                                     Expanded(
//                                       flex: 2,
//                                       child: Column(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         children: [
//                                           Text(
//                                             AppTexts.profileEditEmail,
//                                             style: AppTextStyles
//                                                 .nunito14w800.primary9,
//                                           ),
//                                           Text(
//                                             clientDetails.email,
//                                             style: AppTextStyles
//                                                 .nunito12w400.white10,
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//
//                               /// Address , DOB.
//                               Row(
//                                 children: [
//                                   /// Address
//                                   Expanded(
//                                     flex: 2,
//                                     child: Column(
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       children: [
//                                         Text(
//                                           AppTexts.profileEditAddress,
//                                           style: AppTextStyles
//                                               .nunito14w800.primary9,
//                                         ),
//                                         Text(
//                                           clientDetails.profileDetails!.address,
//                                           style: AppTextStyles
//                                               .nunito12w400.white10,
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//
//                                   /// DOB
//                                   Expanded(
//                                     flex: 1,
//                                     child: Column(
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       children: [
//                                         Text(
//                                           AppTexts.dOB,
//                                           style: AppTextStyles
//                                               .nunito14w800.primary9,
//                                         ),
//                                         Text(
//                                           dob,
//                                           style: AppTextStyles
//                                               .nunito12w400.white10,
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           );
//                         } else if (state is ProfileError) {
//                           return Center(child: Text(state.message));
//                         } else {
//                           return Container();
//                         }
//                       },
//                     ),
//
//                     /// View Client Button
//
//                     BlocBuilder<ClientHistoryBloc, ClientHistoryState>(
//                       builder: (context, state) {
//                         if (state is ClientHistoryLoading) {
//                           return Padding(
//                             padding: EdgeInsets.symmetric(vertical: 16.h),
//                             child: Container(
//                               width: context.width,
//                               height: 50.h,
//                               decoration: BoxDecoration(
//                                 color: AppColors.whiteNormalColour,
//                                 borderRadius: BorderRadius.circular(100.r),
//                                 border: Border.all(
//                                   color: AppColors.whiteNormalActiveColour,
//                                   width: 1.w,
//                                 ),
//
//                               ),
//                               child: Center(child: ShimmerEffect(width: 150.w,height: 15.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,)),
//                             ),
//                           );
//                         } else if (state is ClientHistorySuccess) {
//                           final clientHistory = state.clientHistory;
//                           return Padding(
//                             padding: EdgeInsets.symmetric(vertical: 16.h),
//                             child: SizedBox(
//                               width: context.width,
//                               child: ElevatedButton(
//                                 style: ElevatedButton.styleFrom(
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(100.r),
//                                     side: BorderSide(
//                                       color: AppColors.primary4Colour,
//                                       // Change this to your desired border color
//                                       width:
//                                           1.w, // Adjust the width of the border
//                                     ),
//                                   ),
//                                   backgroundColor: AppColors.whiteLightColour,
//                                   padding: EdgeInsets.fromLTRB(
//                                       15.w, 15.5.h, 15.w, 15.5.h),
//                                 ),
//                                 onPressed: () {
//                                   clientHistoryBottomSheet(
//                                       context, clientHistory);
//                                 },
//                                 child: Row(
//                                   mainAxisAlignment: MainAxisAlignment.center,
//                                   children: [
//                                     SvgPicture.asset(
//                                       AppMedia.icnEye,
//                                       height: 20.h,
//                                       width: 20.w,
//                                       colorFilter: ColorFilter.mode(
//                                           AppColors.primary4Colour,
//                                           BlendMode.srcIn),
//                                     ),
//                                     SizedBox(
//                                       width: 4.w,
//                                     ),
//                                     Text(
//                                       AppTexts.viewClientHistory,
//                                       style:
//                                           AppTextStyles.nunito14w800.primary4,
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           );
//                         } else if (state is ClientHistoryError) {
//                           return Center(child: Text(state.message));
//                         } else {
//                           return Container();
//                         }
//                       },
//                     ),
//
//                     Divider(),
//
//                     SizedBox(
//                       height: 25.h,
//                     ),
//
//                     /// Appointment TimeLine.
//                     Row(
//                       children: [
//                         Text(
//                           AppTexts.appointmentTimeline,
//                           style: AppTextStyles.nunito16w800.primary8,
//                         ),
//                         Spacer(),
//                         InkWell(
//                           onTap: () {
//                             setState(() {
//                               viewAppointTimeLine = !viewAppointTimeLine;
//                             });
//                           },
//                           child: SvgPicture.asset(
//                             !viewAppointTimeLine
//                                 ? AppMedia.downArrowVector
//                                 : AppMedia.upArrowVector,
//                             height: 15.h,
//                             width: 15.w,
//                           ),
//                         )
//                       ],
//                     ),
//
//                     SizedBox(
//                       height: 23.h,
//                     ),
//
//                     /// Appointment TimeLine List.
//
//                     if (viewAppointTimeLine)
//                       BlocBuilder<AppointmentHistoryBloc,
//                           AppointmentHistoryState>(
//                         builder: (context, state) {
//                           if (state is AppointmentHistoryLoading) {
//                             return ListView.builder(
//                                 shrinkWrap: true,
//                                 physics: const NeverScrollableScrollPhysics(),
//                                 scrollDirection: Axis.vertical,
//                                 itemCount: 3,
//                                 itemBuilder: (context, index) {
//                                   return Padding(
//                                     padding:  EdgeInsets.symmetric(vertical: 4.h),
//                                     child: Container(
//                                       decoration: BoxDecoration(color: AppColors.whiteLightColour,
//
//                                           borderRadius: BorderRadius.circular(10.r),
//                                           border: Border.all(
//                                             color: AppColors.primary2Colour,
//                                           )
//
//                                       ),
//                                       child: Padding(
//                                         padding:  EdgeInsets.symmetric(vertical: 18.h,horizontal: 8),
//                                         child: Row(
//                                           children: [
//                                             Expanded(
//                                               flex: 0,
//                                               child: Container(
//                                                 width: 40.w,
//                                                 height: 40.h,
//                                                 decoration: BoxDecoration(
//                                                     color: AppColors.whiteNormalColour,
//                                                     borderRadius: BorderRadius.circular(100.r)),
//                                                 child: Center(
//                                                     child: SvgPicture.asset(AppMedia.icnCalendar1,
//                                                         height: 20.h, width: 20.w)),
//                                               ),
//                                             ),
//
//
//                                             Expanded(
//                                               child: Padding(
//                                                 padding:  EdgeInsets.symmetric(horizontal: 16.h),
//                                                 child: Column(
//                                                   crossAxisAlignment:  CrossAxisAlignment.start,
//                                                   children: [
//                                                     ShimmerEffect(width: 120.w,height: 20.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                                     SizedBox(height: 5.h,),
//                                                     ShimmerEffect(width: 120.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//
//
//                                                     SizedBox(height: 5.h,),
//
//                                                     Row(
//                                                       children: [
//                                                         Expanded(
//                                                           child:  ShimmerEffect(width: 50.w,height: 8.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//
//                                                         ),
//                                                         Expanded(
//                                                           child: ShimmerEffect(width: 50.w,height: 8.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   ],
//                                                 ),
//                                               ),
//                                             )
//                                           ],
//                                         ),
//                                       ),
//                                     ),
//                                   );
//                                 });
//                           } else if (state is AppointmentHistorySuccess) {
//                             final appointmentHistory = state.appointmentHistory;
//                             return ListView.builder(
//                                 shrinkWrap: true,
//                                 physics: const NeverScrollableScrollPhysics(),
//                                 scrollDirection: Axis.vertical,
//                                 itemCount: appointmentHistory.length,
//                                 itemBuilder: (context, index) {
//                                   return AppointmentTimeLineItem(
//                                     appointment: appointmentHistory[index],
//                                   );
//                                 });
//                           } else if (state is AppointmentHistoryError) {
//                             return Center(child: Text(state.message));
//                           } else {
//                             return Container();
//                           }
//                         },
//                       ),
//
//                     /// Session Notes
//
//                     Padding(
//                       padding: EdgeInsets.symmetric(vertical: 20.h),
//                       child: Row(
//                         children: [
//                           Text(
//                             AppTexts.sessionNotes,
//                             style: AppTextStyles.nunito16w800.primary8,
//                           ),
//                           Spacer(),
//                           InkWell(
//                             onTap: () {
//                               setState(() {
//                                 viewSessionNotes = !viewSessionNotes;
//                               });
//                             },
//                             child: SvgPicture.asset(
//                               !viewSessionNotes
//                                   ? AppMedia.downArrowVector
//                                   : AppMedia.upArrowVector,
//                               height: 15.h,
//                               width: 15.w,
//                             ),
//                           )
//                         ],
//                       ),
//                     ),
//
//                     /// Session Notes List.
//
//                     if (viewSessionNotes)
//                       BlocBuilder<SessionNotesBloc, SessionNotesState>(
//                         builder: (context, state) {
//                           if (state is SessionNotesLoading) {
//                             return ListView.builder(
//                                 shrinkWrap: true,
//                                 physics: const NeverScrollableScrollPhysics(),
//                                 scrollDirection: Axis.vertical,
//                                 itemCount: 3,
//                                 itemBuilder: (context, index) {
//                                   return Padding(
//                                     padding:  EdgeInsets.symmetric(vertical: 4.h),
//                                     child: Container(
//                                       decoration: BoxDecoration(color: AppColors.whiteLightColour,
//
//                                           borderRadius: BorderRadius.circular(10.r),
//                                           border: Border.all(
//                                             color: AppColors.primary2Colour,
//                                           )
//
//                                       ),
//                                       child: Padding(
//                                         padding:  EdgeInsets.symmetric(vertical: 18.h,horizontal: 8),
//                                         child: Row(
//                                           children: [
//                                             Expanded(
//                                               flex: 0,
//                                               child: Container(
//                                                 width: 40.w,
//                                                 height: 40.h,
//                                                 decoration: BoxDecoration(
//                                                     color: AppColors.whiteNormalColour,
//                                                     borderRadius: BorderRadius.circular(100.r)),
//                                                 child: Center(
//                                                     child: SvgPicture.asset(AppMedia.icnCalendar1,
//                                                         height: 20.h, width: 20.w)),
//                                               ),
//                                             ),
//
//
//                                             Expanded(
//                                               child: Padding(
//                                                 padding:  EdgeInsets.symmetric(horizontal: 16.h),
//                                                 child: Column(
//                                                   crossAxisAlignment:  CrossAxisAlignment.start,
//                                                   children: [
//                                                     ShimmerEffect(width: 120.w,height: 20.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                                     SizedBox(height: 5.h,),
//                                                     ShimmerEffect(width: 120.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//
//
//                                                     SizedBox(height: 5.h,),
//
//                                                     Row(
//                                                       children: [
//                                                         Expanded(
//                                                           child:  ShimmerEffect(width: 50.w,height: 8.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//
//                                                         ),
//                                                         Expanded(
//                                                           child: ShimmerEffect(width: 50.w,height: 8.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   ],
//                                                 ),
//                                               ),
//                                             )
//                                           ],
//                                         ),
//                                       ),
//                                     ),
//                                   );
//                                 });
//                           } else if (state is SessionNotesSuccess) {
//                             final sessionNotes = state.sessionNotes;
//                             return ListView.builder(
//                                 shrinkWrap: true,
//                                 physics: const NeverScrollableScrollPhysics(),
//                                 scrollDirection: Axis.vertical,
//                                 itemCount: sessionNotes.length,
//                                 itemBuilder: (context, index) {
//                                   return SessionNotesItem(
//                                       sessionNotesEntity: sessionNotes[index]);
//                                 });
//                           } else if (state is SessionNotesError) {
//                             return Center(child: Text(state.message));
//                           } else {
//                             return Container();
//                           }
//                         },
//                       ),
//                   ],
//                 ),
//               ),
//             ),
//             Row(
//               children: [
//                 Expanded(
//                   child: Padding(
//                     padding: EdgeInsets.symmetric(vertical: 16.h),
//                     child: SizedBox(
//                       width: context.width,
//                       child: ElevatedButton(
//                         style: ElevatedButton.styleFrom(
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(100.r),
//                             side: BorderSide(
//                               color: AppColors.primary4Colour,
//                               // Change this to your desired border color
//                               width: 1.w, // Adjust the width of the border
//                             ),
//                           ),
//                           backgroundColor: AppColors.whiteLightColour,
//                           padding:
//                               EdgeInsets.fromLTRB(1.w, 11.5.h, 1.w, 11.5.h),
//                         ),
//                         onPressed: () {
//                           /// Alert Dialog
//                           addNotesAlertDialog(context);
//                         },
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             SvgPicture.asset(
//                               AppMedia.addIcon,
//                               height: 12.h,
//                               width: 12.w,
//                               colorFilter: ColorFilter.mode(
//                                   AppColors.primary4Colour, BlendMode.srcIn),
//                             ),
//                             SizedBox(
//                               width: 4.w,
//                             ),
//                             Text(
//                               AppTexts.addNotes,
//                               style: AppTextStyles.nunito14w800.primary4,
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//                 SizedBox(
//                   width: 10.w,
//                 ),
//                 Expanded(
//                   child: Padding(
//                     padding: EdgeInsets.symmetric(vertical: 16.h),
//                     child: SizedBox(
//                       width: context.width,
//                       child: ElevatedButton(
//                         style: ElevatedButton.styleFrom(
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(100.r),
//                             side: BorderSide(
//                               color: AppColors.primary5Colour,
//                               // Change this to your desired border color
//                               width: 1.w, // Adjust the width of the border
//                             ),
//                           ),
//                           backgroundColor: AppColors.primary5Colour,
//                           padding:
//                               EdgeInsets.fromLTRB(1.w, 11.5.h, 1.w, 11.5.h),
//                         ),
//                         onPressed: () {
//                           context.push(BookAppointmentScreen.path);
//                         },
//                         child: Text(
//                           AppTexts.bookAppointmentPageTitle,
//                           style: AppTextStyles.nunito14w800.white1,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:therapist/core/constants/media_constants.dart';
import 'package:therapist/core/extentions/context_extensions.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';
import 'package:therapist/core/styles/app_colors.dart';
import 'package:therapist/core/styles/app_text_styles.dart';
import 'package:therapist/features/home/presentation/pages/book_appointment.dart';
import 'package:therapist/features/sessions/presentation/manager/appointment_history/appointment_history_bloc.dart';
import 'package:therapist/features/sessions/presentation/manager/appointment_history/appointment_history_event.dart';
import 'package:therapist/features/sessions/presentation/manager/appointment_history/appointment_history_state.dart';
import 'package:therapist/features/sessions/presentation/manager/client_history/client_history_bloc.dart';
import 'package:therapist/features/sessions/presentation/manager/session_notes/session_notes_bloc.dart';
import 'package:therapist/features/sessions/presentation/manager/session_notes/session_notes_evet.dart';
import 'package:therapist/features/sessions/presentation/manager/session_notes/session_notes_state.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/common/app/cache_helper.dart';
import '../../../../core/common/widgets/shimmer_effect.dart';
import '../../../../core/constants/texts_constants.dart';
import '../../../../core/services/injection/injectiontion_container.dart';
import '../../domain/entities/client_history_entity.dart';
import '../manager/get_client_details/profile_bloc.dart';
import '../widgets/appointment_time_line_item.dart';
import '../widgets/session_notes_item.dart';

class SessionClientDetail extends StatefulWidget {
  const SessionClientDetail({super.key, required this.clientId});

  static const path = '/session_client_detail';

  final String clientId;

  @override
  State<SessionClientDetail> createState() => _SessionClientDetailState();
}

class _SessionClientDetailState extends State<SessionClientDetail> {
  final cacheHelper = sl<CacheHelper>();
  late final String? therapistId;
  late final String? token;

  @override
  void initState() {
    token = cacheHelper.getAccessToken();
    therapistId = cacheHelper.getTherapistId();

    context
        .read<ProfileBloc>()
        .add(GetUserEvent(token: token!, userId: widget.clientId));

    context.read<ClientHistoryBloc>().add(GetClientHistoryEvent(
          token: token!,
          clientId: widget.clientId,
        ));

    context.read<AppointmentHistoryBloc>().add(
        GetAppointmentHistoryEvent(token: token!, clientId: widget.clientId));

    context.read<SessionNotesBloc>().add(GetSessionNotesEvent(
        token: token!, clientId: widget.clientId, therapistId: therapistId!));

    super.initState();
  }

  bool viewAppointTimeLine = true;
  bool viewSessionNotes = true;

  // Reusable widget for empty/error states
  Widget _buildEmptyState(String message) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 20.h),
      child: Center(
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
      backgroundColor: AppColors.whiteLightColour,
      appBar: AppBar(
        backgroundColor: AppColors.whiteLightColour,
        title: Text(
          AppTexts.clientProfile,
          style: AppTextStyles.nunito16w800.black10,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    /// user Data
                    BlocBuilder<ProfileBloc, ProfileState>(
                      builder: (context, state) {
                        if (state is ProfileLoading) {
                          return Column(
                            children: [
                              /// Client Name & Id.
                              Row(
                                children: [
                                  Expanded(
                                    flex: 0,
                                    child: Container(
                                      width: 69.w,
                                      height: 69.h,
                                      decoration: BoxDecoration(
                                          color:
                                              AppColors.whiteNormalHoverColour,
                                          borderRadius:
                                              BorderRadius.circular(50.r)),
                                      child: Center(
                                          child: ShimmerEffect(
                                        width: 69.w,
                                        height: 69.h,
                                        color: AppColors.whiteDarkActiveColour,
                                        radius: 50.r,
                                      )),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 20.w,
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        ShimmerEffect(
                                          width: 120.w,
                                          height: 20.h,
                                          color:
                                              AppColors.whiteDarkActiveColour,
                                          radius: 10.r,
                                        ),
                                        SizedBox(
                                          height: 5.h,
                                        ),
                                        ShimmerEffect(
                                          width: 120.w,
                                          height: 10.h,
                                          color:
                                              AppColors.whiteDarkActiveColour,
                                          radius: 10.r,
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(vertical: 10.h),
                                child: Divider(),
                              ),
                              // ... Other shimmer sections ...
                            ],
                          );
                        } else if (state is ProfileSuccess) {
                          final clientDetails = state.user;
                          String joinAt = DateFormat('d-MM-yyyy')
                              .format(clientDetails.createdAt);
                          String dob = DateFormat('d-MM-yyyy')
                              .format(clientDetails.profileDetails!.dob);
                          return Column(
                            children: [
                              /// Client Name & Id.
                              Row(
                                children: [
                                  Container(
                                    width: 69.w,
                                    height: 69.h,
                                    decoration: BoxDecoration(
                                        color: AppColors.primary2Colour,
                                        borderRadius:
                                            BorderRadius.circular(50.r)),
                                    child: Center(
                                        child: Text(
                                      clientDetails.name.substring(0, 1),
                                      style: AppTextStyles.nunito36w600.white10,
                                    )),
                                  ),
                                  SizedBox(
                                    width: 20.w,
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          clientDetails.name,
                                          style: AppTextStyles
                                              .nunito16w800.primary9,
                                        ),
                                        SizedBox(
                                          height: 5.h,
                                        ),
                                        Text(
                                          "${AppTexts.clientId} ${clientDetails.id}",
                                          style: AppTextStyles
                                              .nunito12w600.white10,
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(vertical: 10.h),
                                child: Divider(),
                              ),
                              // ... other details rows ...
                            ],
                          );
                        } else if (state is ProfileError) {
                          return Center(child: Text(state.message));
                        } else {
                          return Container();
                        }
                      },
                    ),

                    /// View Client Button
                    BlocBuilder<ClientHistoryBloc, ClientHistoryState>(
                      builder: (context, state) {
                        if (state is ClientHistoryLoading) {
                          return Padding(
                            padding: EdgeInsets.symmetric(vertical: 16.h),
                            child: ShimmerEffect(
                              width: context.width,
                              height: 50.h,
                              color: AppColors.whiteDarkActiveColour,
                              radius: 100.r,
                            ),
                          );
                        } else if (state is ClientHistorySuccess) {
                          final clientHistory = state.clientHistory;
                          return Padding(
                            padding: EdgeInsets.symmetric(vertical: 16.h),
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
                                  backgroundColor: AppColors.whiteLightColour,
                                  padding:
                                      EdgeInsets.symmetric(vertical: 15.5.h),
                                ),
                                onPressed: () {
                                  clientHistoryBottomSheet(
                                      context, clientHistory);
                                },
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset(
                                      AppMedia.icnEye,
                                      height: 20.h,
                                      width: 20.w,
                                      colorFilter: ColorFilter.mode(
                                          AppColors.primary4Colour,
                                          BlendMode.srcIn),
                                    ),
                                    SizedBox(width: 4.w),
                                    Text(
                                      AppTexts.viewClientHistory,
                                      style:
                                          AppTextStyles.nunito14w800.primary4,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        } else if (state is ClientHistoryError) {
                          return const SizedBox
                              .shrink(); // Hide button on error
                        } else {
                          return Container();
                        }
                      },
                    ),

                    Divider(),
                    SizedBox(height: 25.h),

                    /// Appointment TimeLine.
                    Row(
                      children: [
                        Text(
                          AppTexts.appointmentTimeline,
                          style: AppTextStyles.nunito16w800.primary8,
                        ),
                        Spacer(),
                        InkWell(
                          onTap: () {
                            setState(() {
                              viewAppointTimeLine = !viewAppointTimeLine;
                            });
                          },
                          child: SvgPicture.asset(
                            !viewAppointTimeLine
                                ? AppMedia.downArrowVector
                                : AppMedia.upArrowVector,
                            height: 15.h,
                            width: 15.w,
                          ),
                        )
                      ],
                    ),
                    SizedBox(height: 23.h),

                    if (viewAppointTimeLine)
                      BlocBuilder<AppointmentHistoryBloc,
                          AppointmentHistoryState>(
                        builder: (context, state) {
                          if (state is AppointmentHistoryLoading) {
                            return _buildShimmerList();
                          } else if (state is AppointmentHistorySuccess) {
                            final appointmentHistory = state.appointmentHistory;
                            if (appointmentHistory.isEmpty) {
                              return _buildEmptyState(
                                  "No Appointment Timeline Found");
                            }
                            return ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: appointmentHistory.length,
                                itemBuilder: (context, index) {
                                  return AppointmentTimeLineItem(
                                    appointment: appointmentHistory[index],
                                  );
                                });
                          } else if (state is AppointmentHistoryError) {
                            return _buildEmptyState(
                                "No Appointment Timeline Found");
                          } else {
                            return Container();
                          }
                        },
                      ),

                    /// Session Notes
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 20.h),
                      child: Row(
                        children: [
                          Text(
                            AppTexts.sessionNotes,
                            style: AppTextStyles.nunito16w800.primary8,
                          ),
                          Spacer(),
                          InkWell(
                            onTap: () {
                              setState(() {
                                viewSessionNotes = !viewSessionNotes;
                              });
                            },
                            child: SvgPicture.asset(
                              !viewSessionNotes
                                  ? AppMedia.downArrowVector
                                  : AppMedia.upArrowVector,
                              height: 15.h,
                              width: 15.w,
                            ),
                          )
                        ],
                      ),
                    ),

                    if (viewSessionNotes)
                      BlocBuilder<SessionNotesBloc, SessionNotesState>(
                        builder: (context, state) {
                          if (state is SessionNotesLoading) {
                            return _buildShimmerList();
                          } else if (state is SessionNotesSuccess) {
                            final sessionNotes = state.sessionNotes;
                            if (sessionNotes.isEmpty) {
                              return _buildEmptyState("No Session Notes Found");
                            }
                            return ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: sessionNotes.length,
                                itemBuilder: (context, index) {
                                  return SessionNotesItem(
                                      sessionNotesEntity: sessionNotes[index]);
                                });
                          } else if (state is SessionNotesError) {
                            return _buildEmptyState("No Session Notes Found");
                          } else {
                            return Container();
                          }
                        },
                      ),
                  ],
                ),
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 16.h),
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
                          backgroundColor: AppColors.whiteLightColour,
                          padding: EdgeInsets.symmetric(vertical: 11.5.h),
                        ),
                        onPressed: () {
                          addNotesAlertDialog(context);
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              AppMedia.addIcon,
                              height: 12.h,
                              width: 12.w,
                              colorFilter: ColorFilter.mode(
                                  AppColors.primary4Colour, BlendMode.srcIn),
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              AppTexts.addNotes,
                              style: AppTextStyles.nunito14w800.primary4,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    child: SizedBox(
                      width: context.width,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(100.r),
                            side: BorderSide(
                              color: AppColors.primary5Colour,
                              width: 1.w,
                            ),
                          ),
                          backgroundColor: AppColors.primary5Colour,
                          padding: EdgeInsets.symmetric(vertical: 11.5.h),
                        ),
                        onPressed: () {
                          context.push(BookAppointmentScreen.path);
                        },
                        child: Text(
                          AppTexts.bookAppointmentPageTitle,
                          style: AppTextStyles.nunito14w800.white1,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Helper method for the shimmer loading list
  Widget _buildShimmerList() {
    return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 3,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 4.h),
            child: Container(
              decoration: BoxDecoration(
                  color: AppColors.whiteLightColour,
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(
                    color: AppColors.primary2Colour,
                  )),
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 18.h, horizontal: 8),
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
                        padding: EdgeInsets.symmetric(horizontal: 16.h),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ShimmerEffect(
                              width: 120.w,
                              height: 20.h,
                              color: AppColors.whiteDarkActiveColour,
                              radius: 10.r,
                            ),
                            SizedBox(height: 5.h),
                            ShimmerEffect(
                              width: 120.w,
                              height: 10.h,
                              color: AppColors.whiteDarkActiveColour,
                              radius: 10.r,
                            ),
                            SizedBox(height: 5.h),
                            Row(
                              children: [
                                Expanded(
                                  child: ShimmerEffect(
                                    width: 50.w,
                                    height: 8.h,
                                    color: AppColors.whiteDarkActiveColour,
                                    radius: 10.r,
                                  ),
                                ),
                                Expanded(
                                  child: ShimmerEffect(
                                    width: 50.w,
                                    height: 8.h,
                                    color: AppColors.whiteDarkActiveColour,
                                    radius: 10.r,
                                  ),
                                ),
                              ],
                            ),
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
}

// --- NEW: Helper function to extract a filename from a URL ---
String _getFilenameFromUrl(String url) {
  try {
    // Find the last '/' and get the substring after it
    return url.substring(url.lastIndexOf('/') + 1);
  } catch (e) {
    // If parsing fails for any reason, return a generic placeholder
    return "attachment.file";
  }
}

// --- NEW: Helper function to safely launch the URL ---
Future<void> _launchAttachmentUrl(
    BuildContext context, String urlString) async {
  if (urlString.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Attachment link is not available.')),
    );
    return;
  }

  final Uri? url = Uri.tryParse(urlString);
  if (url == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('The attachment link is invalid.')),
    );
    return;
  }

  if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Could not open the attachment: $urlString')),
    );
  }
}

void clientHistoryBottomSheet(
    BuildContext context, ClientHistoryEntity clientHistory) {
  final String attachmentFilename = _getFilenameFromUrl(clientHistory.imageUrl);

  showModalBottomSheet(
      isScrollControlled: true,
      showDragHandle: false,
      backgroundColor: Colors.white,
      context: context,
      builder: (BuildContext context) {
        return SizedBox(
          width: context.width,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 36.h),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  /// Title
                  Row(
                    children: [
                      Text(
                        AppTexts.clientHistory,
                        style: AppTextStyles.nunito20w800.black10,
                      ),
                      Spacer(),
                      InkWell(
                        onTap: () {
                          context.pop();
                        },
                        child: SvgPicture.asset(
                          AppMedia.crossDialog,
                          height: 14.h,
                          width: 14.w,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(
                    height: 15.h,
                  ),

                  /// Body
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppTexts.intakeDate,
                        style: AppTextStyles.nunito14w800.black10,
                      ),
                      Text(
                        clientHistory.dateOfIntake,
                        style: AppTextStyles.nunito12w400.primary8,
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      Text(
                        AppTexts.age,
                        style: AppTextStyles.nunito14w800.black10,
                      ),
                      Text(
                        clientHistory.age.toString(),
                        style: AppTextStyles.nunito12w400.primary8,
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      Text(
                        AppTexts.familyCurrentLivingSituation,
                        style: AppTextStyles.nunito14w800.black10,
                      ),
                      Text(
                        clientHistory.familyCurrentSituation,
                        style: AppTextStyles.nunito12w400.primary8,
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      Text(
                        AppTexts.familyHistory,
                        style: AppTextStyles.nunito14w800.black10,
                      ),
                      Text(
                        clientHistory.familyHistory,
                        style: AppTextStyles.nunito12w400.primary8,
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      Text(
                        AppTexts.presentingProblem,
                        style: AppTextStyles.nunito14w800.black10,
                      ),
                      Text(
                        clientHistory.presentingProblem,
                        style: AppTextStyles.nunito12w400.primary8,
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      Text(
                        AppTexts.pertinentHistory,
                        style: AppTextStyles.nunito14w800.black10,
                      ),
                      Text(
                        clientHistory.pertinentHistory,
                        style: AppTextStyles.nunito12w400.primary8,
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      Text(
                        AppTexts.tentativeGoalsAndPlans,
                        style: AppTextStyles.nunito14w800.black10,
                      ),
                      Text(
                        clientHistory.tentativeGoalsAndPlans,
                        style: AppTextStyles.nunito12w400.primary8,
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      Text(
                        AppTexts.observations,
                        style: AppTextStyles.nunito14w800.black10,
                      ),
                      Text(
                        clientHistory.observations,
                        style: AppTextStyles.nunito12w400.primary8,
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      Text(
                        AppTexts.specialNeedsOfClient,
                        style: AppTextStyles.nunito14w800.black10,
                      ),
                      Text(
                        clientHistory.specialNeeds,
                        style: AppTextStyles.nunito12w400.primary8,
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      Text(
                        AppTexts.diagnosticImpression,
                        style: AppTextStyles.nunito14w800.black10,
                      ),
                      Text(
                        clientHistory.diagnostic.join(', '),
                        style: AppTextStyles.nunito12w400.primary8,
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      Divider(),
                      SizedBox(
                        height: 12.h,
                      ),
                      Text(
                        AppTexts.mSE,
                        style: AppTextStyles.nunito14w800.black10,
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      Text(
                        AppTexts.appearance,
                        style: AppTextStyles.nunito14w800.black10,
                      ),
                      Text(
                        clientHistory.appearance,
                        style: AppTextStyles.nunito12w400.primary8,
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      Text(
                        AppTexts.behavior,
                        style: AppTextStyles.nunito14w800.black10,
                      ),
                      Text(
                        clientHistory.behavior,
                        style: AppTextStyles.nunito12w400.primary8,
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      Text(
                        AppTexts.orientation,
                        style: AppTextStyles.nunito14w800.black10,
                      ),
                      Text(
                        clientHistory.orientation,
                        style: AppTextStyles.nunito12w400.primary8,
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      Text(
                        AppTexts.speech,
                        style: AppTextStyles.nunito14w800.black10,
                      ),
                      Text(
                        clientHistory.speech,
                        style: AppTextStyles.nunito12w400.primary8,
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      Text(
                        AppTexts.affect,
                        style: AppTextStyles.nunito14w800.black10,
                      ),
                      Text(
                        clientHistory.affect,
                        style: AppTextStyles.nunito12w400.primary8,
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      Text(
                        AppTexts.mood,
                        style: AppTextStyles.nunito14w800.black10,
                      ),
                      Text(
                        clientHistory.mood,
                        style: AppTextStyles.nunito12w400.primary8,
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      Text(
                        AppTexts.thoughtProcessAndContent,
                        style: AppTextStyles.nunito14w800.black10,
                      ),
                      Text(
                        clientHistory.thoughtProcessContent,
                        style: AppTextStyles.nunito12w400.primary8,
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      Text(
                        AppTexts.judgement,
                        style: AppTextStyles.nunito14w800.black10,
                      ),
                      Text(
                        clientHistory.judgement,
                        style: AppTextStyles.nunito12w400.primary8,
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      Text(
                        AppTexts.sleep,
                        style: AppTextStyles.nunito14w800.black10,
                      ),
                      Text(
                        clientHistory.sleep,
                        style: AppTextStyles.nunito12w400.primary8,
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      Text(
                        AppTexts.appetite,
                        style: AppTextStyles.nunito14w800.black10,
                      ),
                      Text(
                        clientHistory.appetite,
                        style: AppTextStyles.nunito12w400.primary8,
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      if (clientHistory.imageUrl.isNotEmpty)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              flex: 4,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    AppTexts.attachment,
                                    style: AppTextStyles.nunito14w800.black10,
                                  ),
                                  SizedBox(height: 4.h),
                                  Text(
                                    // Display the clean filename, not the long URL
                                    attachmentFilename,
                                    style: AppTextStyles.nunito12w400.primary8,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(100.r),
                                    side: BorderSide(
                                      color: AppColors.primary4Colour,
                                      width: 1.w,
                                    ),
                                  ),
                                  backgroundColor: AppColors.whiteLightColour,
                                  padding: EdgeInsets.symmetric(
                                      vertical: 10.h, horizontal: 10.w),
                                  elevation: 2,
                                ),
                                // --- UPDATED onPressed LOGIC ---
                                onPressed: () {
                                  _launchAttachmentUrl(
                                      context, clientHistory.imageUrl);
                                },
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset(
                                      AppMedia.icnEye,
                                      height: 18.h,
                                      width: 18.w,
                                      colorFilter: ColorFilter.mode(
                                          AppColors.primary4Colour,
                                          BlendMode.srcIn),
                                    ),
                                    SizedBox(width: 4.w),
                                    Text(
                                      AppTexts.view,
                                      style:
                                          AppTextStyles.nunito12w800.primary4,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      SizedBox(
                        height: 12.h,
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        );
      });
}

void addNotesAlertDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        backgroundColor: AppColors.whiteLightColour,
        insetPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              /// Doted Container.

              DottedBorder(
                borderType: BorderType.RRect,
                radius: Radius.circular(20.r),
                dashPattern: [7, 6],
                color: AppColors.primary4Colour,
                strokeWidth: 1.w,
                child: Container(
                  width: context.width,
                  // or specify a width as needed
                  height: 162.h,
                  // Adjust height as needed
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                        8.0), // Add a slight border radius
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(AppMedia.icnUploadCloud,
                            height: 24.h, width: 24.w),
                        SizedBox(height: 8.h),
                        Text(AppTexts.uploadAttach,
                            textAlign: TextAlign.center,
                            style: AppTextStyles.nunito12w400.black10),
                      ],
                    ),
                  ),
                ),
              ),

              SizedBox(
                height: 24.h,
              ),

              Row(
                children: [
                  SvgPicture.asset(AppMedia.icnFile, height: 16.h, width: 16.w),
                  SizedBox(
                    width: 4.w,
                  ),
                  Text(
                    AppTexts.file,
                    style: AppTextStyles.nunito14w800.black10,
                  )
                ],
              ),

              SizedBox(
                height: 10.h,
              ),

              ClipRRect(
                borderRadius: BorderRadius.circular(10.r),
                child: LinearProgressIndicator(
                  color: AppColors.primary5Colour,
                  value: 10.5,
                  minHeight: 10.h, // Progress value between 0.0 and 1.0
                ),
              ),

              SizedBox(
                height: 5.h,
              ),

              Row(
                children: [
                  Text(
                    AppTexts.successfullyUploaded,
                    style: AppTextStyles.nunito10w800.success,
                  ),
                  Spacer(),
                  Text(
                    "100%",
                    style: AppTextStyles.nunito14w800.black10,
                  ),
                ],
              ),

              SizedBox(
                height: 24.h,
              ),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(100.r),
                          side: BorderSide(
                            color: AppColors.primary9Colour,
                            // Change this to your desired border color
                            width: 1.w, // Adjust the width of the border
                          ),
                        ),
                        backgroundColor: AppColors.whiteLightColour,
                        padding: EdgeInsets.fromLTRB(5.w, 11.5.h, 5.w, 11.5.h),
                      ),
                      onPressed: () {
                        context.pop();
                      },
                      child: Text(
                        AppTexts.closeButtonText,
                        style: AppTextStyles.nunito14w800.primary4,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 20.w,
                  ),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(100.r),
                          side: BorderSide(
                            color: AppColors.primary5Colour,
                            // Change this to your desired border color
                            width: 1.w, // Adjust the width of the border
                          ),
                        ),
                        backgroundColor: AppColors.primary5Colour,
                        padding: EdgeInsets.fromLTRB(5.w, 11.5.h, 5.w, 11.5.h),
                      ),
                      onPressed: () {},
                      child: Text(
                        AppTexts.save,
                        style: AppTextStyles.nunito14w800.white1,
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
}
