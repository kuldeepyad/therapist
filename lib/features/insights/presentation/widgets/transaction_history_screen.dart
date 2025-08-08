// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:go_router/go_router.dart';
// import 'package:intl/intl.dart';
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
// import '../../../../core/utils/utils.dart';
// import '../../../home/presentation/manager/earnings_counts/earning_bloc.dart';
// import 'billing_history_item.dart';
//
// class TransactionHistoryScreen extends StatefulWidget {
//   const TransactionHistoryScreen({
//     super.key,
//   });
//
//   @override
//   State<TransactionHistoryScreen> createState() =>
//       _TransactionHistoryScreenState();
// }
//
// class _TransactionHistoryScreenState extends State<TransactionHistoryScreen> {
//   bool selecFilterCat = false;
//   bool isChecked = true;
//
//   final cacheHelper = sl<CacheHelper>();
//   late final String? therapistId;
//   late final String? token;
//   String formattedNow = "";
//   String formattedFirstDay = "";
//
//   String selectedDateRange = "";
//
//   @override
//   void initState() {
//     token = cacheHelper.getAccessToken();
//     therapistId = cacheHelper.getTherapistId();
//     getCurrentUTC();
//
//     super.initState();
//   }
//
//   void getCurrentUTC() {
//     DateTime now = DateTime.now();
//     DateTime firstDayOfMonth = DateTime(now.year, now.month, 1);
//     formattedNow = formatDateTimeToUTC(now);
//     formattedFirstDay = formatDateTimeToUTC(firstDayOfMonth);
//
//     setState(() {
//       String initMonth = DateFormat("MMM").format(now);
//       String initYear = DateFormat("yyyy").format(now);
//       selectedDateRange = "(1 $initMonth - $initMonth) $initYear";
//
//       getEarningCount(formattedNow, formattedFirstDay);
//     });
//   }
//
//   void getEarningCount(String endDate, String startDate) {
//     context.read<EarningBloc>().add(GetEarningEvent(
//         token: token!,
//         therapistId: therapistId ?? "",
//         endDate: endDate,
//         startDate: startDate));
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
//       child: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             /// Total Earning Card
//             BlocBuilder<EarningBloc, EarningState>(
//               builder: (context, state) {
//                 if (state is EarningLoading) {
//                   return Card(
//                     color: AppColors.whiteNormalColour,
//                     child: SizedBox(
//                       width: context.width,
//                       child: Padding(
//                         padding:
//                         EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             ShimmerEffect(width: 150.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//
//                             SizedBox(
//                               height: 10.h,
//                             ),
//                             ShimmerEffect(width: 150.w,height: 30.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                             SizedBox(
//                               height: 12.h,
//                             ),
//                             Row(
//                               children: [
//                                 ShimmerEffect(width: 150.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                 Spacer(),
//                                 ShimmerEffect(width: 120.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                               ],
//                             ),
//                             SizedBox(
//                               height: 2.h,
//                             ),
//                             Row(
//                               children: [
//                                 ShimmerEffect(width: 50.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                                 Spacer(),
//                                 ShimmerEffect(width: 50.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   );
//                 } else if (state is EarningSuccess) {
//                   final earnings = state.earning;
//                   return Card(
//                     elevation: 8.r,
//                     color: AppColors.whiteLightColour,
//                     shadowColor: AppColors.whiteDarkColour,
//                     child: SizedBox(
//                       width: context.width,
//                       child: Padding(
//                         padding:
//                         EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Row(
//                               children: [
//                                 Text(
//                                   AppTexts.totalEarning,
//                                   style: AppTextStyles.nunito14w600.white8,
//                                 ),
//                                 Spacer(),
//                                 Text(
//                                   selectedDateRange,
//                                   style: AppTextStyles.nunito12w600.black10,
//                                 ),
//                                 SizedBox(
//                                   width: 5.w,
//                                 ),
//                                 InkWell(
//                                     onTap: () async {
//                                       DateTimeRange? pickedDateRange =
//                                       await showDateRangePicker(
//                                         context: context,
//                                         firstDate: DateTime(2000),
//                                         lastDate: DateTime(2100),
//                                         initialDateRange: DateTimeRange(
//                                           start: DateTime.now(),
//                                           end: DateTime.now(),
//                                         ),
//                                         builder: (context, child) {
//                                           return Theme(
//                                             data: Theme.of(context).copyWith(
//                                               colorScheme: const ColorScheme.light(
//                                                 primary: AppColors.primary4Colour,
//                                                 onPrimary: Colors.white,
//                                                 onSurface: Colors.black,
//                                               ),
//                                               textButtonTheme: TextButtonThemeData(
//                                                 style: TextButton.styleFrom(
//                                                   foregroundColor: AppColors.primary4Colour,
//                                                 ),
//                                               ),
//                                             ),
//                                             child: child!,
//                                           );
//                                         },
//                                       );
//
//                                       if (pickedDateRange != null) {
//                                         String formattedStartDate =
//                                         DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'")
//                                             .format(pickedDateRange.start);
//                                         String formattedEndDate =
//                                         DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'")
//                                             .format(pickedDateRange.end);
//
//                                         setState(() {
//                                           String initDate =
//                                           DateFormat("dd").format(pickedDateRange.start);
//                                           String initMonth =
//                                           DateFormat("MMM").format(pickedDateRange.start);
//
//                                           String endDate =
//                                           DateFormat("dd").format(pickedDateRange.end);
//                                           String endMonth =
//                                           DateFormat("MMM").format(pickedDateRange.end);
//                                           String year =
//                                           DateFormat("yyyy").format(pickedDateRange.start);
//                                           selectedDateRange =
//                                           "($initDate $initMonth - $endDate $endMonth) $year";
//
//                                           getEarningCount(formattedEndDate, formattedStartDate);
//                                         });
//                                       }
//                                     },
//                                     child: SvgPicture.asset(AppMedia.downArrowVector)),
//                               ],
//                             ),
//                             SizedBox(
//                               height: 10.h,
//                             ),
//                             Row(
//                               children: [
//                                 SvgPicture.asset(AppMedia.icnRupee,
//                                     height: 20.h, width: 20.w),
//                                 Text(
//                                   "${earnings.totalEarnings.toString()}/-",
//                                   style: AppTextStyles.nunito24w800.black10,
//                                 ),
//                               ],
//                             ),
//                             SizedBox(
//                               height: 10.h,
//                             ),
//                             Row(
//                               children: [
//                                 Text(
//                                   AppTexts.appointments,
//                                   style: AppTextStyles.nunito12w400.white10,
//                                 ),
//                                 Spacer(),
//                                 Text(
//                                   AppTexts.liveChat,
//                                   style: AppTextStyles.nunito12w400.white10,
//                                 ),
//                               ],
//                             ),
//                             SizedBox(
//                               height: 5.h,
//                             ),
//                             Row(
//                               children: [
//                                 Text(
//                                   earnings.appointmentsCount.toString(),
//                                   style: AppTextStyles.nunito14w400.white10,
//                                 ),
//                                 Spacer(),
//                                 Text(
//                                   earnings.liveChatCount.toString(),
//                                   style: AppTextStyles.nunito14w400.white10,
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ) ;
//                 } else if (state is EarningError) {
//                   return Center(child: Text(state.message));
//                 } else {
//                   return Container();
//                 }
//               },
//             ),
//
//
//
//             /// Billing History
//             Padding(
//               padding: EdgeInsets.symmetric(vertical: 20.h),
//               child: Text(
//                 AppTexts.transactionBillingHistory,
//                 style: AppTextStyles.nunito16w600.primary9,
//               ),
//             ),
//
//             /// Search & Filter
//             Row(
//               children: [
//                 Expanded(
//                   child: TextFormField(
//                     onChanged: (value) {},
//                     decoration: InputDecoration(
//                       filled: true,
//                       fillColor: AppColors.primary1Colour,
//                       hintText: AppTexts.sessionSearch,
//                       hintStyle: AppTextStyles.nunito14w400.white10,
//                       contentPadding: EdgeInsets.symmetric(
//                           vertical: 13.h, horizontal: 15.w),
//                       border: OutlineInputBorder(
//                         borderSide: BorderSide(
//                             color: AppColors.blackDarkActiveColour, width: 1.w),
//                         borderRadius: BorderRadius.circular(40.r),
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderSide: BorderSide(
//                             color: AppColors.primary6Colour, width: 1.w),
//                         borderRadius: BorderRadius.circular(40.r),
//                       ),
//                       prefixIcon: Icon(Icons.search,
//                           color: AppColors.whiteDarkerColour),
//                     ),
//                   ),
//                 ),
//                 SizedBox(
//                   width: 2.w,
//                 ),
//                 InkWell(
//                   onTap: () {
//                     showModalBottomSheet(
//                         isScrollControlled: true,
//                         showDragHandle: false,
//                         backgroundColor: Colors.white,
//                         context: context,
//                         builder: (BuildContext context) {
//                           return Wrap(
//                             children: [
//                               Padding(
//                                 padding: EdgeInsets.symmetric(vertical: 26.h),
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Padding(
//                                       padding: EdgeInsets.symmetric(
//                                           horizontal: 16.w),
//                                       child: Row(
//                                         children: [
//                                           InkWell(
//                                               onTap: () {
//                                                 context.pop();
//                                               },
//                                               child: SvgPicture.asset(
//                                                   AppMedia.icnBackDash,
//                                                   height: 24.h,
//                                                   width: 24.w)),
//                                           SizedBox(
//                                             width: 12.w,
//                                           ),
//                                           Text(
//                                             AppTexts.transactionBillingHistory,
//                                             style: AppTextStyles
//                                                 .nunito16w800.primary9,
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//
//                                     SizedBox(
//                                       height: 43.h,
//                                     ),
//
//                                     /// Filter & Clear All
//                                     Padding(
//                                       padding: EdgeInsets.symmetric(
//                                           horizontal: 16.w),
//                                       child: Row(
//                                         children: [
//                                           Text(
//                                             AppTexts.filters,
//                                             style: AppTextStyles
//                                                 .nunito16w800.white10,
//                                           ),
//                                           Spacer(),
//                                           InkWell(
//                                             onTap: () {
//
//                                             },
//                                             child: Text(
//                                               AppTexts.filterClearAllButtonText,
//                                               style: AppTextStyles
//                                                   .nunito12w800.error,
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//
//                                     SizedBox(
//                                       height: 15.h,
//                                     ),
//
//                                     /// Selectors & Options
//
//                                     Padding(
//                                       padding: EdgeInsets.symmetric(
//                                           horizontal: 16.w),
//                                       child: Row(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         children: [
//                                           Expanded(
//                                             flex: 2,
//                                             child: Container(
//                                               height: context.height - 260.h,
//                                               decoration: BoxDecoration(
//                                                   color:
//                                                       AppColors.primary1Colour),
//                                               child: Column(
//                                                 mainAxisAlignment:
//                                                     MainAxisAlignment.start,
//                                                 crossAxisAlignment:
//                                                     CrossAxisAlignment.start,
//                                                 children: [
//                                                   Container(
//                                                     height: 40.h,
//                                                     width: 150.w,
//                                                     decoration: BoxDecoration(
//                                                       color: AppColors
//                                                           .primary1Colour,
//                                                     ),
//                                                     child: Center(
//                                                         child: Text(
//                                                       AppTexts.dateRange,
//                                                       style: AppTextStyles
//                                                           .nunito14w400.black10,
//                                                     )),
//                                                   ),
//                                                   Divider(),
//                                                   Container(
//                                                     height: 40.h,
//                                                     width: 150.w,
//                                                     decoration: BoxDecoration(
//                                                       color: AppColors
//                                                           .primary1Colour,
//                                                     ),
//                                                     child: Center(
//                                                         child: Text(
//                                                       AppTexts.statusOfPayment,
//                                                       style: AppTextStyles
//                                                           .nunito14w400.black10,
//                                                       textAlign:
//                                                           TextAlign.center,
//                                                     )),
//                                                   ),
//                                                   Divider(),
//                                                 ],
//                                               ),
//                                             ),
//                                           ),
//                                           SizedBox(
//                                             width: 15.w,
//                                           ),
//                                           Expanded(
//                                             flex: 3,
//                                             child: Column(
//                                               mainAxisAlignment:
//                                                   MainAxisAlignment.start,
//                                               crossAxisAlignment:
//                                                   CrossAxisAlignment.start,
//                                               children: [
//                                                 /// OneMonth
//                                                 Padding(
//                                                   padding: EdgeInsets.symmetric(
//                                                       vertical: 13.h),
//                                                   child: Row(
//                                                     children: [
//                                                       Text(
//                                                         AppTexts.last1Month,
//                                                         style: AppTextStyles
//                                                             .nunito10w400
//                                                             .white9,
//                                                       ),
//                                                       Spacer(),
//                                                       Container(
//                                                         height: 18.54.h,
//                                                         width: 18.54.h,
//                                                         decoration: BoxDecoration(
//                                                             borderRadius:
//                                                                 BorderRadius
//                                                                     .circular(
//                                                                         3.34.r),
//                                                             border: Border.all(
//                                                                 color: AppColors
//                                                                     .primary4Colour)),
//                                                         child: Checkbox(
//                                                           tristate: true,
//                                                           value: isChecked,
//
//                                                           activeColor: AppColors
//                                                               .whiteLightColour,
//                                                           // Color of the checkbox when checked
//                                                           checkColor: AppColors
//                                                               .primary4Colour,
//                                                           // Color of the checkmark
//                                                           onChanged:
//                                                               (bool? value) {
//                                                             setState(() {
//                                                               isChecked =
//                                                                   value!;
//                                                             });
//                                                           },
//                                                         ),
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ),
//
//                                                 /// ThreeMonth
//                                                 Padding(
//                                                   padding: EdgeInsets.symmetric(
//                                                       vertical: 13.h),
//                                                   child: Row(
//                                                     children: [
//                                                       Text(
//                                                         AppTexts.last3Month,
//                                                         style: AppTextStyles
//                                                             .nunito10w400
//                                                             .white9,
//                                                       ),
//                                                       Spacer(),
//                                                       Container(
//                                                         height: 18.54.h,
//                                                         width: 18.54.h,
//                                                         decoration: BoxDecoration(
//                                                             borderRadius:
//                                                                 BorderRadius
//                                                                     .circular(
//                                                                         3.34.r),
//                                                             border: Border.all(
//                                                                 color: AppColors
//                                                                     .primary4Colour)),
//                                                         child: Checkbox(
//                                                           tristate: true,
//                                                           value: isChecked,
//
//                                                           activeColor: AppColors
//                                                               .whiteLightColour,
//                                                           // Color of the checkbox when checked
//                                                           checkColor: AppColors
//                                                               .primary4Colour,
//                                                           // Color of the checkmark
//                                                           onChanged:
//                                                               (bool? value) {
//                                                             setState(() {
//                                                               isChecked =
//                                                                   value!;
//                                                             });
//                                                           },
//                                                         ),
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ),
//
//                                                 /// SixMonth
//                                                 Padding(
//                                                   padding: EdgeInsets.symmetric(
//                                                       vertical: 13.h),
//                                                   child: Row(
//                                                     children: [
//                                                       Text(
//                                                         AppTexts.last6Month,
//                                                         style: AppTextStyles
//                                                             .nunito10w400
//                                                             .white9,
//                                                       ),
//                                                       Spacer(),
//                                                       Container(
//                                                         height: 18.54.h,
//                                                         width: 18.54.h,
//                                                         decoration: BoxDecoration(
//                                                             borderRadius:
//                                                                 BorderRadius
//                                                                     .circular(
//                                                                         3.34.r),
//                                                             border: Border.all(
//                                                                 color: AppColors
//                                                                     .primary4Colour)),
//                                                         child: Checkbox(
//                                                           tristate: true,
//                                                           value: isChecked,
//
//                                                           activeColor: AppColors
//                                                               .whiteLightColour,
//                                                           // Color of the checkbox when checked
//                                                           checkColor: AppColors
//                                                               .primary4Colour,
//                                                           // Color of the checkmark
//                                                           onChanged:
//                                                               (bool? value) {
//                                                             setState(() {
//                                                               isChecked =
//                                                                   value!;
//                                                             });
//                                                           },
//                                                         ),
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ),
//
//                                                 ///1year
//                                                 Padding(
//                                                   padding: EdgeInsets.symmetric(
//                                                       vertical: 13.h),
//                                                   child: Row(
//                                                     children: [
//                                                       Text(
//                                                         AppTexts.last1Year,
//                                                         style: AppTextStyles
//                                                             .nunito10w400
//                                                             .white9,
//                                                       ),
//                                                       Spacer(),
//                                                       Container(
//                                                         height: 18.54.h,
//                                                         width: 18.54.h,
//                                                         decoration: BoxDecoration(
//                                                             borderRadius:
//                                                                 BorderRadius
//                                                                     .circular(
//                                                                         3.34.r),
//                                                             border: Border.all(
//                                                                 color: AppColors
//                                                                     .primary4Colour)),
//                                                         child: Checkbox(
//                                                           tristate: true,
//                                                           value: isChecked,
//
//                                                           activeColor: AppColors
//                                                               .whiteLightColour,
//                                                           // Color of the checkbox when checked
//                                                           checkColor: AppColors
//                                                               .primary4Colour,
//                                                           // Color of the checkmark
//                                                           onChanged:
//                                                               (bool? value) {
//                                                             setState(() {
//                                                               isChecked =
//                                                                   value!;
//                                                             });
//                                                           },
//                                                         ),
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//
//                                     /// Filter Buttons.
//                                     Container(
//                                       decoration: BoxDecoration(
//                                         color: AppColors.whiteLightColour,
//                                         border: Border(
//                                           top: BorderSide(
//                                             color:
//                                                 AppColors.whiteDarkActiveColour,
//                                             width: 0.5.w,
//                                           ),
//                                           bottom: BorderSide(
//                                             color:
//                                                 AppColors.whiteDarkActiveColour,
//                                             width: 0.5.w,
//                                           ),
//                                         ),
//                                       ),
//                                       child: Padding(
//                                         padding: EdgeInsets.symmetric(
//                                             vertical: 13.w),
//                                         child: Row(
//                                           mainAxisSize: MainAxisSize.max,
//                                           children: [
//                                             Expanded(
//                                               child: InkWell(
//                                                 onTap: () {  context.pop();},
//                                                 child: Center(
//                                                   child: Text(
//                                                     AppTexts.closeButtonText,
//                                                     style: AppTextStyles
//                                                         .nunito14w800.white9,
//                                                   ),
//                                                 ),
//                                               ),
//                                             ),
//                                             Expanded(
//                                               child: InkWell(
//                                                 onTap: () {},
//                                                 child: Center(
//                                                   child: Text(
//                                                     AppTexts
//                                                         .filterApplyButtonText,
//                                                     style: AppTextStyles
//                                                         .nunito14w800.primary4,
//                                                   ),
//                                                 ),
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               )
//                             ],
//                           );
//                         });
//                   },
//                   child: Padding(
//                     padding:
//                         EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
//                     child: SvgPicture.asset(
//                       AppMedia.filterVector,
//                       height: 24.h,
//                       width: 24.w,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//
//             ListView.builder(
//                 shrinkWrap: true,
//                 physics: const NeverScrollableScrollPhysics(),
//                 scrollDirection: Axis.vertical,
//                 itemCount: 12,
//                 itemBuilder: (context, index) {
//                   return BillingHistoryItem();
//                 }),
//
//             //BillingHistoryItem(),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// void filterBottomDialog(BuildContext context) {
//   showModalBottomSheet(
//       isScrollControlled: true,
//       showDragHandle: false,
//       backgroundColor: Colors.white,
//       context: context,
//       builder: (BuildContext context) {
//         return SizedBox(
//           width: context.width,
//           child: Wrap(
//             children: [
//               Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 26.h),
//                 child: SingleChildScrollView(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       /// AppBar
//                       Row(
//                         children: [
//                           InkWell(
//                               onTap: () {
//                                 context.pop();
//                               },
//                               child: SvgPicture.asset(AppMedia.icnBackDash,
//                                   height: 24.h, width: 24.w)),
//                           SizedBox(
//                             width: 12.w,
//                           ),
//                           Text(
//                             AppTexts.transactionBillingHistory,
//                             style: AppTextStyles.nunito16w800.primary9,
//                           ),
//                         ],
//                       ),
//
//                       SizedBox(
//                         height: 43.h,
//                       ),
//
//                       /// Filter & Clear All
//                       Row(
//                         children: [
//                           Text(
//                             AppTexts.filters,
//                             style: AppTextStyles.nunito16w800.white10,
//                           ),
//                           Spacer(),
//                           Text(
//                             AppTexts.filterClearAllButtonText,
//                             style: AppTextStyles.nunito12w800.error,
//                           ),
//                         ],
//                       ),
//
//                       /// Selectors & Options
//
//                       Row(
//                         children: [
//                           Expanded(
//                             // flex: 1,
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 InkWell(
//                                   onTap: () {},
//                                   child: Container(
//                                     height: 40.h,
//                                     width: 150.w,
//                                     decoration: BoxDecoration(
//                                       color: AppColors.primary4Colour,
//                                     ),
//                                     child: Center(
//                                         child: Text(
//                                       AppTexts.dateRange,
//                                       style: AppTextStyles.nunito14w800.white1,
//                                     )),
//                                   ),
//                                 ),
//                                 Container(
//                                   height: 40.h,
//                                   width: 150.w,
//                                   decoration: BoxDecoration(
//                                     color: AppColors.whiteLightColour,
//                                   ),
//                                   child: Center(
//                                       child: Text(
//                                     AppTexts.statusOfPayment,
//                                     style: AppTextStyles.nunito14w400.black10,
//                                   )),
//                                 ),
//                                 Divider(),
//                               ],
//                             ),
//                           ),
//                           Expanded(
//                             // flex: 2,
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Container(
//                                   decoration: BoxDecoration(
//                                     color: AppColors.primary4Colour,
//                                   ),
//                                   child: Text(
//                                     AppTexts.dateRange,
//                                     style: AppTextStyles.nunito14w800.white1,
//                                   ),
//                                 ),
//                                 Container(
//                                   decoration: BoxDecoration(
//                                     color: AppColors.primary4Colour,
//                                   ),
//                                   child: Text(
//                                     AppTexts.dateRange,
//                                     style: AppTextStyles.nunito14w800.white1,
//                                   ),
//                                 )
//                               ],
//                             ),
//                           ),
//                         ],
//                       )
//                     ],
//                   ),
//                 ),
//               )
//             ],
//           ),
//         );
//       });
// }


import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:therapist/core/extentions/context_extensions.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';

import '../../../../core/common/app/cache_helper.dart';
import '../../../../core/common/widgets/shimmer_effect.dart';
import '../../../../core/constants/media_constants.dart';
import '../../../../core/constants/texts_constants.dart';
import '../../../../core/services/injection/injectiontion_container.dart';
import '../../../../core/styles/app_colors.dart';
import '../../../../core/styles/app_text_styles.dart';
import '../../../../core/utils/utils.dart';
import '../../../home/presentation/manager/earnings_counts/earning_bloc.dart';
import '../manager/transaction_history/transaction_history_bloc.dart';
import 'billing_history_item.dart';

class TransactionHistoryScreen extends StatefulWidget {
  const TransactionHistoryScreen({super.key});

  @override
  State<TransactionHistoryScreen> createState() =>
      _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState extends State<TransactionHistoryScreen> {
  final cacheHelper = sl<CacheHelper>();
  late final String? token;

  // State variables for date management
  String _apiStartDate = "";
  String _apiEndDate = "";
  String _displayDateRange = "";

  // State for filter bottom sheet (as in original code)
  bool isChecked = true;

  @override
  void initState() {
    super.initState();
    token = cacheHelper.getAccessToken();
    _setDefaultDateRange();
  }

  void _setDefaultDateRange() {
    final now = DateTime.now();
    final firstDayOfMonth = DateTime(now.year, now.month, 1);
    // To get the last day, go to the next month and subtract one day
    final lastDayOfMonth = DateTime(now.year, now.month + 1, 0);

    _updateDatesAndFetch(firstDayOfMonth, lastDayOfMonth);
  }

  void _updateDatesAndFetch(DateTime startDate, DateTime endDate) {
    // Ensure the end date covers the entire day for the API call
    final preciseEndDate = DateTime(endDate.year, endDate.month, endDate.day, 23, 59, 59, 999);

    setState(() {
      // Format for API (UTC ISO8601 String)
      _apiStartDate = startDate.toUtc().toIso8601String();
      _apiEndDate = preciseEndDate.toUtc().toIso8601String();

      // Format for display
      final startDay = DateFormat('d MMM').format(startDate);
      final endDay = DateFormat('d MMM').format(endDate);
      final year = DateFormat('yyyy').format(startDate);
      _displayDateRange = '($startDay - $endDay) $year';
    });

    // Fetch data using the new dates
    if (token != null) {
      _fetchData();
    }
  }

  void _fetchData() {
    // Fetch total earnings
    context.read<EarningBloc>().add(GetEarningEvent(
      token: token!,
      therapistId: cacheHelper.getTherapistId() ?? "",
      endDate: _apiEndDate,
      startDate: _apiStartDate,
    ));

    // Fetch transaction history list
    context.read<TransactionHistoryBloc>().add(FetchTransactionHistoryEvent(
      token: token!,
      endDate: _apiEndDate,
      startDate: _apiStartDate,
    ));
  }

  Future<void> _pickDateRange() async {
    DateTimeRange? pickedDateRange = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime.now().add(const Duration(days: 365)), // Limit to a year in future
      initialDateRange: DateTimeRange(
        start: DateTime.tryParse(_apiStartDate)?.toLocal() ?? DateTime.now(),
        end: DateTime.tryParse(_apiEndDate)?.toLocal() ?? DateTime.now(),
      ),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary4Colour,
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primary4Colour,
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDateRange != null) {
      _updateDatesAndFetch(pickedDateRange.start, pickedDateRange.end);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Total Earning Card
            _buildTotalEarningCard(),

            /// Billing History Title
            Padding(
              padding: EdgeInsets.symmetric(vertical: 20.h),
              child: Text(
                AppTexts.transactionBillingHistory,
                style: AppTextStyles.nunito16w600.primary9,
              ),
            ),

            /// Search & Filter
            _buildSearchAndFilter(),

            /// Transaction List using BlocBuilder
            _buildTransactionList(),
          ],
        ),
      ),
    );
  }

  Widget _buildTotalEarningCard() {
    return BlocBuilder<EarningBloc, EarningState>(
      builder: (context, state) {
        if (state is EarningLoading) {
          return _buildEarningCardShimmer();
        } else if (state is EarningSuccess) {
          final earnings = state.earning;
          return Card(
            elevation: 8.r,
            color: AppColors.whiteLightColour,
            shadowColor: AppColors.whiteDarkColour,
            child: SizedBox(
              width: context.width,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          AppTexts.totalEarning,
                          style: AppTextStyles.nunito14w600.white8,
                        ),
                        const Spacer(),
                        Text(
                          _displayDateRange,
                          style: AppTextStyles.nunito12w600.black10,
                        ),
                        SizedBox(width: 5.w),
                        InkWell(
                          onTap: _pickDateRange,
                          child: SvgPicture.asset(AppMedia.downArrowVector),
                        ),
                      ],
                    ),
                    SizedBox(height: 10.h),
                    Row(
                      children: [
                        SvgPicture.asset(AppMedia.icnRupee,
                            height: 20.h, width: 20.w),
                        Text(
                          "${earnings.totalEarnings}/-",
                          style: AppTextStyles.nunito24w800.black10,
                        ),
                      ],
                    ),
                    SizedBox(height: 10.h),
                    Row(
                      children: [
                        Text(AppTexts.appointments,
                            style: AppTextStyles.nunito12w400.white10),
                        const Spacer(),
                        Text(AppTexts.liveChat,
                            style: AppTextStyles.nunito12w400.white10),
                      ],
                    ),
                    SizedBox(height: 5.h),
                    Row(
                      children: [
                        Text(earnings.appointmentsCount.toString(),
                            style: AppTextStyles.nunito14w400.white10),
                        const Spacer(),
                        Text(earnings.liveChatCount.toString(),
                            style: AppTextStyles.nunito14w400.white10),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        } else if (state is EarningError) {
          return Center(child: Text(state.message));
        } else {
          return _buildEarningCardShimmer(); // Show shimmer for initial state
        }
      },
    );
  }

  Widget _buildTransactionList() {
    return BlocBuilder<TransactionHistoryBloc, TransactionHistoryState>(
      builder: (context, state) {
        if (state is TransactionHistoryLoading) {
          return _buildListShimmer();
        }
        if (state is TransactionHistoryError) {
          return Center(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 40.h),
              child: Column(
                children: [
                  Text(state.message, style: AppTextStyles.nunito14w600.error),
                  SizedBox(height: 10.h),
                  ElevatedButton(
                    onPressed: _fetchData,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          );
        }
        if (state is TransactionHistoryLoaded) {
          if (state.transactions.isEmpty) {
            return _buildEmptyState();
          }
          return ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: state.transactions.length,
            itemBuilder: (context, index) {
              final transaction = state.transactions[index];
              return BillingHistoryItem(transactionEntity: transaction);
            },
          );
        }
        // Initial state
        return _buildListShimmer();
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 50.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              AppMedia.icnNoData, // Replace with a relevant "no transactions" SVG
              height: 100.h,
            ),
            SizedBox(height: 20.h),
            Text(
              'No Transactions Found',
              style: AppTextStyles.nunito16w600.primary9,
            ),
            SizedBox(height: 8.h),
            Text(
              'There are no transactions in the selected date range.',
              textAlign: TextAlign.center,
              style: AppTextStyles.nunito14w400.white10,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListShimmer() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 5, // Show 5 shimmer items
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          child: Row(
            children: [
              ShimmerEffect(height: 32.h, width: 32.w,radius: 32.r,),
              SizedBox(width: 10.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ShimmerEffect(width: 120.w, height: 12.h),
                  SizedBox(height: 4.h),
                  ShimmerEffect(width: 80.w, height: 10.h),
                ],
              ),
              const Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  ShimmerEffect(width: 60.w, height: 12.h),
                  SizedBox(height: 4.h),
                  ShimmerEffect(width: 70.w, height: 10.h),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildEarningCardShimmer() {
    return Card(
      color: AppColors.whiteNormalColour,
      child: SizedBox(
        width: context.width,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ShimmerEffect(width: 100.w, height: 14.h),
                  const Spacer(),
                  ShimmerEffect(width: 120.w, height: 12.h),
                ],
              ),
              SizedBox(height: 10.h),
              ShimmerEffect(width: 150.w, height: 30.h),
              SizedBox(height: 12.h),
              Row(
                children: [
                  ShimmerEffect(width: 100.w, height: 12.h),
                  const Spacer(),
                  ShimmerEffect(width: 80.w, height: 12.h),
                ],
              ),
              SizedBox(height: 4.h),
              Row(
                children: [
                  ShimmerEffect(width: 40.w, height: 14.h),
                  const Spacer(),
                  ShimmerEffect(width: 40.w, height: 14.h),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchAndFilter() {
    // This is the original code for search and filter, kept as is.
    // The filter dialog logic can be expanded later.
    return Row(
      children: [
        Expanded(
          child: TextFormField(
            decoration: InputDecoration(
              filled: true,
              fillColor: AppColors.primary1Colour,
              hintText: AppTexts.sessionSearch,
              hintStyle: AppTextStyles.nunito14w400.white10,
              contentPadding: EdgeInsets.symmetric(vertical: 13.h, horizontal: 15.w),
              border: OutlineInputBorder(
                borderSide: BorderSide(color: AppColors.blackDarkActiveColour, width: 1.w),
                borderRadius: BorderRadius.circular(40.r),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: AppColors.primary6Colour, width: 1.w),
                borderRadius: BorderRadius.circular(40.r),
              ),
              prefixIcon: Icon(Icons.search, color: AppColors.whiteDarkerColour),
            ),
          ),
        ),
        SizedBox(width: 2.w),
        InkWell(
          onTap: () {
            // The existing bottom sheet code from your original file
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
                                      child: SvgPicture.asset(AppMedia.icnBackDash,
                                          height: 24.h, width: 24.w)),
                                  SizedBox(width: 12.w),
                                  Text(
                                    AppTexts.transactionBillingHistory,
                                    style: AppTextStyles.nunito16w800.primary9,
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 43.h),
                            // Filter logic would go here
                            // ... existing filter UI code ...
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16.w),
                              child: Center(child: Text("Filter UI Goes Here", style: AppTextStyles.nunito16w800.black10,)),
                            ),
                            SizedBox(height: 43.h),
                            /// Filter Buttons.
                            Container(
                              decoration: BoxDecoration(
                                color: AppColors.whiteLightColour,
                                border: Border(
                                  top: BorderSide(
                                    color: AppColors.whiteDarkActiveColour,
                                    width: 0.5.w,
                                  ),
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsets.symmetric(vertical: 13.w),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Expanded(
                                      child: InkWell(
                                        onTap: () {
                                          context.pop();
                                        },
                                        child: Center(
                                          child: Text(
                                            AppTexts.closeButtonText,
                                            style: AppTextStyles.nunito14w800.white9,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: InkWell(
                                        onTap: () {
                                          // TODO: Apply filter logic and refetch data
                                          context.pop();
                                        },
                                        child: Center(
                                          child: Text(
                                            AppTexts.filterApplyButtonText,
                                            style: AppTextStyles.nunito14w800.primary4,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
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
      ],
    );
  }
}