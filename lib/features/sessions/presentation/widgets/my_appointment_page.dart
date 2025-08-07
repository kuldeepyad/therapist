// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:go_router/go_router.dart';
// import 'package:therapist/core/extentions/context_extensions.dart';
// import 'package:therapist/core/extentions/text_style_extentions.dart';
//
// import '../../../../core/common/app/cache_helper.dart';
// import '../../../../core/common/widgets/shimmer_effect.dart';
// import '../../../../core/constants/media_constants.dart';
// import '../../../../core/constants/texts_constants.dart';
// import '../../../../core/services/injection/injectiontion_container.dart';
// import '../../../../core/styles/app_colors.dart';
// import '../../../../core/styles/app_text_styles.dart';
// import '../../../Home/presentation/widgets/up_coming_appointment_item.dart';
// import '../manager/cancelled_appointment/cancelled_appointment_bloc.dart';
// import '../manager/completed_appointment/completed_appointment_bloc.dart';
// import '../manager/upcoming_appointment/upcoming_appointment_bloc.dart';
// import 'cancelled_appointment_item.dart';
// import 'completed_appointment_item.dart';
//
// class MyAppointmentsPage extends StatefulWidget {
//   const MyAppointmentsPage({
//     super.key,
//   });
//
//   @override
//   State<MyAppointmentsPage> createState() => _MyAppointmentsPageState();
// }
//
// class _MyAppointmentsPageState extends State<MyAppointmentsPage> {
//   final cacheHelper = sl<CacheHelper>();
//   late final String? therapistId;
//   late final String? token;
//
//   @override
//   void initState() {
//     token = cacheHelper.getAccessToken();
//     therapistId = cacheHelper.getTherapistId();
//
//     context.read<UpcomingAppointmentBloc>().add(GetUpcomingAppointmentEvent(
//         token: token!, therapistId: therapistId ?? ""));
//
//     context.read<CompletedAppointmentBloc>().add(GetCompletedAppointmentEvent(
//         token: token!, therapistId: therapistId ?? ""));
//
//     context.read<CancelledAppointmentBloc>().add(GetCancelledAppointmentEvent(
//         token: token!, therapistId: therapistId ?? ""));
//
//     super.initState();
//   }
//
//   bool isChecked = true;
//
//
//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       child: DefaultTabController(
//         length: 3,
//         child: Column(
//           children: [
//             TabBar(
//               indicatorColor: AppColors.blackDarkColour,
//               // indicatorSize: TabBarIndicatorSize.tab,
//               indicatorWeight: 1.h,
//
//               labelColor: AppColors.blackDarkColour,
//               unselectedLabelColor: AppColors.whiteDarkActiveColour,
//
//               // dividerColor: AppColors.primary4Colour,
//               dividerColor: Colors.transparent,
//               // dividerHeight: 2.h,
//
//               tabs: const [
//                 Tab(text: AppTexts.sessionUpcomingTab),
//                 Tab(text: AppTexts.sessionCompletedTab),
//                 Tab(text: AppTexts.sessionCancelledTab),
//               ],
//             ),
//             Container(
//               color: AppColors.whiteLightColour,
//               height: context.height,
//               // Adjust height as necessary
//               child: TabBarView(
//                 // physics: NeverScrollableScrollPhysics(),
//                 children: [
//                   /// Upcoming
//
//                   Padding(
//                     padding: EdgeInsets.symmetric(vertical: 20.h),
//                     child: SingleChildScrollView(
//                       child: Column(
//                         children: [
//                           /// Search
//
//                           Row(
//                             children: [
//                               SizedBox(
//                                 width: 16.w,
//                               ),
//                               Expanded(
//                                 child: TextFormField(
//                                   onChanged: (value) {},
//                                   decoration: InputDecoration(
//                                     filled: true,
//                                     fillColor: AppColors.primary1Colour,
//                                     hintText: AppTexts.sessionSearch,
//                                     hintStyle:
//                                         AppTextStyles.nunito14w400.white10,
//                                     contentPadding: EdgeInsets.symmetric(
//                                         vertical: 13.h, horizontal: 15.w),
//                                     border: OutlineInputBorder(
//                                       borderSide: BorderSide(
//                                           color:
//                                               AppColors.blackDarkActiveColour,
//                                           width: 1.w),
//                                       borderRadius: BorderRadius.circular(40.r),
//                                     ),
//                                     focusedBorder: OutlineInputBorder(
//                                       borderSide: BorderSide(
//                                           color: AppColors.primary6Colour,
//                                           width: 1.w),
//                                       borderRadius: BorderRadius.circular(40.r),
//                                     ),
//                                     prefixIcon: Icon(Icons.search,
//                                         color: AppColors.whiteDarkerColour),
//                                   ),
//                                 ),
//                               ),
//                               SizedBox(
//                                 width: 2.w,
//                               ),
//                               InkWell(
//                                   onTap: () {
//                                     showModalBottomSheet(
//                                         isScrollControlled: true,
//                                         showDragHandle: false,
//                                         backgroundColor: Colors.white,
//                                         context: context,
//                                         builder: (BuildContext context) {
//                                           return Wrap(
//                                             children: [
//                                               Padding(
//                                                 padding: EdgeInsets.symmetric(vertical: 26.h),
//                                                 child: Column(
//                                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                                   children: [
//                                                     Padding(
//                                                       padding: EdgeInsets.symmetric(
//                                                           horizontal: 16.w),
//                                                       child: Row(
//                                                         children: [
//                                                           InkWell(
//                                                               onTap: () {
//                                                                 context.pop();
//                                                               },
//                                                               child: SvgPicture.asset(
//                                                                   AppMedia.icnBackDash,
//                                                                   height: 24.h,
//                                                                   width: 24.w)),
//                                                           SizedBox(
//                                                             width: 12.w,
//                                                           ),
//                                                           Text(
//                                                             AppTexts.filters,
//                                                             style: AppTextStyles
//                                                                 .nunito16w800.primary9,
//                                                           ),
//                                                         ],
//                                                       ),
//                                                     ),
//
//                                                     SizedBox(
//                                                       height: 43.h,
//                                                     ),
//
//                                                     /// Filter & Clear All
//                                                     Padding(
//                                                       padding: EdgeInsets.symmetric(
//                                                           horizontal: 16.w),
//                                                       child: Row(
//                                                         children: [
//                                                           Text(
//                                                             AppTexts.filters,
//                                                             style: AppTextStyles
//                                                                 .nunito16w800.white10,
//                                                           ),
//                                                           Spacer(),
//                                                           InkWell(
//                                                             onTap: () {},
//                                                             child: Text(
//                                                               AppTexts.filterClearAllButtonText,
//                                                               style: AppTextStyles
//                                                                   .nunito12w800.error,
//                                                             ),
//                                                           ),
//                                                         ],
//                                                       ),
//                                                     ),
//
//                                                     SizedBox(
//                                                       height: 15.h,
//                                                     ),
//
//                                                     /// Selectors & Options
//
//                                                     Padding(
//                                                       padding: EdgeInsets.symmetric(
//                                                           horizontal: 16.w),
//                                                       child: Row(
//                                                         crossAxisAlignment:
//                                                         CrossAxisAlignment.start,
//                                                         children: [
//                                                           Expanded(
//                                                             flex: 2,
//                                                             child: Container(
//                                                               height: context.height - 260.h,
//                                                               decoration: BoxDecoration(
//                                                                   color:
//                                                                   AppColors.primary1Colour),
//                                                               child: Column(
//                                                                 mainAxisAlignment:
//                                                                 MainAxisAlignment.start,
//                                                                 crossAxisAlignment:
//                                                                 CrossAxisAlignment.start,
//                                                                 children: [
//                                                                   Container(
//                                                                     height: 40.h,
//                                                                     width: 150.w,
//                                                                     decoration: BoxDecoration(
//                                                                       color: AppColors
//                                                                           .primary1Colour,
//                                                                     ),
//                                                                     child: Center(
//                                                                         child: Text(
//                                                                           AppTexts.dateRange,
//                                                                           style: AppTextStyles
//                                                                               .nunito14w400.black10,
//                                                                         )),
//                                                                   ),
//                                                                   Divider(),
//                                                                   Container(
//                                                                     height: 40.h,
//                                                                     width: 150.w,
//                                                                     decoration: BoxDecoration(
//                                                                       color: AppColors
//                                                                           .primary1Colour,
//                                                                     ),
//                                                                     child: Center(
//                                                                         child: Text(
//                                                                           AppTexts.statusOfPayment,
//                                                                           style: AppTextStyles
//                                                                               .nunito14w400.black10,
//                                                                           textAlign:
//                                                                           TextAlign.center,
//                                                                         )),
//                                                                   ),
//                                                                   Divider(),
//                                                                 ],
//                                                               ),
//                                                             ),
//                                                           ),
//                                                           SizedBox(
//                                                             width: 15.w,
//                                                           ),
//                                                           Expanded(
//                                                             flex: 3,
//                                                             child: Column(
//                                                               mainAxisAlignment:
//                                                               MainAxisAlignment.start,
//                                                               crossAxisAlignment:
//                                                               CrossAxisAlignment.start,
//                                                               children: [
//                                                                 /// OneMonth
//                                                                 Padding(
//                                                                   padding: EdgeInsets.symmetric(
//                                                                       vertical: 13.h),
//                                                                   child: Row(
//                                                                     children: [
//                                                                       Text(
//                                                                         AppTexts.last1Month,
//                                                                         style: AppTextStyles
//                                                                             .nunito10w400
//                                                                             .white9,
//                                                                       ),
//                                                                       Spacer(),
//                                                                       Container(
//                                                                         height: 18.54.h,
//                                                                         width: 18.54.h,
//                                                                         decoration: BoxDecoration(
//                                                                             borderRadius:
//                                                                             BorderRadius
//                                                                                 .circular(
//                                                                                 3.34.r),
//                                                                             border: Border.all(
//                                                                                 color: AppColors
//                                                                                     .primary4Colour)),
//                                                                         child: Checkbox(
//                                                                           tristate: true,
//                                                                           value: isChecked,
//
//                                                                           activeColor: AppColors
//                                                                               .whiteLightColour,
//                                                                           // Color of the checkbox when checked
//                                                                           checkColor: AppColors
//                                                                               .primary4Colour,
//                                                                           // Color of the checkmark
//                                                                           onChanged:
//                                                                               (bool? value) {
//                                                                             setState(() {
//                                                                               isChecked =
//                                                                               value!;
//                                                                             });
//                                                                           },
//                                                                         ),
//                                                                       ),
//                                                                     ],
//                                                                   ),
//                                                                 ),
//
//                                                                 /// ThreeMonth
//                                                                 Padding(
//                                                                   padding: EdgeInsets.symmetric(
//                                                                       vertical: 13.h),
//                                                                   child: Row(
//                                                                     children: [
//                                                                       Text(
//                                                                         AppTexts.last3Month,
//                                                                         style: AppTextStyles
//                                                                             .nunito10w400
//                                                                             .white9,
//                                                                       ),
//                                                                       Spacer(),
//                                                                       Container(
//                                                                         height: 18.54.h,
//                                                                         width: 18.54.h,
//                                                                         decoration: BoxDecoration(
//                                                                             borderRadius:
//                                                                             BorderRadius
//                                                                                 .circular(
//                                                                                 3.34.r),
//                                                                             border: Border.all(
//                                                                                 color: AppColors
//                                                                                     .primary4Colour)),
//                                                                         child: Checkbox(
//                                                                           tristate: true,
//                                                                           value: isChecked,
//
//                                                                           activeColor: AppColors
//                                                                               .whiteLightColour,
//                                                                           // Color of the checkbox when checked
//                                                                           checkColor: AppColors
//                                                                               .primary4Colour,
//                                                                           // Color of the checkmark
//                                                                           onChanged:
//                                                                               (bool? value) {
//                                                                             setState(() {
//                                                                               isChecked =
//                                                                               value!;
//                                                                             });
//                                                                           },
//                                                                         ),
//                                                                       ),
//                                                                     ],
//                                                                   ),
//                                                                 ),
//
//                                                                 /// SixMonth
//                                                                 Padding(
//                                                                   padding: EdgeInsets.symmetric(
//                                                                       vertical: 13.h),
//                                                                   child: Row(
//                                                                     children: [
//                                                                       Text(
//                                                                         AppTexts.last6Month,
//                                                                         style: AppTextStyles
//                                                                             .nunito10w400
//                                                                             .white9,
//                                                                       ),
//                                                                       Spacer(),
//                                                                       Container(
//                                                                         height: 18.54.h,
//                                                                         width: 18.54.h,
//                                                                         decoration: BoxDecoration(
//                                                                             borderRadius:
//                                                                             BorderRadius
//                                                                                 .circular(
//                                                                                 3.34.r),
//                                                                             border: Border.all(
//                                                                                 color: AppColors
//                                                                                     .primary4Colour)),
//                                                                         child: Checkbox(
//                                                                           tristate: true,
//                                                                           value: isChecked,
//
//                                                                           activeColor: AppColors
//                                                                               .whiteLightColour,
//                                                                           // Color of the checkbox when checked
//                                                                           checkColor: AppColors
//                                                                               .primary4Colour,
//                                                                           // Color of the checkmark
//                                                                           onChanged:
//                                                                               (bool? value) {
//                                                                             setState(() {
//                                                                               isChecked =
//                                                                               value!;
//                                                                             });
//                                                                           },
//                                                                         ),
//                                                                       ),
//                                                                     ],
//                                                                   ),
//                                                                 ),
//
//                                                                 ///1year
//                                                                 Padding(
//                                                                   padding: EdgeInsets.symmetric(
//                                                                       vertical: 13.h),
//                                                                   child: Row(
//                                                                     children: [
//                                                                       Text(
//                                                                         AppTexts.last1Year,
//                                                                         style: AppTextStyles
//                                                                             .nunito10w400
//                                                                             .white9,
//                                                                       ),
//                                                                       Spacer(),
//                                                                       Container(
//                                                                         height: 18.54.h,
//                                                                         width: 18.54.h,
//                                                                         decoration: BoxDecoration(
//                                                                             borderRadius:
//                                                                             BorderRadius
//                                                                                 .circular(
//                                                                                 3.34.r),
//                                                                             border: Border.all(
//                                                                                 color: AppColors
//                                                                                     .primary4Colour)),
//                                                                         child: Checkbox(
//                                                                           tristate: true,
//                                                                           value: isChecked,
//
//                                                                           activeColor: AppColors
//                                                                               .whiteLightColour,
//                                                                           // Color of the checkbox when checked
//                                                                           checkColor: AppColors
//                                                                               .primary4Colour,
//                                                                           // Color of the checkmark
//                                                                           onChanged:
//                                                                               (bool? value) {
//                                                                             setState(() {
//                                                                               isChecked =
//                                                                               value!;
//                                                                             });
//                                                                           },
//                                                                         ),
//                                                                       ),
//                                                                     ],
//                                                                   ),
//                                                                 ),
//                                                               ],
//                                                             ),
//                                                           ),
//                                                         ],
//                                                       ),
//                                                     ),
//
//                                                     /// Filter Buttons.
//                                                     Container(
//                                                       decoration: BoxDecoration(
//                                                         color: AppColors.whiteLightColour,
//                                                         border: Border(
//                                                           top: BorderSide(
//                                                             color:
//                                                             AppColors.whiteDarkActiveColour,
//                                                             width: 0.5.w,
//                                                           ),
//                                                           bottom: BorderSide(
//                                                             color:
//                                                             AppColors.whiteDarkActiveColour,
//                                                             width: 0.5.w,
//                                                           ),
//                                                         ),
//                                                       ),
//                                                       child: Padding(
//                                                         padding: EdgeInsets.symmetric(
//                                                             vertical: 13.w),
//                                                         child: Row(
//                                                           mainAxisSize: MainAxisSize.max,
//                                                           children: [
//                                                             Expanded(
//                                                               child: InkWell(
//                                                                 onTap: () {context.pop();},
//                                                                 child: Center(
//                                                                   child: Text(
//                                                                     AppTexts.closeButtonText,
//                                                                     style: AppTextStyles
//                                                                         .nunito14w800.white9,
//                                                                   ),
//                                                                 ),
//                                                               ),
//                                                             ),
//                                                             Expanded(
//                                                               child: InkWell(
//                                                                 onTap: () {},
//                                                                 child: Center(
//                                                                   child: Text(
//                                                                     AppTexts
//                                                                         .filterApplyButtonText,
//                                                                     style: AppTextStyles
//                                                                         .nunito14w800.primary4,
//                                                                   ),
//                                                                 ),
//                                                               ),
//                                                             ),
//                                                           ],
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   ],
//                                                 ),
//                                               )
//                                             ],
//                                           );
//                                         });
//                                   },
//                                 child: Padding(
//                                   padding: EdgeInsets.symmetric(
//                                       horizontal: 10.w, vertical: 10.h),
//                                   child: SvgPicture.asset(
//                                     AppMedia.filterVector,
//                                     height: 24.h,
//                                     width: 24.w,
//                                   ),
//                                 ),
//                               ),
//                               SizedBox(
//                                 width: 12.w,
//                               ),
//                             ],
//                           ),
//
//                           /// upcoming List
//
//                           BlocBuilder<UpcomingAppointmentBloc, UpcomingAppointmentState>(
//                             builder: (context, state) {
//                               if (state is UpcomingAppointmentLoading) {
//                                 return  ListView.builder(
//                                     shrinkWrap: true,
//                                     physics: const NeverScrollableScrollPhysics(),
//                                     scrollDirection: Axis.vertical,
//                                     itemCount: 2,
//                                     itemBuilder: (context, index) {
//                                       return  Padding(
//                                         padding:  EdgeInsets.symmetric(vertical: 8.h,horizontal: 16.w),
//                                         child: Card(
//                                           color: AppColors.whiteNormalColour,
//                                           child: SizedBox(
//                                             width: context.width,
//                                             child: Padding(
//                                               padding:
//                                               EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
//                                               child: Column(
//                                                 children: [
//                                                   Row(
//                                                     children: [
//                                                       ShimmerEffect(width: 80.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                                       Expanded(
//                                                         child: ShimmerEffect(width: 150.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                                       ),
//                                                     ],
//                                                   ),
//                                                   SizedBox(
//                                                     height: 10.h,
//                                                   ),
//                                                   Row(
//                                                     children: [
//                                                       Container(
//                                                         height: 38.h,
//                                                         width: 38.w,
//                                                         decoration: BoxDecoration(
//                                                           color: AppColors.whiteNormalActiveColour,
//                                                           borderRadius: BorderRadius.circular(100.r),
//                                                         ),
//                                                         child: Center(
//                                                           child: ShimmerEffect(width: 20.w,height: 20.h,color: AppColors.whiteDarkActiveColour,radius: 20.r,),
//                                                         ),
//                                                       ),
//                                                       SizedBox(
//                                                         width: 10.w,
//                                                       ),
//                                                       Column(
//                                                         crossAxisAlignment: CrossAxisAlignment.start,
//                                                         children: [
//                                                           ShimmerEffect(width: 150.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                                           SizedBox(height: 5.h,),
//                                                           ShimmerEffect(width: 150.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                                         ],
//                                                       ),
//                                                     ],
//                                                   ),
//                                                   SizedBox(
//                                                     height: 10.h,
//                                                   ),
//                                                   Divider(),
//                                                   SizedBox(
//                                                     height: 10.h,
//                                                   ),
//                                                   Row(
//                                                     children: [
//                                                       ShimmerEffect(width: 80.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                                       Spacer(),
//                                                       ShimmerEffect(width: 80.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                                     ],
//                                                   ),
//                                                   SizedBox(
//                                                     height: 10.h,
//                                                   ),
//                                                   Row(
//                                                     children: [
//                                                       Container(
//                                                         height: 18.h,
//                                                         width: 18.w,
//                                                         decoration: BoxDecoration(
//                                                           color: AppColors.whiteNormalHoverColour,
//                                                           borderRadius: BorderRadius.circular(10.r),
//                                                         ),
//                                                       ),
//                                                       SizedBox(
//                                                         width: 10.w,
//                                                       ),
//                                                       ShimmerEffect(width: 50.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                                       Spacer(),
//                                                       ShimmerEffect(width: 110.w,height: 40.h,color: AppColors.whiteDarkActiveColour,radius: 50.r,),
//                                                     ],
//                                                   )
//                                                 ],
//                                               ),
//                                             ),
//                                           ),
//                                         ),
//                                       );
//                                     });
//                               } else if (state is UpcomingAppointmentSuccess) {
//                                 final appointments = state.appointments;
//                                 return Padding(
//                                   padding: EdgeInsets.symmetric(
//                                       horizontal: 16.w, vertical: 10.h),
//                                   child: ListView.builder(
//                                       shrinkWrap: true,
//                                       physics:
//                                           const NeverScrollableScrollPhysics(),
//                                       scrollDirection: Axis.vertical,
//                                       itemCount: appointments.length,
//                                       itemBuilder: (context, index) {
//                                         return UpComingAppointmentItem(
//                                           appointment: appointments[index],
//                                         );
//                                       }),
//                                 );
//                               } else if (state is UpcomingAppointmentError) {
//                                 return Center(child: Text(state.message));
//                               } else {
//                                 return Container();
//                               }
//                             },
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//
//                   /// Completed
//
//                   Padding(
//                     padding: EdgeInsets.symmetric(vertical: 20.h),
//                     child: SingleChildScrollView(
//                       child: Column(
//                         children: [
//                           /// Search
//
//                           Row(
//                             children: [
//                               SizedBox(
//                                 width: 16.w,
//                               ),
//                               Expanded(
//                                 child: TextFormField(
//                                   onChanged: (value) {},
//                                   decoration: InputDecoration(
//                                     filled: true,
//                                     fillColor: AppColors.primary1Colour,
//                                     hintText: AppTexts.sessionSearch,
//                                     hintStyle:
//                                         AppTextStyles.nunito14w400.white10,
//                                     contentPadding: EdgeInsets.symmetric(
//                                         vertical: 13.h, horizontal: 15.w),
//                                     border: OutlineInputBorder(
//                                       borderSide: BorderSide(
//                                           color:
//                                               AppColors.blackDarkActiveColour,
//                                           width: 1.w),
//                                       borderRadius: BorderRadius.circular(40.r),
//                                     ),
//                                     focusedBorder: OutlineInputBorder(
//                                       borderSide: BorderSide(
//                                           color: AppColors.primary6Colour,
//                                           width: 1.w),
//                                       borderRadius: BorderRadius.circular(40.r),
//                                     ),
//                                     prefixIcon: Icon(Icons.search,
//                                         color: AppColors.whiteDarkerColour),
//                                   ),
//                                 ),
//                               ),
//                               SizedBox(
//                                 width: 2.w,
//                               ),
//                               InkWell(
//                                 onTap: () {
//                                   showModalBottomSheet(
//                                       isScrollControlled: true,
//                                       showDragHandle: false,
//                                       backgroundColor: Colors.white,
//                                       context: context,
//                                       builder: (BuildContext context) {
//                                         return Wrap(
//                                           children: [
//                                             Padding(
//                                               padding: EdgeInsets.symmetric(vertical: 26.h),
//                                               child: Column(
//                                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                                 children: [
//                                                   Padding(
//                                                     padding: EdgeInsets.symmetric(
//                                                         horizontal: 16.w),
//                                                     child: Row(
//                                                       children: [
//                                                         InkWell(
//                                                             onTap: () {
//                                                               context.pop();
//                                                             },
//                                                             child: SvgPicture.asset(
//                                                                 AppMedia.icnBackDash,
//                                                                 height: 24.h,
//                                                                 width: 24.w)),
//                                                         SizedBox(
//                                                           width: 12.w,
//                                                         ),
//                                                         Text(
//                                                           AppTexts.filters,
//                                                           style: AppTextStyles
//                                                               .nunito16w800.primary9,
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   ),
//
//                                                   SizedBox(
//                                                     height: 43.h,
//                                                   ),
//
//                                                   /// Filter & Clear All
//                                                   Padding(
//                                                     padding: EdgeInsets.symmetric(
//                                                         horizontal: 16.w),
//                                                     child: Row(
//                                                       children: [
//                                                         Text(
//                                                           AppTexts.filters,
//                                                           style: AppTextStyles
//                                                               .nunito16w800.white10,
//                                                         ),
//                                                         Spacer(),
//                                                         InkWell(
//                                                           onTap: () {},
//                                                           child: Text(
//                                                             AppTexts.filterClearAllButtonText,
//                                                             style: AppTextStyles
//                                                                 .nunito12w800.error,
//                                                           ),
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   ),
//
//                                                   SizedBox(
//                                                     height: 15.h,
//                                                   ),
//
//                                                   /// Selectors & Options
//
//                                                   Padding(
//                                                     padding: EdgeInsets.symmetric(
//                                                         horizontal: 16.w),
//                                                     child: Row(
//                                                       crossAxisAlignment:
//                                                       CrossAxisAlignment.start,
//                                                       children: [
//                                                         Expanded(
//                                                           flex: 2,
//                                                           child: Container(
//                                                             height: context.height - 260.h,
//                                                             decoration: BoxDecoration(
//                                                                 color:
//                                                                 AppColors.primary1Colour),
//                                                             child: Column(
//                                                               mainAxisAlignment:
//                                                               MainAxisAlignment.start,
//                                                               crossAxisAlignment:
//                                                               CrossAxisAlignment.start,
//                                                               children: [
//                                                                 Container(
//                                                                   height: 40.h,
//                                                                   width: 150.w,
//                                                                   decoration: BoxDecoration(
//                                                                     color: AppColors
//                                                                         .primary1Colour,
//                                                                   ),
//                                                                   child: Center(
//                                                                       child: Text(
//                                                                         AppTexts.dateRange,
//                                                                         style: AppTextStyles
//                                                                             .nunito14w400.black10,
//                                                                       )),
//                                                                 ),
//                                                                 Divider(),
//                                                                 Container(
//                                                                   height: 40.h,
//                                                                   width: 150.w,
//                                                                   decoration: BoxDecoration(
//                                                                     color: AppColors
//                                                                         .primary1Colour,
//                                                                   ),
//                                                                   child: Center(
//                                                                       child: Text(
//                                                                         AppTexts.statusOfPayment,
//                                                                         style: AppTextStyles
//                                                                             .nunito14w400.black10,
//                                                                         textAlign:
//                                                                         TextAlign.center,
//                                                                       )),
//                                                                 ),
//                                                                 Divider(),
//                                                               ],
//                                                             ),
//                                                           ),
//                                                         ),
//                                                         SizedBox(
//                                                           width: 15.w,
//                                                         ),
//                                                         Expanded(
//                                                           flex: 3,
//                                                           child: Column(
//                                                             mainAxisAlignment:
//                                                             MainAxisAlignment.start,
//                                                             crossAxisAlignment:
//                                                             CrossAxisAlignment.start,
//                                                             children: [
//                                                               /// OneMonth
//                                                               Padding(
//                                                                 padding: EdgeInsets.symmetric(
//                                                                     vertical: 13.h),
//                                                                 child: Row(
//                                                                   children: [
//                                                                     Text(
//                                                                       AppTexts.last1Month,
//                                                                       style: AppTextStyles
//                                                                           .nunito10w400
//                                                                           .white9,
//                                                                     ),
//                                                                     Spacer(),
//                                                                     Container(
//                                                                       height: 18.54.h,
//                                                                       width: 18.54.h,
//                                                                       decoration: BoxDecoration(
//                                                                           borderRadius:
//                                                                           BorderRadius
//                                                                               .circular(
//                                                                               3.34.r),
//                                                                           border: Border.all(
//                                                                               color: AppColors
//                                                                                   .primary4Colour)),
//                                                                       child: Checkbox(
//                                                                         tristate: true,
//                                                                         value: isChecked,
//
//                                                                         activeColor: AppColors
//                                                                             .whiteLightColour,
//                                                                         // Color of the checkbox when checked
//                                                                         checkColor: AppColors
//                                                                             .primary4Colour,
//                                                                         // Color of the checkmark
//                                                                         onChanged:
//                                                                             (bool? value) {
//                                                                           setState(() {
//                                                                             isChecked =
//                                                                             value!;
//                                                                           });
//                                                                         },
//                                                                       ),
//                                                                     ),
//                                                                   ],
//                                                                 ),
//                                                               ),
//
//                                                               /// ThreeMonth
//                                                               Padding(
//                                                                 padding: EdgeInsets.symmetric(
//                                                                     vertical: 13.h),
//                                                                 child: Row(
//                                                                   children: [
//                                                                     Text(
//                                                                       AppTexts.last3Month,
//                                                                       style: AppTextStyles
//                                                                           .nunito10w400
//                                                                           .white9,
//                                                                     ),
//                                                                     Spacer(),
//                                                                     Container(
//                                                                       height: 18.54.h,
//                                                                       width: 18.54.h,
//                                                                       decoration: BoxDecoration(
//                                                                           borderRadius:
//                                                                           BorderRadius
//                                                                               .circular(
//                                                                               3.34.r),
//                                                                           border: Border.all(
//                                                                               color: AppColors
//                                                                                   .primary4Colour)),
//                                                                       child: Checkbox(
//                                                                         tristate: true,
//                                                                         value: isChecked,
//
//                                                                         activeColor: AppColors
//                                                                             .whiteLightColour,
//                                                                         // Color of the checkbox when checked
//                                                                         checkColor: AppColors
//                                                                             .primary4Colour,
//                                                                         // Color of the checkmark
//                                                                         onChanged:
//                                                                             (bool? value) {
//                                                                           setState(() {
//                                                                             isChecked =
//                                                                             value!;
//                                                                           });
//                                                                         },
//                                                                       ),
//                                                                     ),
//                                                                   ],
//                                                                 ),
//                                                               ),
//
//                                                               /// SixMonth
//                                                               Padding(
//                                                                 padding: EdgeInsets.symmetric(
//                                                                     vertical: 13.h),
//                                                                 child: Row(
//                                                                   children: [
//                                                                     Text(
//                                                                       AppTexts.last6Month,
//                                                                       style: AppTextStyles
//                                                                           .nunito10w400
//                                                                           .white9,
//                                                                     ),
//                                                                     Spacer(),
//                                                                     Container(
//                                                                       height: 18.54.h,
//                                                                       width: 18.54.h,
//                                                                       decoration: BoxDecoration(
//                                                                           borderRadius:
//                                                                           BorderRadius
//                                                                               .circular(
//                                                                               3.34.r),
//                                                                           border: Border.all(
//                                                                               color: AppColors
//                                                                                   .primary4Colour)),
//                                                                       child: Checkbox(
//                                                                         tristate: true,
//                                                                         value: isChecked,
//
//                                                                         activeColor: AppColors
//                                                                             .whiteLightColour,
//                                                                         // Color of the checkbox when checked
//                                                                         checkColor: AppColors
//                                                                             .primary4Colour,
//                                                                         // Color of the checkmark
//                                                                         onChanged:
//                                                                             (bool? value) {
//                                                                           setState(() {
//                                                                             isChecked =
//                                                                             value!;
//                                                                           });
//                                                                         },
//                                                                       ),
//                                                                     ),
//                                                                   ],
//                                                                 ),
//                                                               ),
//
//                                                               ///1year
//                                                               Padding(
//                                                                 padding: EdgeInsets.symmetric(
//                                                                     vertical: 13.h),
//                                                                 child: Row(
//                                                                   children: [
//                                                                     Text(
//                                                                       AppTexts.last1Year,
//                                                                       style: AppTextStyles
//                                                                           .nunito10w400
//                                                                           .white9,
//                                                                     ),
//                                                                     Spacer(),
//                                                                     Container(
//                                                                       height: 18.54.h,
//                                                                       width: 18.54.h,
//                                                                       decoration: BoxDecoration(
//                                                                           borderRadius:
//                                                                           BorderRadius
//                                                                               .circular(
//                                                                               3.34.r),
//                                                                           border: Border.all(
//                                                                               color: AppColors
//                                                                                   .primary4Colour)),
//                                                                       child: Checkbox(
//                                                                         tristate: true,
//                                                                         value: isChecked,
//
//                                                                         activeColor: AppColors
//                                                                             .whiteLightColour,
//                                                                         // Color of the checkbox when checked
//                                                                         checkColor: AppColors
//                                                                             .primary4Colour,
//                                                                         // Color of the checkmark
//                                                                         onChanged:
//                                                                             (bool? value) {
//                                                                           setState(() {
//                                                                             isChecked =
//                                                                             value!;
//                                                                           });
//                                                                         },
//                                                                       ),
//                                                                     ),
//                                                                   ],
//                                                                 ),
//                                                               ),
//                                                             ],
//                                                           ),
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   ),
//
//                                                   /// Filter Buttons.
//                                                   Container(
//                                                     decoration: BoxDecoration(
//                                                       color: AppColors.whiteLightColour,
//                                                       border: Border(
//                                                         top: BorderSide(
//                                                           color:
//                                                           AppColors.whiteDarkActiveColour,
//                                                           width: 0.5.w,
//                                                         ),
//                                                         bottom: BorderSide(
//                                                           color:
//                                                           AppColors.whiteDarkActiveColour,
//                                                           width: 0.5.w,
//                                                         ),
//                                                       ),
//                                                     ),
//                                                     child: Padding(
//                                                       padding: EdgeInsets.symmetric(
//                                                           vertical: 13.w),
//                                                       child: Row(
//                                                         mainAxisSize: MainAxisSize.max,
//                                                         children: [
//                                                           Expanded(
//                                                             child: InkWell(
//                                                               onTap: () {context.pop();},
//                                                               child: Center(
//                                                                 child: Text(
//                                                                   AppTexts.closeButtonText,
//                                                                   style: AppTextStyles
//                                                                       .nunito14w800.white9,
//                                                                 ),
//                                                               ),
//                                                             ),
//                                                           ),
//                                                           Expanded(
//                                                             child: InkWell(
//                                                               onTap: () {},
//                                                               child: Center(
//                                                                 child: Text(
//                                                                   AppTexts
//                                                                       .filterApplyButtonText,
//                                                                   style: AppTextStyles
//                                                                       .nunito14w800.primary4,
//                                                                 ),
//                                                               ),
//                                                             ),
//                                                           ),
//                                                         ],
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ],
//                                               ),
//                                             )
//                                           ],
//                                         );
//                                       });
//                                 },
//                                 child: Padding(
//                                   padding: EdgeInsets.symmetric(
//                                       horizontal: 10.w, vertical: 10.h),
//                                   child: SvgPicture.asset(
//                                     AppMedia.filterVector,
//                                     height: 24.h,
//                                     width: 24.w,
//                                   ),
//                                 ),
//                               ),
//                               SizedBox(
//                                 width: 12.w,
//                               ),
//                             ],
//                           ),
//
//                           /// Completed List
//
//                           BlocBuilder<CompletedAppointmentBloc, CompletedAppointmentState>(
//                             builder: (context, state) {
//                               if (state is CompletedAppointmentLoading) {
//                                 return ListView.builder(
//                                     shrinkWrap: true,
//                                     physics: const NeverScrollableScrollPhysics(),
//                                     scrollDirection: Axis.vertical,
//                                     itemCount: 2,
//                                     itemBuilder: (context, index) {
//                                       return  Padding(
//                                         padding:  EdgeInsets.symmetric(vertical: 8.h,horizontal: 16.w),
//                                         child: Card(
//                                           color: AppColors.whiteNormalColour,
//                                           child: SizedBox(
//                                             width: context.width,
//                                             child: Padding(
//                                               padding:
//                                               EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
//                                               child: Column(
//                                                 children: [
//                                                   Row(
//                                                     children: [
//                                                       ShimmerEffect(width: 80.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                                       Expanded(
//                                                         child: ShimmerEffect(width: 150.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                                       ),
//                                                     ],
//                                                   ),
//                                                   SizedBox(
//                                                     height: 10.h,
//                                                   ),
//                                                   Row(
//                                                     children: [
//                                                       Container(
//                                                         height: 38.h,
//                                                         width: 38.w,
//                                                         decoration: BoxDecoration(
//                                                           color: AppColors.whiteNormalActiveColour,
//                                                           borderRadius: BorderRadius.circular(100.r),
//                                                         ),
//                                                         child: Center(
//                                                           child: ShimmerEffect(width: 20.w,height: 20.h,color: AppColors.whiteDarkActiveColour,radius: 20.r,),
//                                                         ),
//                                                       ),
//                                                       SizedBox(
//                                                         width: 10.w,
//                                                       ),
//                                                       Column(
//                                                         crossAxisAlignment: CrossAxisAlignment.start,
//                                                         children: [
//                                                           ShimmerEffect(width: 150.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                                           SizedBox(height: 5.h,),
//                                                           ShimmerEffect(width: 150.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                                         ],
//                                                       ),
//                                                     ],
//                                                   ),
//                                                   SizedBox(
//                                                     height: 10.h,
//                                                   ),
//                                                   Divider(),
//                                                   SizedBox(
//                                                     height: 10.h,
//                                                   ),
//                                                   Row(
//                                                     children: [
//                                                       ShimmerEffect(width: 80.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                                       Spacer(),
//                                                       ShimmerEffect(width: 80.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                                     ],
//                                                   ),
//                                                   SizedBox(
//                                                     height: 10.h,
//                                                   ),
//                                                   Row(
//                                                     children: [
//                                                       Container(
//                                                         height: 18.h,
//                                                         width: 18.w,
//                                                         decoration: BoxDecoration(
//                                                           color: AppColors.whiteNormalHoverColour,
//                                                           borderRadius: BorderRadius.circular(10.r),
//                                                         ),
//                                                       ),
//                                                       SizedBox(
//                                                         width: 10.w,
//                                                       ),
//                                                       ShimmerEffect(width: 50.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                                       Spacer(),
//                                                       ShimmerEffect(width: 110.w,height: 40.h,color: AppColors.whiteDarkActiveColour,radius: 50.r,),
//                                                     ],
//                                                   )
//                                                 ],
//                                               ),
//                                             ),
//                                           ),
//                                         ),
//                                       );
//                                     });
//                               } else if (state is CompletedAppointmentSuccess) {
//                                 final appointments = state.appointments;
//                                 return Padding(
//                                   padding: EdgeInsets.symmetric(
//                                       horizontal: 16.w, vertical: 10.h),
//                                   child: ListView.builder(
//                                       shrinkWrap: true,
//                                       physics:
//                                           const NeverScrollableScrollPhysics(),
//                                       scrollDirection: Axis.vertical,
//                                       itemCount: appointments.length,
//                                       itemBuilder: (context, index) {
//                                         return CompletedAppointmentItem(
//                                           appointment: appointments[index],
//                                         );
//                                       }),
//                                 );
//                               } else if (state is CompletedAppointmentError) {
//                                 return Center(child: Text(state.message));
//                               } else {
//                                 return Container();
//                               }
//                             },
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//
//                   /// cancelled
//
//                   Padding(
//                     padding: EdgeInsets.symmetric(vertical: 20.h),
//                     child: SingleChildScrollView(
//                       child: Column(
//                         children: [
//                           /// Search
//
//                           Row(
//                             children: [
//                               SizedBox(
//                                 width: 16.w,
//                               ),
//                               Expanded(
//                                 child: TextFormField(
//                                   onChanged: (value) {},
//                                   decoration: InputDecoration(
//                                     filled: true,
//                                     fillColor: AppColors.primary1Colour,
//                                     hintText: AppTexts.sessionSearch,
//                                     hintStyle:
//                                         AppTextStyles.nunito14w400.white10,
//                                     contentPadding: EdgeInsets.symmetric(
//                                         vertical: 13.h, horizontal: 15.w),
//                                     border: OutlineInputBorder(
//                                       borderSide: BorderSide(
//                                           color:
//                                               AppColors.blackDarkActiveColour,
//                                           width: 1.w),
//                                       borderRadius: BorderRadius.circular(40.r),
//                                     ),
//                                     focusedBorder: OutlineInputBorder(
//                                       borderSide: BorderSide(
//                                           color: AppColors.primary6Colour,
//                                           width: 1.w),
//                                       borderRadius: BorderRadius.circular(40.r),
//                                     ),
//                                     prefixIcon: Icon(Icons.search,
//                                         color: AppColors.whiteDarkerColour),
//                                   ),
//                                 ),
//                               ),
//                               SizedBox(
//                                 width: 2.w,
//                               ),
//                               InkWell(
//                                 onTap: () {
//                                   showModalBottomSheet(
//                                       isScrollControlled: true,
//                                       showDragHandle: false,
//                                       backgroundColor: Colors.white,
//                                       context: context,
//                                       builder: (BuildContext context) {
//                                         return Wrap(
//                                           children: [
//                                             Padding(
//                                               padding: EdgeInsets.symmetric(vertical: 26.h),
//                                               child: Column(
//                                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                                 children: [
//                                                   Padding(
//                                                     padding: EdgeInsets.symmetric(
//                                                         horizontal: 16.w),
//                                                     child: Row(
//                                                       children: [
//                                                         InkWell(
//                                                             onTap: () {
//                                                               context.pop();
//                                                             },
//                                                             child: SvgPicture.asset(
//                                                                 AppMedia.icnBackDash,
//                                                                 height: 24.h,
//                                                                 width: 24.w)),
//                                                         SizedBox(
//                                                           width: 12.w,
//                                                         ),
//                                                         Text(
//                                                           AppTexts.filters,
//                                                           style: AppTextStyles
//                                                               .nunito16w800.primary9,
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   ),
//
//                                                   SizedBox(
//                                                     height: 43.h,
//                                                   ),
//
//                                                   /// Filter & Clear All
//                                                   Padding(
//                                                     padding: EdgeInsets.symmetric(
//                                                         horizontal: 16.w),
//                                                     child: Row(
//                                                       children: [
//                                                         Text(
//                                                           AppTexts.filters,
//                                                           style: AppTextStyles
//                                                               .nunito16w800.white10,
//                                                         ),
//                                                         Spacer(),
//                                                         InkWell(
//                                                           onTap: () {},
//                                                           child: Text(
//                                                             AppTexts.filterClearAllButtonText,
//                                                             style: AppTextStyles
//                                                                 .nunito12w800.error,
//                                                           ),
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   ),
//
//                                                   SizedBox(
//                                                     height: 15.h,
//                                                   ),
//
//                                                   /// Selectors & Options
//
//                                                   Padding(
//                                                     padding: EdgeInsets.symmetric(
//                                                         horizontal: 16.w),
//                                                     child: Row(
//                                                       crossAxisAlignment:
//                                                       CrossAxisAlignment.start,
//                                                       children: [
//                                                         Expanded(
//                                                           flex: 2,
//                                                           child: Container(
//                                                             height: context.height - 260.h,
//                                                             decoration: BoxDecoration(
//                                                                 color:
//                                                                 AppColors.primary1Colour),
//                                                             child: Column(
//                                                               mainAxisAlignment:
//                                                               MainAxisAlignment.start,
//                                                               crossAxisAlignment:
//                                                               CrossAxisAlignment.start,
//                                                               children: [
//                                                                 Container(
//                                                                   height: 40.h,
//                                                                   width: 150.w,
//                                                                   decoration: BoxDecoration(
//                                                                     color: AppColors
//                                                                         .primary1Colour,
//                                                                   ),
//                                                                   child: Center(
//                                                                       child: Text(
//                                                                         AppTexts.dateRange,
//                                                                         style: AppTextStyles
//                                                                             .nunito14w400.black10,
//                                                                       )),
//                                                                 ),
//                                                                 Divider(),
//                                                                 Container(
//                                                                   height: 40.h,
//                                                                   width: 150.w,
//                                                                   decoration: BoxDecoration(
//                                                                     color: AppColors
//                                                                         .primary1Colour,
//                                                                   ),
//                                                                   child: Center(
//                                                                       child: Text(
//                                                                         AppTexts.statusOfPayment,
//                                                                         style: AppTextStyles
//                                                                             .nunito14w400.black10,
//                                                                         textAlign:
//                                                                         TextAlign.center,
//                                                                       )),
//                                                                 ),
//                                                                 Divider(),
//                                                               ],
//                                                             ),
//                                                           ),
//                                                         ),
//                                                         SizedBox(
//                                                           width: 15.w,
//                                                         ),
//                                                         Expanded(
//                                                           flex: 3,
//                                                           child: Column(
//                                                             mainAxisAlignment:
//                                                             MainAxisAlignment.start,
//                                                             crossAxisAlignment:
//                                                             CrossAxisAlignment.start,
//                                                             children: [
//                                                               /// OneMonth
//                                                               Padding(
//                                                                 padding: EdgeInsets.symmetric(
//                                                                     vertical: 13.h),
//                                                                 child: Row(
//                                                                   children: [
//                                                                     Text(
//                                                                       AppTexts.last1Month,
//                                                                       style: AppTextStyles
//                                                                           .nunito10w400
//                                                                           .white9,
//                                                                     ),
//                                                                     Spacer(),
//                                                                     Container(
//                                                                       height: 18.54.h,
//                                                                       width: 18.54.h,
//                                                                       decoration: BoxDecoration(
//                                                                           borderRadius:
//                                                                           BorderRadius
//                                                                               .circular(
//                                                                               3.34.r),
//                                                                           border: Border.all(
//                                                                               color: AppColors
//                                                                                   .primary4Colour)),
//                                                                       child: Checkbox(
//                                                                         tristate: true,
//                                                                         value: isChecked,
//
//                                                                         activeColor: AppColors
//                                                                             .whiteLightColour,
//                                                                         // Color of the checkbox when checked
//                                                                         checkColor: AppColors
//                                                                             .primary4Colour,
//                                                                         // Color of the checkmark
//                                                                         onChanged:
//                                                                             (bool? value) {
//                                                                           setState(() {
//                                                                             isChecked =
//                                                                             value!;
//                                                                           });
//                                                                         },
//                                                                       ),
//                                                                     ),
//                                                                   ],
//                                                                 ),
//                                                               ),
//
//                                                               /// ThreeMonth
//                                                               Padding(
//                                                                 padding: EdgeInsets.symmetric(
//                                                                     vertical: 13.h),
//                                                                 child: Row(
//                                                                   children: [
//                                                                     Text(
//                                                                       AppTexts.last3Month,
//                                                                       style: AppTextStyles
//                                                                           .nunito10w400
//                                                                           .white9,
//                                                                     ),
//                                                                     Spacer(),
//                                                                     Container(
//                                                                       height: 18.54.h,
//                                                                       width: 18.54.h,
//                                                                       decoration: BoxDecoration(
//                                                                           borderRadius:
//                                                                           BorderRadius
//                                                                               .circular(
//                                                                               3.34.r),
//                                                                           border: Border.all(
//                                                                               color: AppColors
//                                                                                   .primary4Colour)),
//                                                                       child: Checkbox(
//                                                                         tristate: true,
//                                                                         value: isChecked,
//
//                                                                         activeColor: AppColors
//                                                                             .whiteLightColour,
//                                                                         // Color of the checkbox when checked
//                                                                         checkColor: AppColors
//                                                                             .primary4Colour,
//                                                                         // Color of the checkmark
//                                                                         onChanged:
//                                                                             (bool? value) {
//                                                                           setState(() {
//                                                                             isChecked =
//                                                                             value!;
//                                                                           });
//                                                                         },
//                                                                       ),
//                                                                     ),
//                                                                   ],
//                                                                 ),
//                                                               ),
//
//                                                               /// SixMonth
//                                                               Padding(
//                                                                 padding: EdgeInsets.symmetric(
//                                                                     vertical: 13.h),
//                                                                 child: Row(
//                                                                   children: [
//                                                                     Text(
//                                                                       AppTexts.last6Month,
//                                                                       style: AppTextStyles
//                                                                           .nunito10w400
//                                                                           .white9,
//                                                                     ),
//                                                                     Spacer(),
//                                                                     Container(
//                                                                       height: 18.54.h,
//                                                                       width: 18.54.h,
//                                                                       decoration: BoxDecoration(
//                                                                           borderRadius:
//                                                                           BorderRadius
//                                                                               .circular(
//                                                                               3.34.r),
//                                                                           border: Border.all(
//                                                                               color: AppColors
//                                                                                   .primary4Colour)),
//                                                                       child: Checkbox(
//                                                                         tristate: true,
//                                                                         value: isChecked,
//
//                                                                         activeColor: AppColors
//                                                                             .whiteLightColour,
//                                                                         // Color of the checkbox when checked
//                                                                         checkColor: AppColors
//                                                                             .primary4Colour,
//                                                                         // Color of the checkmark
//                                                                         onChanged:
//                                                                             (bool? value) {
//                                                                           setState(() {
//                                                                             isChecked =
//                                                                             value!;
//                                                                           });
//                                                                         },
//                                                                       ),
//                                                                     ),
//                                                                   ],
//                                                                 ),
//                                                               ),
//
//                                                               ///1year
//                                                               Padding(
//                                                                 padding: EdgeInsets.symmetric(
//                                                                     vertical: 13.h),
//                                                                 child: Row(
//                                                                   children: [
//                                                                     Text(
//                                                                       AppTexts.last1Year,
//                                                                       style: AppTextStyles
//                                                                           .nunito10w400
//                                                                           .white9,
//                                                                     ),
//                                                                     Spacer(),
//                                                                     Container(
//                                                                       height: 18.54.h,
//                                                                       width: 18.54.h,
//                                                                       decoration: BoxDecoration(
//                                                                           borderRadius:
//                                                                           BorderRadius
//                                                                               .circular(
//                                                                               3.34.r),
//                                                                           border: Border.all(
//                                                                               color: AppColors
//                                                                                   .primary4Colour)),
//                                                                       child: Checkbox(
//                                                                         tristate: true,
//                                                                         value: isChecked,
//
//                                                                         activeColor: AppColors
//                                                                             .whiteLightColour,
//                                                                         // Color of the checkbox when checked
//                                                                         checkColor: AppColors
//                                                                             .primary4Colour,
//                                                                         // Color of the checkmark
//                                                                         onChanged:
//                                                                             (bool? value) {
//                                                                           setState(() {
//                                                                             isChecked =
//                                                                             value!;
//                                                                           });
//                                                                         },
//                                                                       ),
//                                                                     ),
//                                                                   ],
//                                                                 ),
//                                                               ),
//                                                             ],
//                                                           ),
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   ),
//
//                                                   /// Filter Buttons.
//                                                   Container(
//                                                     decoration: BoxDecoration(
//                                                       color: AppColors.whiteLightColour,
//                                                       border: Border(
//                                                         top: BorderSide(
//                                                           color:
//                                                           AppColors.whiteDarkActiveColour,
//                                                           width: 0.5.w,
//                                                         ),
//                                                         bottom: BorderSide(
//                                                           color:
//                                                           AppColors.whiteDarkActiveColour,
//                                                           width: 0.5.w,
//                                                         ),
//                                                       ),
//                                                     ),
//                                                     child: Padding(
//                                                       padding: EdgeInsets.symmetric(
//                                                           vertical: 13.w),
//                                                       child: Row(
//                                                         mainAxisSize: MainAxisSize.max,
//                                                         children: [
//                                                           Expanded(
//                                                             child: InkWell(
//                                                               onTap: () {context.pop();},
//                                                               child: Center(
//                                                                 child: Text(
//                                                                   AppTexts.closeButtonText,
//                                                                   style: AppTextStyles
//                                                                       .nunito14w800.white9,
//                                                                 ),
//                                                               ),
//                                                             ),
//                                                           ),
//                                                           Expanded(
//                                                             child: InkWell(
//                                                               onTap: () {},
//                                                               child: Center(
//                                                                 child: Text(
//                                                                   AppTexts
//                                                                       .filterApplyButtonText,
//                                                                   style: AppTextStyles
//                                                                       .nunito14w800.primary4,
//                                                                 ),
//                                                               ),
//                                                             ),
//                                                           ),
//                                                         ],
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 ],
//                                               ),
//                                             )
//                                           ],
//                                         );
//                                       });
//                                 },
//                                 child: Padding(
//                                   padding: EdgeInsets.symmetric(
//                                       horizontal: 10.w, vertical: 10.h),
//                                   child: SvgPicture.asset(
//                                     AppMedia.filterVector,
//                                     height: 24.h,
//                                     width: 24.w,
//                                   ),
//                                 ),
//                               ),
//                               SizedBox(
//                                 width: 12.w,
//                               ),
//                             ],
//                           ),
//
//                           /// Cancelled List
//
//                           BlocBuilder<CancelledAppointmentBloc, CancelledAppointmentState>(
//                             builder: (context, state) {
//                               if (state is CancelledAppointmentLoading) {
//                                 return  ListView.builder(
//                                     shrinkWrap: true,
//                                     physics: const NeverScrollableScrollPhysics(),
//                                     scrollDirection: Axis.vertical,
//                                     itemCount: 2,
//                                     itemBuilder: (context, index) {
//                                       return  Padding(
//                                         padding:  EdgeInsets.symmetric(vertical: 8.h,horizontal: 16.w),
//                                         child: Card(
//                                           color: AppColors.whiteNormalColour,
//                                           child: SizedBox(
//                                             width: context.width,
//                                             child: Padding(
//                                               padding:
//                                               EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
//                                               child: Column(
//                                                 children: [
//                                                   Row(
//                                                     children: [
//                                                       ShimmerEffect(width: 80.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                                       Expanded(
//                                                         child: ShimmerEffect(width: 150.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                                       ),
//                                                     ],
//                                                   ),
//                                                   SizedBox(
//                                                     height: 10.h,
//                                                   ),
//                                                   Row(
//                                                     children: [
//                                                       Container(
//                                                         height: 38.h,
//                                                         width: 38.w,
//                                                         decoration: BoxDecoration(
//                                                           color: AppColors.whiteNormalActiveColour,
//                                                           borderRadius: BorderRadius.circular(100.r),
//                                                         ),
//                                                         child: Center(
//                                                           child: ShimmerEffect(width: 20.w,height: 20.h,color: AppColors.whiteDarkActiveColour,radius: 20.r,),
//                                                         ),
//                                                       ),
//                                                       SizedBox(
//                                                         width: 10.w,
//                                                       ),
//                                                       Column(
//                                                         crossAxisAlignment: CrossAxisAlignment.start,
//                                                         children: [
//                                                           ShimmerEffect(width: 150.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                                           SizedBox(height: 5.h,),
//                                                           ShimmerEffect(width: 150.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                                         ],
//                                                       ),
//                                                     ],
//                                                   ),
//                                                   SizedBox(
//                                                     height: 10.h,
//                                                   ),
//                                                   Divider(),
//                                                   SizedBox(
//                                                     height: 10.h,
//                                                   ),
//                                                   Row(
//                                                     children: [
//                                                       ShimmerEffect(width: 80.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                                       Spacer(),
//                                                       ShimmerEffect(width: 80.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                                     ],
//                                                   ),
//                                                   SizedBox(
//                                                     height: 10.h,
//                                                   ),
//                                                   Row(
//                                                     children: [
//
//                                                       ShimmerEffect(width: 110.w,height: 40.h,color: AppColors.whiteDarkActiveColour,radius: 50.r,),
//                                                       Spacer(),
//                                                       ShimmerEffect(width: 110.w,height: 40.h,color: AppColors.whiteDarkActiveColour,radius: 50.r,),
//                                                     ],
//                                                   )
//                                                 ],
//                                               ),
//                                             ),
//                                           ),
//                                         ),
//                                       );
//                                     });
//                               } else if (state is CancelledAppointmentSuccess) {
//                                 final appointments = state.appointments;
//                                 return Padding(
//                                   padding: EdgeInsets.symmetric(
//                                       horizontal: 16.w, vertical: 10.h),
//                                   child: ListView.builder(
//                                       shrinkWrap: true,
//                                       physics: const NeverScrollableScrollPhysics(),
//                                       scrollDirection: Axis.vertical,
//                                       itemCount: appointments.length,
//                                       itemBuilder: (context, index) {
//                                         return CancelledAppointmentItem(
//                                           appointment: appointments[index],
//                                         );
//                                       }),
//                                 );
//                               } else if (state is CancelledAppointmentError) {
//                                 return Center(child: Text(state.message));
//                               } else {
//                                 return Container();
//                               }
//                             },
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


/*import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:therapist/core/extentions/context_extensions.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';

import '../../../../core/common/app/cache_helper.dart';
import '../../../../core/common/widgets/shimmer_effect.dart';
import '../../../../core/constants/media_constants.dart';
import '../../../../core/constants/texts_constants.dart';
import '../../../../core/services/injection/injectiontion_container.dart';
import '../../../../core/styles/app_colors.dart';
import '../../../../core/styles/app_text_styles.dart';
import '../../../Home/presentation/widgets/up_coming_appointment_item.dart';
import '../manager/cancelled_appointment/cancelled_appointment_bloc.dart';
import '../manager/completed_appointment/completed_appointment_bloc.dart';
import '../manager/upcoming_appointment/upcoming_appointment_bloc.dart';
import 'cancelled_appointment_item.dart';
import 'completed_appointment_item.dart';

class MyAppointmentsPage extends StatefulWidget {
  const MyAppointmentsPage({
    super.key,
  });

  @override
  State<MyAppointmentsPage> createState() => _MyAppointmentsPageState();
}

class _MyAppointmentsPageState extends State<MyAppointmentsPage> {
  final cacheHelper = sl<CacheHelper>();
  late final String? therapistId;
  late final String? token;

  @override
  void initState() {
    token = cacheHelper.getAccessToken();
    therapistId = cacheHelper.getTherapistId();

    context.read<UpcomingAppointmentBloc>().add(GetUpcomingAppointmentEvent(
        token: token!, therapistId: therapistId ?? ""));

    context.read<CompletedAppointmentBloc>().add(GetCompletedAppointmentEvent(
        token: token!, therapistId: therapistId ?? ""));

    context.read<CancelledAppointmentBloc>().add(GetCancelledAppointmentEvent(
        token: token!, therapistId: therapistId ?? ""));

    super.initState();
  }

  bool isChecked = true;

  // Reusable widget for empty/error states
  Widget _buildEmptyState(String message) {
    return Center(
      heightFactor: 2.5, // Adjust vertical positioning
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            AppMedia.icnNoData, // Make sure you have this asset in your project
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
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: DefaultTabController(
        length: 3,
        child: Column(
          children: [
            TabBar(
              indicatorColor: AppColors.blackDarkColour,
              indicatorWeight: 1.h,
              labelColor: AppColors.blackDarkColour,
              unselectedLabelColor: AppColors.whiteDarkActiveColour,
              dividerColor: Colors.transparent,
              tabs: const [
                Tab(text: AppTexts.sessionUpcomingTab),
                Tab(text: AppTexts.sessionCompletedTab),
                Tab(text: AppTexts.sessionCancelledTab),
              ],
            ),
            Container(
              color: AppColors.whiteLightColour,
              height: context.height,
              child: TabBarView(
                children: [
                  /// Upcoming
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 20.h),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          /// Search and Filter Row (Existing Code)
                          Row(
                            children: [
                              SizedBox(width: 16.w),
                              Expanded(
                                child: TextFormField(
                                  // ... your TextFormField properties
                                ),
                              ),
                              SizedBox(width: 2.w),
                              InkWell(
                                  onTap: () {
                                    // ... your showModalBottomSheet logic
                                  },
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 10.w, vertical: 10.h),
                                    child: SvgPicture.asset(
                                      AppMedia.filterVector,
                                      height: 24.h,
                                      width: 24.w,
                                    ),
                                  )),
                              SizedBox(width: 12.w),
                            ],
                          ),
                          /// upcoming List
                          BlocBuilder<UpcomingAppointmentBloc,
                              UpcomingAppointmentState>(
                            builder: (context, state) {
                              if (state is UpcomingAppointmentLoading) {
                                return ListView.builder(
                                  // Your existing shimmer loading widget
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: 2,
                                  itemBuilder: (context, index) {
                                    return Padding(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 8.h, horizontal: 16.w),
                                      child: Card(
                                        color: AppColors.whiteNormalColour,
                                        child: SizedBox(
                                          width: context.width,
                                          child: Padding(
                                            padding:
                                            EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                                            child: Column(
                                              children: [
                                                Row(
                                                  children: [
                                                    ShimmerEffect(width: 80.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
                                                    Expanded(
                                                      child: ShimmerEffect(width: 150.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(
                                                  height: 10.h,
                                                ),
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
                                                        child: ShimmerEffect(width: 20.w,height: 20.h,color: AppColors.whiteDarkActiveColour,radius: 20.r,),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: 10.w,
                                                    ),
                                                    Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        ShimmerEffect(width: 150.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
                                                        SizedBox(height: 5.h,),
                                                        ShimmerEffect(width: 150.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(
                                                  height: 10.h,
                                                ),
                                                Divider(),
                                                SizedBox(
                                                  height: 10.h,
                                                ),
                                                Row(
                                                  children: [
                                                    ShimmerEffect(width: 80.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
                                                    Spacer(),
                                                    ShimmerEffect(width: 80.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
                                                  ],
                                                ),
                                                SizedBox(
                                                  height: 10.h,
                                                ),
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
                                                    SizedBox(
                                                      width: 10.w,
                                                    ),
                                                    ShimmerEffect(width: 50.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
                                                    Spacer(),
                                                    ShimmerEffect(width: 110.w,height: 40.h,color: AppColors.whiteDarkActiveColour,radius: 50.r,),
                                                  ],
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                );
                              } else if (state is UpcomingAppointmentSuccess) {
                                final appointments = state.appointments;
                                if (appointments.isEmpty) {
                                  return _buildEmptyState(
                                      "No Upcoming Appointments Found!");
                                }
                                return Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 16.w, vertical: 10.h),
                                  child: ListView.builder(
                                      shrinkWrap: true,
                                      physics:
                                      const NeverScrollableScrollPhysics(),
                                      itemCount: appointments.length,
                                      itemBuilder: (context, index) {
                                        return UpComingAppointmentItem(
                                          appointment: appointments[index],
                                        );
                                      }),
                                );
                              } else if (state is UpcomingAppointmentError) {
                                return _buildEmptyState(
                                    "No Upcoming Appointments Found!");
                              } else {
                                return Container();
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ),

                  /// Completed
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 20.h),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          /// Search and Filter Row (Existing Code)
                          Row(
                            // ... your search and filter widgets ...
                          ),
                          /// Completed List
                          BlocBuilder<CompletedAppointmentBloc,
                              CompletedAppointmentState>(
                            builder: (context, state) {
                              if (state is CompletedAppointmentLoading) {
                                return ListView.builder(
                                  // Your existing shimmer loading widget
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: 2,
                                  itemBuilder: (context, index) {
                                    return Padding(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 8.h, horizontal: 16.w),
                                      child: Card(
                                        color: AppColors.whiteNormalColour,
                                        child: SizedBox(
                                          width: context.width,
                                          child: Padding(
                                            padding:
                                            EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                                            child: Column(
                                              children: [
                                                Row(
                                                  children: [
                                                    ShimmerEffect(width: 80.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
                                                    Expanded(
                                                      child: ShimmerEffect(width: 150.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(
                                                  height: 10.h,
                                                ),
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
                                                        child: ShimmerEffect(width: 20.w,height: 20.h,color: AppColors.whiteDarkActiveColour,radius: 20.r,),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: 10.w,
                                                    ),
                                                    Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        ShimmerEffect(width: 150.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
                                                        SizedBox(height: 5.h,),
                                                        ShimmerEffect(width: 150.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(
                                                  height: 10.h,
                                                ),
                                                Divider(),
                                                SizedBox(
                                                  height: 10.h,
                                                ),
                                                Row(
                                                  children: [
                                                    ShimmerEffect(width: 80.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
                                                    Spacer(),
                                                    ShimmerEffect(width: 80.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
                                                  ],
                                                ),
                                                SizedBox(
                                                  height: 10.h,
                                                ),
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
                                                    SizedBox(
                                                      width: 10.w,
                                                    ),
                                                    ShimmerEffect(width: 50.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
                                                    Spacer(),
                                                    ShimmerEffect(width: 110.w,height: 40.h,color: AppColors.whiteDarkActiveColour,radius: 50.r,),
                                                  ],
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                );
                              } else if (state
                              is CompletedAppointmentSuccess) {
                                final appointments = state.appointments;
                                if (appointments.isEmpty) {
                                  return _buildEmptyState(
                                      "No Completed Appointments Found!");
                                }
                                return Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 16.w, vertical: 10.h),
                                  child: ListView.builder(
                                      shrinkWrap: true,
                                      physics:
                                      const NeverScrollableScrollPhysics(),
                                      itemCount: appointments.length,
                                      itemBuilder: (context, index) {
                                        return CompletedAppointmentItem(
                                          appointment: appointments[index],
                                        );
                                      }),
                                );
                              } else if (state is CompletedAppointmentError) {
                                return _buildEmptyState(
                                    "No Completed Appointments Found!");
                              } else {
                                return Container();
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ),

                  /// cancelled
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 20.h),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          /// Search and Filter Row (Existing Code)
                          Row(
                            // ... your search and filter widgets ...
                          ),
                          /// Cancelled List
                          BlocBuilder<CancelledAppointmentBloc,
                              CancelledAppointmentState>(
                            builder: (context, state) {
                              if (state is CancelledAppointmentLoading) {
                                return ListView.builder(
                                  // Your existing shimmer loading widget
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: 2,
                                  itemBuilder: (context, index) {
                                    return Padding(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 8.h, horizontal: 16.w),
                                      child: Card(
                                        color: AppColors.whiteNormalColour,
                                        child: SizedBox(
                                          width: context.width,
                                          child: Padding(
                                            padding:
                                            EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                                            child: Column(
                                              children: [
                                                Row(
                                                  children: [
                                                    ShimmerEffect(width: 80.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
                                                    Expanded(
                                                      child: ShimmerEffect(width: 150.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(
                                                  height: 10.h,
                                                ),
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
                                                        child: ShimmerEffect(width: 20.w,height: 20.h,color: AppColors.whiteDarkActiveColour,radius: 20.r,),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: 10.w,
                                                    ),
                                                    Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        ShimmerEffect(width: 150.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
                                                        SizedBox(height: 5.h,),
                                                        ShimmerEffect(width: 150.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(
                                                  height: 10.h,
                                                ),
                                                Divider(),
                                                SizedBox(
                                                  height: 10.h,
                                                ),
                                                Row(
                                                  children: [
                                                    ShimmerEffect(width: 80.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
                                                    Spacer(),
                                                    ShimmerEffect(width: 80.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
                                                  ],
                                                ),
                                                SizedBox(
                                                  height: 10.h,
                                                ),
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
                                                    SizedBox(
                                                      width: 10.w,
                                                    ),
                                                    ShimmerEffect(width: 50.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
                                                    Spacer(),
                                                    ShimmerEffect(width: 110.w,height: 40.h,color: AppColors.whiteDarkActiveColour,radius: 50.r,),
                                                  ],
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                );
                              } else if (state
                              is CancelledAppointmentSuccess) {
                                final appointments = state.appointments;
                                if (appointments.isEmpty) {
                                  return _buildEmptyState(
                                      "No Cancelled Appointments Found!");
                                }
                                return Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 16.w, vertical: 10.h),
                                  child: ListView.builder(
                                      shrinkWrap: true,
                                      physics:
                                      const NeverScrollableScrollPhysics(),
                                      itemCount: appointments.length,
                                      itemBuilder: (context, index) {
                                        return CancelledAppointmentItem(
                                          appointment: appointments[index],
                                        );
                                      }),
                                );
                              } else if (state is CancelledAppointmentError) {
                                return _buildEmptyState(
                                    "No Cancelled Appointments Found!");
                              } else {
                                return Container();
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}*/



import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:therapist/core/extentions/context_extensions.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';

import '../../../../core/common/app/cache_helper.dart';
import '../../../../core/common/widgets/shimmer_effect.dart';
import '../../../../core/constants/media_constants.dart';
import '../../../../core/constants/texts_constants.dart';
import '../../../../core/services/injection/injectiontion_container.dart';
import '../../../../core/styles/app_colors.dart';
import '../../../../core/styles/app_text_styles.dart';
import '../../../Home/presentation/widgets/up_coming_appointment_item.dart';
import '../manager/cancelled_appointment/cancelled_appointment_bloc.dart';
import '../manager/completed_appointment/completed_appointment_bloc.dart';
import '../manager/upcoming_appointment/upcoming_appointment_bloc.dart';
import 'cancelled_appointment_item.dart';
import 'completed_appointment_item.dart';

class MyAppointmentsPage extends StatefulWidget {
  const MyAppointmentsPage({
    super.key,
  });

  @override
  State<MyAppointmentsPage> createState() => _MyAppointmentsPageState();
}

class _MyAppointmentsPageState extends State<MyAppointmentsPage> {
  final cacheHelper = sl<CacheHelper>();
  late final String? therapistId;
  late final String? token;

  @override
  void initState() {
    token = cacheHelper.getAccessToken();
    therapistId = cacheHelper.getTherapistId();

    context.read<UpcomingAppointmentBloc>().add(GetUpcomingAppointmentEvent(
        token: token!, therapistId: therapistId ?? ""));

    context.read<CompletedAppointmentBloc>().add(GetCompletedAppointmentEvent(
        token: token!, therapistId: therapistId ?? ""));

    context.read<CancelledAppointmentBloc>().add(GetCancelledAppointmentEvent(
        token: token!, therapistId: therapistId ?? ""));

    super.initState();
  }

  bool isChecked = true;

  // Reusable widget for empty/error states
  Widget _buildEmptyState(String message) {
    return Center(
      heightFactor: 2.5,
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
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: DefaultTabController(
        length: 3,
        child: Column(
          children: [
            TabBar(
              indicatorColor: AppColors.blackDarkColour,
              indicatorWeight: 1.h,
              labelColor: AppColors.blackDarkColour,
              unselectedLabelColor: AppColors.whiteDarkActiveColour,
              dividerColor: Colors.transparent,
              tabs: const [
                Tab(text: AppTexts.sessionUpcomingTab),
                Tab(text: AppTexts.sessionCompletedTab),
                Tab(text: AppTexts.sessionCancelledTab),
              ],
            ),
            Container(
              color: AppColors.whiteLightColour,
              height: context.height,
              child: TabBarView(
                children: [
                  /// Upcoming
                  _buildTabContent(
                    searchAndFilterRow: _buildSearchAndFilterRow(),
                    blocBuilder:
                    BlocBuilder<UpcomingAppointmentBloc, UpcomingAppointmentState>(
                      builder: (context, state) {
                        if (state is UpcomingAppointmentLoading) {
                          return _buildShimmerList();
                        } else if (state is UpcomingAppointmentSuccess) {
                          if (state.appointments.isEmpty) {
                            return _buildEmptyState("No Upcoming Appointments Found!");
                          }
                          return _buildAppointmentList(
                            state.appointments
                                .map((app) => UpComingAppointmentItem(appointment: app))
                                .toList(),
                          );
                        } else if (state is UpcomingAppointmentError) {
                          return _buildEmptyState("No Upcoming Appointments Found!");
                        } else {
                          return Container();
                        }
                      },
                    ),
                  ),

                  /// Completed
                  _buildTabContent(
                    searchAndFilterRow: _buildSearchAndFilterRow(),
                    blocBuilder: BlocBuilder<CompletedAppointmentBloc,
                        CompletedAppointmentState>(
                      builder: (context, state) {
                        if (state is CompletedAppointmentLoading) {
                          return _buildShimmerList();
                        } else if (state is CompletedAppointmentSuccess) {
                          if (state.appointments.isEmpty) {
                            return _buildEmptyState("No Completed Appointments Found!");
                          }
                          return _buildAppointmentList(
                            state.appointments
                                .map((app) => CompletedAppointmentItem(appointment: app))
                                .toList(),
                          );
                        } else if (state is CompletedAppointmentError) {
                          return _buildEmptyState("No Completed Appointments Found!");
                        } else {
                          return Container();
                        }
                      },
                    ),
                  ),

                  /// cancelled
                  _buildTabContent(
                    searchAndFilterRow: _buildSearchAndFilterRow(),
                    blocBuilder: BlocBuilder<CancelledAppointmentBloc,
                        CancelledAppointmentState>(
                      builder: (context, state) {
                        if (state is CancelledAppointmentLoading) {
                          return _buildShimmerList();
                        } else if (state is CancelledAppointmentSuccess) {
                          if (state.appointments.isEmpty) {
                            return _buildEmptyState("No Cancelled Appointments Found!");
                          }
                          return _buildAppointmentList(
                            state.appointments
                                .map((app) => CancelledAppointmentItem(appointment: app))
                                .toList(),
                          );
                        } else if (state is CancelledAppointmentError) {
                          return _buildEmptyState("No Cancelled Appointments Found!");
                        } else {
                          return Container();
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper method to build the structure for each tab
  Widget _buildTabContent({
    required Widget searchAndFilterRow,
    required Widget blocBuilder,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 20.h),
      child: SingleChildScrollView(
        child: Column(
          children: [
            searchAndFilterRow,
            blocBuilder,
          ],
        ),
      ),
    );
  }

  // Helper for the appointment list view
  Widget _buildAppointmentList(List<Widget> items) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      child: ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: items.length,
        itemBuilder: (context, index) => items[index],
      ),
    );
  }

  // Your full shimmer list, restored
  Widget _buildShimmerList() {
    return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        scrollDirection: Axis.vertical,
        itemCount: 2,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
            child: Card(
              color: AppColors.whiteNormalColour,
              child: SizedBox(
                width: context.width,
                child: Padding(
                  padding:
                  EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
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
  }

  // Your search and filter row
  Widget _buildSearchAndFilterRow() {
    return Row(
      children: [
        SizedBox(width: 16.w),
        Expanded(
          child: TextFormField(
            onChanged: (value) {},
            decoration: InputDecoration(
              filled: true,
              fillColor: AppColors.primary1Colour,
              hintText: AppTexts.sessionSearch,
              hintStyle: AppTextStyles.nunito14w400.white10,
              contentPadding:
              EdgeInsets.symmetric(vertical: 13.h, horizontal: 15.w),
              border: OutlineInputBorder(
                borderSide: BorderSide(
                    color: AppColors.blackDarkActiveColour, width: 1.w),
                borderRadius: BorderRadius.circular(40.r),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide:
                BorderSide(color: AppColors.primary6Colour, width: 1.w),
                borderRadius: BorderRadius.circular(40.r),
              ),
              prefixIcon:
              Icon(Icons.search, color: AppColors.whiteDarkerColour),
            ),
          ),
        ),
        SizedBox(width: 2.w),
        InkWell(
          onTap: () {
            showModalBottomSheet(
                isScrollControlled: true,
                showDragHandle: false,
                backgroundColor: Colors.white,
                context: context,
                builder: (BuildContext context) {
                  return Wrap(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 26.h),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16.w),
                              child: Row(
                                children: [
                                  InkWell(
                                      onTap: () {
                                        context.pop();
                                      },
                                      child: SvgPicture.asset(
                                          AppMedia.icnBackDash,
                                          height: 24.h,
                                          width: 24.w)),
                                  SizedBox(width: 12.w),
                                  Text(
                                    AppTexts.filters,
                                    style: AppTextStyles.nunito16w800.primary9,
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 43.h),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16.w),
                              child: Row(
                                children: [
                                  Text(
                                    AppTexts.filters,
                                    style: AppTextStyles.nunito16w800.white10,
                                  ),
                                  Spacer(),
                                  InkWell(
                                    onTap: () {},
                                    child: Text(
                                      AppTexts.filterClearAllButtonText,
                                      style: AppTextStyles.nunito12w800.error,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 15.h),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16.w),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    flex: 2,
                                    child: Container(
                                      height: context.height - 260.h,
                                      decoration: BoxDecoration(
                                          color: AppColors.primary1Colour),
                                      child: Column(
                                        // ... your filter options column
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 15.w),
                                  Expanded(
                                    flex: 3,
                                    child: Column(
                                      // ... your filter checkboxes column
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              // ... your filter buttons container
                            ),
                          ],
                        ),
                      )
                    ],
                  );
                });
          },
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
            child: SvgPicture.asset(
              AppMedia.filterVector,
              height: 24.h,
              width: 24.w,
            ),
          ),
        ),
        SizedBox(width: 12.w),
      ],
    );
  }
}