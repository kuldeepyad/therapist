// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:therapist/core/constants/media_constants.dart';
// import 'package:therapist/core/constants/texts_constants.dart';
// import 'package:therapist/core/extentions/context_extensions.dart';
// import 'package:therapist/core/extentions/text_style_extentions.dart';
// import 'package:therapist/core/styles/app_colors.dart';
// import 'package:therapist/core/styles/app_text_styles.dart';
// import 'package:therapist/features/my_account/domain/entities/session_entity.dart';
// import 'package:therapist/features/my_account/presentation/manager/generate_session_slots/generat_session_slot_state.dart';
// import 'package:therapist/features/my_account/presentation/manager/session_slots/session_slots_state.dart';
//
// import '../../../../core/common/app/cache_helper.dart';
// import '../../../../core/common/widgets/full_screen_loader.dart';
// import '../../../../core/common/widgets/shimmer_effect.dart';
// import '../../../../core/services/injection/injectiontion_container.dart';
// import '../../../../core/utils/date_formater.dart';
// import '../manager/delete_in_person_session_slots/delete_in_person_session_bloc.dart';
// import '../manager/delete_pre_consultation_session_slots/delete_pre_consultation_session_bloc.dart';
// import '../manager/generate_session_slots/generare_session_slot_bloc.dart';
// import '../manager/generate_session_slots/generat_session_slot_event.dart';
// import '../manager/generate_session_slots_in_person/generate_session_slots_in_person_bloc.dart';
// import '../manager/generate_session_slots_pre_consultation/generate_session_slots_pre_consultation_bloc.dart';
// import '../manager/session_slots/sessio_slots_event.dart';
// import '../manager/session_slots/session_slots_bloc.dart';
// import '../manager/session_slots_in_person/session_slots_in_person_bloc.dart';
// import '../manager/session_slots_in_person/session_slots_in_person_event.dart';
// import '../manager/session_slots_in_person/session_slots_in_person_state.dart';
// import '../manager/session_slots_pre_consultation/session_slots_preconsultation_bloc.dart';
// import '../manager/session_slots_pre_consultation/session_slots_preconsultation_event.dart';
// import '../manager/session_slots_pre_consultation/session_slots_preconsultation_state.dart';
//
// class CalendarScreen extends StatefulWidget {
//   static const path = '/calendar';
//
//   const CalendarScreen({super.key});
//
//   @override
//   _CalendarScreenState createState() => _CalendarScreenState();
// }
//
// class _CalendarScreenState extends State<CalendarScreen> {
//   final cacheHelper = sl<CacheHelper>();
//   late final String? userId;
//   late final String? accessToken;
//
//   @override
//   void initState() {
//     userId = cacheHelper.getTherapistId();
//     accessToken = cacheHelper.getAccessToken();
//     super.initState();
//
//     callGetAPIs();
//   }
//
//   void callGetAPIs() {
//     context.read<SessionSlotsPreconsultationBloc>().add(
//         GetSessionSlotsPreconsultationEvent(
//             token: accessToken.toString(),
//             therapistId: userId.toString(),
//             priceType: isAffordable));
//     context.read<SessionSlotsBloc>().add(GetSessionSlotsEvent(
//         token: accessToken.toString(),
//         therapistId: userId.toString(),
//         priceType: isAffordable));
//     context.read<SessionSlotsInPersonBloc>().add(GetSessionSlotsInPersonEvent(
//         token: accessToken.toString(),
//         therapistId: userId.toString(),
//         priceType: isAffordable));
//   }
//
//   TimeOfDay? parseTimeOfDay(String? timeString) {
//     if (timeString == null) {
//       return null; // Or handle the null case as appropriate
//     }
//
//     try {
//       List<String> parts = timeString.split(':');
//       if (parts.length != 2) {
//         print("Invalid time format: $timeString");
//         return null;
//       }
//
//       int hour = int.parse(parts[0]);
//       int minute = int.parse(parts[1]);
//
//       return TimeOfDay(hour: hour, minute: minute);
//     } catch (e) {
//       print("Error parsing time: $timeString - $e");
//       return null;
//     }
//   }
//
//   void addSlotsAPI(int dayIndex) {
//     context.read<GenerateSessionSlotsBloc>().add(GetGenerateSessionSlotsEvent(
//         token: accessToken.toString(),
//         therapistId: userId.toString(),
//         day: dayIndex,
//         startTime: startTime,
//         endTime: endTime,
//         affordable: isAffordable));
//   }
//
//   void addSlotsInPersonAPI(int dayIndex) {
//     context.read<GenerateSessionSlotsInPersonBloc>().add(
//         GetGenerateSessionSlotsInPersonEvent(
//             token: accessToken.toString(),
//             therapistId: userId.toString(),
//             day: dayIndex,
//             startTime: startTime,
//             endTime: endTime,
//             affordable: isAffordable));
//   }
//
//   void addSlotsPreConsultationAPI(int dayIndex) {
//     context.read<GenerateSessionSlotsPreConsultationBloc>().add(
//         GetGenerateSessionSlotsPreConsultationEvent(
//             token: accessToken.toString(),
//             therapistId: userId.toString(),
//             day: dayIndex,
//             startTime: startTime,
//             endTime: endTime,
//             affordable: isAffordable));
//   }
//
//   void deleteSlotsAPI(int dayIndex, String delStartTime, String delEndTime) {
//     context.read<GenerateSessionSlotsBloc>().add(GetDeleteSessionSlotsEvent(
//         token: accessToken.toString(),
//         therapistId: userId.toString(),
//         day: dayIndex,
//         startTime: delStartTime,
//         endTime: delEndTime));
//   }
//
//
//   void deleteSlotsInPersonAPI(int dayIndex, String delStartTime, String delEndTime) {
//     context.read<DeleteInPersonSessionBloc>().add(GetDeleteInPersonSessionEvent(
//         token: accessToken.toString(),
//         therapistId: userId.toString(),
//         day: dayIndex,
//         startTime: delStartTime,
//         endTime: delEndTime));
//   }
//
//   void deleteSlotsPreConsultationAPI(int dayIndex, String delStartTime, String delEndTime) {
//     context.read<DeletePreConsultationSessionBloc>().add(GetDeletePreConsultationSessionEvent(
//         token: accessToken.toString(),
//         therapistId: userId.toString(),
//         day: dayIndex,
//         startTime: delStartTime,
//         endTime: delEndTime));
//   }
//
//   bool isInView = true;
//   Map<int, bool> isDayExpanded = {};
//
//   void toggleDayView(int dayIndex) {
//     setState(() {
//       isDayExpanded[dayIndex] = !(isDayExpanded[dayIndex] ?? false);
//     });
//   }
//
//   String startTime = "";
//   String endTime = "";
//   bool isAffordable = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: AppColors.whiteLightColour,
//         title: Text(
//           AppTexts.myAccountCalender,
//           style: AppTextStyles.nunito16w800.black10,
//         ),
//         actions: [
//           Text(
//             isAffordable ? AppTexts.affordable : AppTexts.standard,
//             style: AppTextStyles.nunito12w400.black4,
//           ),
//           SizedBox(
//             width: 5.w,
//           ),
//           Switch(
//             activeColor: AppColors.whiteLightColour,
//             activeTrackColor: AppColors.primary3Colour,
//             inactiveThumbColor: AppColors.whiteDarkerColour,
//             inactiveTrackColor: AppColors.whiteDarkHoverColour,
//             value: isAffordable,
//             onChanged: (bool value) {
//               setState(() {
//                 isAffordable = value;
//               });
//
//               callGetAPIs();
//             },
//           ),
//           SizedBox(
//             width: 10.w,
//           ),
//         ],
//       ),
//       body: SingleChildScrollView(
//         child: MultiBlocListener(
//           listeners: [
//             BlocListener<GenerateSessionSlotsBloc, GenerateSessionSlotsState>(
//               listener: (context, state) {
//                 if (state is GenerateSessionSlotsSuccess) {
//                   Navigator.of(context, rootNavigator: true).pop();
//
//                   callGetAPIs();
//                 } else if (state is GenerateSessionSlotsLoading) {
//                   showDialog(
//                     context: context,
//                     barrierDismissible: false,
//                     builder: (_) => const FullScreenLoader(),
//                   );
//                 } else if (state is GenerateSessionSlotsError) {
//                   Navigator.of(context, rootNavigator: true).pop();
//
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     SnackBar(content: Text(state.message)),
//                   );
//                 }
//               },
//             ),
//
//             BlocListener<GenerateSessionSlotsPreConsultationBloc, GenerateSessionSlotsPreConsultationState>(
//               listener: (context, state) {
//                 if (state is GenerateSessionSlotsPreConsultationSuccess) {
//                   Navigator.of(context, rootNavigator: true).pop();
//
//                   callGetAPIs();
//                 } else if (state is GenerateSessionSlotsPreConsultationLoading) {
//                   showDialog(
//                     context: context,
//                     barrierDismissible: false,
//                     builder: (_) => const FullScreenLoader(),
//                   );
//                 } else if (state is GenerateSessionSlotsPreConsultationError) {
//                   Navigator.of(context, rootNavigator: true).pop();
//
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     SnackBar(content: Text(state.message)),
//                   );
//                 }
//               },
//             ),
//
//             BlocListener<GenerateSessionSlotsInPersonBloc, GenerateSessionSlotsInPersonState>(
//               listener: (context, state) {
//                 if (state is GenerateSessionSlotsInPersonSuccess) {
//                   Navigator.of(context, rootNavigator: true).pop();
//
//                   callGetAPIs();
//                 } else if (state is GenerateSessionSlotsInPersonLoading) {
//                   showDialog(
//                     context: context,
//                     barrierDismissible: false,
//                     builder: (_) => const FullScreenLoader(),
//                   );
//                 } else if (state is GenerateSessionSlotsInPersonError) {
//                   Navigator.of(context, rootNavigator: true).pop();
//
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     SnackBar(content: Text(state.message)),
//                   );
//                 }
//               },
//             ),
//
//             BlocListener<DeleteInPersonSessionBloc, DeleteInPersonSessionState>(
//               listener: (context, state) {
//                 if (state is DeleteSessionSlotsInPersonSuccess) {
//                   Navigator.of(context, rootNavigator: true).pop();
//
//                   callGetAPIs();
//                 } else if (state is DeleteSessionSlotsInPersonLoading) {
//                   showDialog(
//                     context: context,
//                     barrierDismissible: false,
//                     builder: (_) => const FullScreenLoader(),
//                   );
//                 } else if (state is DeleteSessionSlotsInPersonError) {
//                   Navigator.of(context, rootNavigator: true).pop();
//
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     SnackBar(content: Text(state.message)),
//                   );
//                 }
//               },
//             ),
//
//             BlocListener<DeletePreConsultationSessionBloc, DeletePreConsultationSessionState>(
//               listener: (context, state) {
//                 if (state is DeleteSessionSlotsPreConsultationSuccess) {
//                   Navigator.of(context, rootNavigator: true).pop();
//
//                   callGetAPIs();
//
//                 } else if (state is DeleteSessionSlotsPreConsultationLoading) {
//                   showDialog(
//                     context: context,
//                     barrierDismissible: false,
//                     builder: (_) => const FullScreenLoader(),
//                   );
//                 } else if (state is DeleteSessionSlotsPreConsultationError) {
//                   Navigator.of(context, rootNavigator: true).pop();
//
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     SnackBar(content: Text(state.message)),
//                   );
//                 }
//               },
//             ),
//
//
//           ],
//           child: DefaultTabController(
//             length: 3,
//             child: Column(
//               children: [
//                 TabBar(
//                   indicatorColor: AppColors.primary4Colour,
//                   indicatorSize: TabBarIndicatorSize.tab,
//                   indicatorWeight: 3.h,
//
//                   labelColor: AppColors.blackDarkColour,
//                   unselectedLabelColor: AppColors.whiteDarkActiveColour,
//
//                   // dividerColor: AppColors.primary4Colour,
//                   // dividerHeight: 2.h,
//
//                   tabs: const [
//                     Tab(text: AppTexts.preConsultation),
//                     Tab(text: AppTexts.online),
//                     Tab(text: AppTexts.inPerson),
//                   ],
//                 ),
//                 Container(
//                   color: AppColors.whiteLightColour,
//                   height: context.height,
//                   // Adjust height as necessary
//                   child: TabBarView(
//                     physics: NeverScrollableScrollPhysics(),
//                     children: [
//                       /// preConsultation
//                       BlocBuilder<SessionSlotsPreconsultationBloc,
//                           SessionSlotsPreconsultationState>(
//                         builder: (context, state) {
//                           if (state is SessionSlotsPreconsultationLoading) {
//                             return ListView.builder(
//                                 shrinkWrap: true,
//                                 physics: const NeverScrollableScrollPhysics(),
//                                 scrollDirection: Axis.vertical,
//                                 itemCount: 7,
//                                 itemBuilder: (context, index) {
//                                   return Padding(
//                                     padding:
//                                         EdgeInsets.symmetric(vertical: 8.h),
//                                     child: Card(
//                                       color: AppColors.whiteNormalColour,
//                                       child: SizedBox(
//                                         width: context.width,
//                                         height: 80.h,
//                                         child: Padding(
//                                           padding: EdgeInsets.symmetric(
//                                               horizontal: 16.w, vertical: 16.h),
//                                           child: Column(
//                                             crossAxisAlignment:
//                                                 CrossAxisAlignment.start,
//                                             children: [
//                                               ShimmerEffect(
//                                                 width: 100.w,
//                                                 height: 10.h,
//                                                 color: AppColors
//                                                     .whiteDarkActiveColour,
//                                                 radius: 10.r,
//                                               ),
//                                               SizedBox(
//                                                 height: 10.h,
//                                               ),
//                                               ShimmerEffect(
//                                                 width: 150.w,
//                                                 height: 10.h,
//                                                 color: AppColors
//                                                     .whiteDarkActiveColour,
//                                                 radius: 10.r,
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   );
//                                 });
//                           } else if (state
//                               is SessionSlotsPreconsultationSuccess) {
//                             return SingleChildScrollView(
//                               child: Column(
//                                 children: [
//                                   Padding(
//                                     padding:
//                                         EdgeInsets.symmetric(vertical: 8.h),
//                                     child: _buildDayCard(
//                                         "Monday", state.sessionSlots, 1, 1),
//                                   ),
//                                   Padding(
//                                     padding:
//                                         EdgeInsets.symmetric(vertical: 8.h),
//                                     child: _buildDayCard(
//                                         "Tuesday", state.sessionSlots, 2, 1),
//                                   ),
//                                   Padding(
//                                     padding:
//                                         EdgeInsets.symmetric(vertical: 8.h),
//                                     child: _buildDayCard(
//                                         "Wednesday", state.sessionSlots, 3, 1),
//                                   ),
//                                   Padding(
//                                     padding:
//                                         EdgeInsets.symmetric(vertical: 8.h),
//                                     child: _buildDayCard(
//                                         "Thursday", state.sessionSlots, 4, 1),
//                                   ),
//                                   Padding(
//                                     padding:
//                                         EdgeInsets.symmetric(vertical: 8.h),
//                                     child: _buildDayCard(
//                                         "Friday", state.sessionSlots, 5, 1),
//                                   ),
//                                   Padding(
//                                     padding:
//                                         EdgeInsets.symmetric(vertical: 8.h),
//                                     child: _buildDayCard(
//                                         "Saturday", state.sessionSlots, 6, 1),
//                                   ),
//                                   Padding(
//                                     padding:
//                                         EdgeInsets.symmetric(vertical: 8.h),
//                                     child: _buildDayCard(
//                                         "Sunday", state.sessionSlots, 0, 1),
//                                   ),
//                                 ],
//                               ),
//                             );
//                           } else if (state
//                               is SessionSlotsPreconsultationError) {
//                             return const Center(
//                                 child: Text('Failed To Load Sessions.'));
//                           } else {
//                             return Container();
//                           }
//                         },
//                       ),
//
//                       /// online
//                       BlocBuilder<SessionSlotsBloc, SessionSlotsState>(
//                         builder: (context, state) {
//                           if (state is SessionSlotsLoading) {
//                             return ListView.builder(
//                                 shrinkWrap: true,
//                                 physics: const NeverScrollableScrollPhysics(),
//                                 scrollDirection: Axis.vertical,
//                                 itemCount: 7,
//                                 itemBuilder: (context, index) {
//                                   return Padding(
//                                     padding:
//                                         EdgeInsets.symmetric(vertical: 8.h),
//                                     child: Card(
//                                       color: AppColors.whiteNormalColour,
//                                       child: SizedBox(
//                                         width: context.width,
//                                         height: 80.h,
//                                         child: Padding(
//                                           padding: EdgeInsets.symmetric(
//                                               horizontal: 16.w, vertical: 16.h),
//                                           child: Column(
//                                             crossAxisAlignment:
//                                                 CrossAxisAlignment.start,
//                                             children: [
//                                               ShimmerEffect(
//                                                 width: 100.w,
//                                                 height: 10.h,
//                                                 color: AppColors
//                                                     .whiteDarkActiveColour,
//                                                 radius: 10.r,
//                                               ),
//                                               SizedBox(
//                                                 height: 10.h,
//                                               ),
//                                               ShimmerEffect(
//                                                 width: 150.w,
//                                                 height: 10.h,
//                                                 color: AppColors
//                                                     .whiteDarkActiveColour,
//                                                 radius: 10.r,
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   );
//                                 });
//                           } else if (state is SessionSlotsSuccess) {
//                             return SingleChildScrollView(
//                               child: Column(
//                                 children: [
//                                   Padding(
//                                     padding:
//                                         EdgeInsets.symmetric(vertical: 8.h),
//                                     child: _buildDayCard(
//                                         "Monday", state.sessionSlots, 1, 2),
//                                   ),
//                                   Padding(
//                                     padding:
//                                         EdgeInsets.symmetric(vertical: 8.h),
//                                     child: _buildDayCard(
//                                         "Tuesday", state.sessionSlots, 2, 2),
//                                   ),
//                                   Padding(
//                                     padding:
//                                         EdgeInsets.symmetric(vertical: 8.h),
//                                     child: _buildDayCard(
//                                         "Wednesday", state.sessionSlots, 3, 2),
//                                   ),
//                                   Padding(
//                                     padding:
//                                         EdgeInsets.symmetric(vertical: 8.h),
//                                     child: _buildDayCard(
//                                         "Thursday", state.sessionSlots, 4, 2),
//                                   ),
//                                   Padding(
//                                     padding:
//                                         EdgeInsets.symmetric(vertical: 8.h),
//                                     child: _buildDayCard(
//                                         "Friday", state.sessionSlots, 5, 2),
//                                   ),
//                                   Padding(
//                                     padding:
//                                         EdgeInsets.symmetric(vertical: 8.h),
//                                     child: _buildDayCard(
//                                         "Saturday", state.sessionSlots, 6, 2),
//                                   ),
//                                   Padding(
//                                     padding:
//                                         EdgeInsets.symmetric(vertical: 8.h),
//                                     child: _buildDayCard(
//                                         "Sunday", state.sessionSlots, 0, 2),
//                                   ),
//                                 ],
//                               ),
//                             );
//                           } else if (state is SessionSlotsError) {
//                             return const Center(
//                                 child: Text('Failed To Load Sessions.'));
//                           } else {
//                             return Container();
//                           }
//                         },
//                       ),
//
//                       /// inPerson
//                       BlocBuilder<SessionSlotsInPersonBloc,
//                           SessionSlotsInPersonState>(
//                         builder: (context, state) {
//                           if (state is SessionSlotsInPersonLoading) {
//                             return ListView.builder(
//                                 shrinkWrap: true,
//                                 physics: const NeverScrollableScrollPhysics(),
//                                 scrollDirection: Axis.vertical,
//                                 itemCount: 7,
//                                 itemBuilder: (context, index) {
//                                   return Padding(
//                                     padding:
//                                         EdgeInsets.symmetric(vertical: 8.h),
//                                     child: Card(
//                                       color: AppColors.whiteNormalColour,
//                                       child: SizedBox(
//                                         width: context.width,
//                                         height: 80.h,
//                                         child: Padding(
//                                           padding: EdgeInsets.symmetric(
//                                               horizontal: 16.w, vertical: 16.h),
//                                           child: Column(
//                                             crossAxisAlignment:
//                                                 CrossAxisAlignment.start,
//                                             children: [
//                                               ShimmerEffect(
//                                                 width: 100.w,
//                                                 height: 10.h,
//                                                 color: AppColors
//                                                     .whiteDarkActiveColour,
//                                                 radius: 10.r,
//                                               ),
//                                               SizedBox(
//                                                 height: 10.h,
//                                               ),
//                                               ShimmerEffect(
//                                                 width: 150.w,
//                                                 height: 10.h,
//                                                 color: AppColors
//                                                     .whiteDarkActiveColour,
//                                                 radius: 10.r,
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   );
//                                 });
//                           } else if (state is SessionSlotsInPersonSuccess) {
//                             return SingleChildScrollView(
//                               child: Column(
//                                 children: [
//                                   Padding(
//                                     padding:
//                                         EdgeInsets.symmetric(vertical: 8.h),
//                                     child: _buildDayCard(
//                                         "Monday", state.sessionSlots, 1, 3),
//                                   ),
//                                   Padding(
//                                     padding:
//                                         EdgeInsets.symmetric(vertical: 8.h),
//                                     child: _buildDayCard(
//                                         "Tuesday", state.sessionSlots, 2, 3),
//                                   ),
//                                   Padding(
//                                     padding:
//                                         EdgeInsets.symmetric(vertical: 8.h),
//                                     child: _buildDayCard(
//                                         "Wednesday", state.sessionSlots, 3, 3),
//                                   ),
//                                   Padding(
//                                     padding:
//                                         EdgeInsets.symmetric(vertical: 8.h),
//                                     child: _buildDayCard(
//                                         "Thursday", state.sessionSlots, 4, 3),
//                                   ),
//                                   Padding(
//                                     padding:
//                                         EdgeInsets.symmetric(vertical: 8.h),
//                                     child: _buildDayCard(
//                                         "Friday", state.sessionSlots, 5, 3),
//                                   ),
//                                   Padding(
//                                     padding:
//                                         EdgeInsets.symmetric(vertical: 8.h),
//                                     child: _buildDayCard(
//                                         "Saturday", state.sessionSlots, 6, 3),
//                                   ),
//                                   Padding(
//                                     padding:
//                                         EdgeInsets.symmetric(vertical: 8.h),
//                                     child: _buildDayCard(
//                                         "Sunday", state.sessionSlots, 0, 3),
//                                   ),
//                                 ],
//                               ),
//                             );
//                           } else if (state is SessionSlotsInPersonError) {
//                             return const Center(
//                                 child: Text('Failed To Load Sessions.'));
//                           } else {
//                             return Container();
//                           }
//                         },
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Card _buildDayCard(String day, List<SessionSlotsEntity> allSessionSlots,
//       int dayIndex, int typo) {
//     int index =
//         allSessionSlots.indexWhere((session) => session.day == dayIndex);
//     List<SlotEntity>? slots =
//         index != -1 ? allSessionSlots[index].slots! : null;
//
//     return Card(
//       color: AppColors.primary1Colour,
//       child: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
//         child: Column(
//           children: [
//             Row(
//               children: [
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(day, style: AppTextStyles.nunito16w800.black10),
//                     SizedBox(height: 4.h),
//                     Text(
//                       (slots != null && slots.isNotEmpty)
//                           ? "${DateFormater().convert12Hour(slots.first.scheduleFrom ?? '')} to ${DateFormater().convert12Hour(slots.last.scheduleFrom ?? '')}"
//                           : "__ to __",
//                       style: AppTextStyles.nunito14w400.black10,
//                     ),
//                   ],
//                 ),
//                 Spacer(),
//                 InkWell(
//                   onTap: () => toggleDayView(dayIndex),
//                   // Toggle this day's state
//                   child: SvgPicture.asset(
//                     (isDayExpanded[dayIndex] ?? false)
//                         ? AppMedia.upArrowVector
//                         : AppMedia.downArrowVector,
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(height: 10.h),
//             if (isDayExpanded[dayIndex] ?? false) // Show slots only if expanded
//               ListView.builder(
//                   shrinkWrap: true,
//                   physics: const NeverScrollableScrollPhysics(),
//                   scrollDirection: Axis.vertical,
//                   itemCount:
//                       (slots != null && slots.isNotEmpty) ? slots.length : 0,
//                   itemBuilder: (context, index) {
//                     return _buildTimeSlotRow(slots![index], dayIndex,typo);
//                   }),
//             SizedBox(height: 10.h),
//             if (isDayExpanded[dayIndex] ?? false)
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.end,
//                 children: [
//                   ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(100.r),
//                       ),
//                       backgroundColor: AppColors.primary5Colour,
//                       padding: EdgeInsets.fromLTRB(17.5.w, 14.h, 17.5.w, 14.h),
//                     ),
//                     onPressed: () async {
//                       TimeOfDay? newTime = await showTimePicker(
//                         context: context,
//                         initialTime: TimeOfDay.now(),
//                       );
//
//                       if (newTime != null) {
//                         int startMinutes = newTime.hour * 60 + newTime.minute;
//                         int endMinutes = startMinutes + 30;
//
//                         TimeOfDay endTimeOfDay = TimeOfDay(
//                           hour: (endMinutes ~/ 60) % 24,
//                           minute: endMinutes % 60,
//                         );
//
//                         String formatTime(TimeOfDay time) {
//                           return "${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}:00";
//                         }
//
//                         setState(() {
//                           startTime = formatTime(newTime);
//                           endTime = formatTime(endTimeOfDay);
//                           if (typo == 1) {
//                             addSlotsPreConsultationAPI(dayIndex);
//                           } else if (typo == 2) {
//                             addSlotsAPI(dayIndex);
//                           } else {
//                             addSlotsInPersonAPI(dayIndex);
//                           }
//                         });
//                       }
//                     },
//                     child: Row(
//                       children: [
//                         SvgPicture.asset(
//                           AppMedia.addIcon,
//                           height: 12.h,
//                           width: 12.w,
//                           colorFilter: ColorFilter.mode(
//                               AppColors.whiteLightColour, BlendMode.srcIn),
//                         ),
//                         SizedBox(
//                           width: 8.w,
//                         ),
//                         Text(AppTexts.addMore,
//                             style: AppTextStyles.nunito14w800.white1),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildTimeSlotRow(SlotEntity slotEntity, int index,int typo) {
//     return Row(
//       children: [
//         Padding(
//           padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
//           child: _buildTimeTextField(context, index,
//               DateFormater().convert12Hour(slotEntity.scheduleFrom)),
//         ),
//         SizedBox(width: 8.w),
//         Text('to'),
//         SizedBox(width: 8.w),
//         Padding(
//           padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
//           child: _buildTimeTextField(context, index,
//               DateFormater().convert12Hour(slotEntity.scheduleTo)),
//         ),
//         Spacer(),
//         InkWell(
//             onTap: () {
//
//               if (typo == 1) {
//                 deleteSlotsPreConsultationAPI(index, slotEntity.scheduleFrom, slotEntity.scheduleTo);
//               } else if (typo == 2) {
//                 deleteSlotsAPI(index, slotEntity.scheduleFrom, slotEntity.scheduleTo);
//               } else {
//                 deleteSlotsInPersonAPI(index, slotEntity.scheduleFrom, slotEntity.scheduleTo);
//               }
//
//
//             },
//             child: SvgPicture.asset(
//               AppMedia.icnRemove,
//               height: 24.h,
//               width: 24.w,
//             )),
//       ],
//     );
//   }
//
//   Widget _buildTimeTextField(BuildContext context, int index, String time) {
//     return SizedBox(
//       width: 80.w,
//       child: TextField(
//         enabled: false,
//         style: AppTextStyles.nunito16w400.black10,
//         controller: TextEditingController(text: time),
//         keyboardType: TextInputType.datetime,
//         decoration: InputDecoration(
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(10.r), // Border radius
//           ),
//           enabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(10.r),
//             borderSide:
//                 BorderSide(color: AppColors.whiteDarkColour), // Border color
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(5.r),
//             borderSide: BorderSide(
//                 color: AppColors.whiteDarkColour), // Border color on focus
//           ),
//           contentPadding: EdgeInsets.all(8.0.r),
//         ),
//       ),
//     );
//   }
// }
//
// class TimeSlot {
//   TimeSlot({required this.startTime, required this.endTime});
//
//   TimeOfDay startTime;
//   TimeOfDay endTime;
// }
//
// // List<SessionSlotsEntity> sessionSlots1;


/*
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:therapist/core/constants/media_constants.dart';
import 'package:therapist/core/constants/texts_constants.dart';
import 'package:therapist/core/extentions/context_extensions.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';
import 'package:therapist/core/styles/app_colors.dart';
import 'package:therapist/core/styles/app_text_styles.dart';
import 'package:therapist/features/my_account/domain/entities/session_entity.dart';
import 'package:therapist/features/my_account/presentation/manager/generate_session_slots/generat_session_slot_state.dart';
import 'package:therapist/features/my_account/presentation/manager/session_slots/session_slots_state.dart';

import '../../../../core/common/app/cache_helper.dart';
import '../../../../core/common/widgets/full_screen_loader.dart';
import '../../../../core/common/widgets/shimmer_effect.dart';
import '../../../../core/services/injection/injectiontion_container.dart';
import '../../../../core/utils/date_formater.dart';
import '../manager/delete_in_person_session_slots/delete_in_person_session_bloc.dart';
import '../manager/delete_pre_consultation_session_slots/delete_pre_consultation_session_bloc.dart';
import '../manager/generate_session_slots/generare_session_slot_bloc.dart';
import '../manager/generate_session_slots/generat_session_slot_event.dart';
import '../manager/generate_session_slots_in_person/generate_session_slots_in_person_bloc.dart';
import '../manager/generate_session_slots_pre_consultation/generate_session_slots_pre_consultation_bloc.dart';
import '../manager/session_slots/sessio_slots_event.dart';
import '../manager/session_slots/session_slots_bloc.dart';
import '../manager/session_slots_in_person/session_slots_in_person_bloc.dart';
import '../manager/session_slots_in_person/session_slots_in_person_event.dart';
import '../manager/session_slots_in_person/session_slots_in_person_state.dart';
import '../manager/session_slots_pre_consultation/session_slots_preconsultation_bloc.dart';
import '../manager/session_slots_pre_consultation/session_slots_preconsultation_event.dart';
import '../manager/session_slots_pre_consultation/session_slots_preconsultation_state.dart';

class CalendarScreen extends StatefulWidget {
  static const path = '/calendar';

  const CalendarScreen({super.key});

  @override
  _CalendarScreenState createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  final cacheHelper = sl<CacheHelper>();
  late final String? userId;
  late final String? accessToken;

  Map<int, bool> isDayExpanded = {};
  String startTime = "";
  String endTime = "";
  bool isAffordable = false;

  final List<String> daysOfWeek = ["Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday"];


  @override
  void initState() {
    super.initState();
    userId = cacheHelper.getTherapistId();
    accessToken = cacheHelper.getAccessToken();
    callGetAPIs();
  }

  void callGetAPIs() {
    context.read<SessionSlotsPreconsultationBloc>().add(
        GetSessionSlotsPreconsultationEvent(
            token: accessToken!,
            therapistId: userId!,
            priceType: isAffordable));
    context.read<SessionSlotsBloc>().add(GetSessionSlotsEvent(
        token: accessToken!,
        therapistId: userId!,
        priceType: isAffordable));
    context.read<SessionSlotsInPersonBloc>().add(GetSessionSlotsInPersonEvent(
        token: accessToken!,
        therapistId: userId!,
        priceType: isAffordable));
  }

  void addSlotsAPI(int dayIndex) {
    context.read<GenerateSessionSlotsBloc>().add(GetGenerateSessionSlotsEvent(
        token: accessToken!,
        therapistId: userId!,
        day: dayIndex,
        startTime: startTime,
        endTime: endTime,
        affordable: isAffordable));
  }

  void addSlotsInPersonAPI(int dayIndex) {
    context.read<GenerateSessionSlotsInPersonBloc>().add(
        GetGenerateSessionSlotsInPersonEvent(
            token: accessToken!,
            therapistId: userId!,
            day: dayIndex,
            startTime: startTime,
            endTime: endTime,
            affordable: isAffordable));
  }

  void addSlotsPreConsultationAPI(int dayIndex) {
    context.read<GenerateSessionSlotsPreConsultationBloc>().add(
        GetGenerateSessionSlotsPreConsultationEvent(
            token: accessToken!,
            therapistId: userId!,
            day: dayIndex,
            startTime: startTime,
            endTime: endTime,
            affordable: isAffordable));
  }

  void deleteSlotsAPI(int dayIndex, String delStartTime, String delEndTime) {
    context.read<GenerateSessionSlotsBloc>().add(GetDeleteSessionSlotsEvent(
        token: accessToken!,
        therapistId: userId!,
        day: dayIndex,
        startTime: delStartTime,
        endTime: delEndTime));
  }

  void deleteSlotsInPersonAPI(
      int dayIndex, String delStartTime, String delEndTime) {
    context.read<DeleteInPersonSessionBloc>().add(GetDeleteInPersonSessionEvent(
        token: accessToken!,
        therapistId: userId!,
        day: dayIndex,
        startTime: delStartTime,
        endTime: delEndTime));
  }

  void deleteSlotsPreConsultationAPI(
      int dayIndex, String delStartTime, String delEndTime) {
    context.read<DeletePreConsultationSessionBloc>().add(
        GetDeletePreConsultationSessionEvent(
            token: accessToken!,
            therapistId: userId!,
            day: dayIndex,
            startTime: delStartTime,
            endTime: delEndTime));
  }

  void toggleDayView(int dayIndex) {
    setState(() {
      isDayExpanded[dayIndex] = !(isDayExpanded[dayIndex] ?? false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.whiteLightColour,
        title: Text(
          AppTexts.myAccountCalender,
          style: AppTextStyles.nunito16w800.black10,
        ),
        actions: [
          Text(
            isAffordable ? AppTexts.affordable : AppTexts.standard,
            style: AppTextStyles.nunito12w400.black4,
          ),
          SizedBox(width: 5.w),
          Switch(
            activeColor: AppColors.whiteLightColour,
            activeTrackColor: AppColors.primary3Colour,
            inactiveThumbColor: AppColors.whiteDarkerColour,
            inactiveTrackColor: AppColors.whiteDarkHoverColour,
            value: isAffordable,
            onChanged: (bool value) {
              setState(() {
                isAffordable = value;
              });
              callGetAPIs();
            },
          ),
          SizedBox(width: 10.w),
        ],
      ),
      body: MultiBlocListener(
        listeners: [
          // All your existing BlocListeners
          BlocListener<GenerateSessionSlotsBloc, GenerateSessionSlotsState>(
            listener: (context, state) {
              if (state is GenerateSessionSlotsSuccess || state is DeleteSessionSlotsSuccess) {
                if (Navigator.of(context, rootNavigator: true).canPop()) Navigator.of(context, rootNavigator: true).pop();
                callGetAPIs();
              } else if (state is GenerateSessionSlotsLoading) {
                showDialog(context: context, barrierDismissible: false, builder: (_) => const FullScreenLoader());
              } else if (state is GenerateSessionSlotsError) {
                if (Navigator.of(context, rootNavigator: true).canPop()) Navigator.of(context, rootNavigator: true).pop();
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
              }
            },
          ),
          // Other listeners...
        ],
        child: DefaultTabController(
          length: 3,
          child: Column(
            children: [
              TabBar(
                indicatorColor: AppColors.primary4Colour,
                indicatorSize: TabBarIndicatorSize.tab,
                indicatorWeight: 3.h,
                labelColor: AppColors.blackDarkColour,
                unselectedLabelColor: AppColors.whiteDarkActiveColour,
                dividerColor: Colors.transparent,
                tabs: const [
                  Tab(text: AppTexts.preConsultation),
                  Tab(text: AppTexts.online),
                  Tab(text: AppTexts.inPerson),
                ],
              ),
              Expanded(
                child: Container(
                  color: AppColors.whiteLightColour,
                  child: TabBarView(
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      /// preConsultation
                      _buildTabContent<SessionSlotsPreconsultationBloc, SessionSlotsPreconsultationState>(1),
                      /// online
                      _buildTabContent<SessionSlotsBloc, SessionSlotsState>(2),
                      /// inPerson
                      _buildTabContent<SessionSlotsInPersonBloc, SessionSlotsInPersonState>(3),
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

  // Generic helper to build each tab's content
  Widget _buildTabContent<B extends Bloc<dynamic, S>, S>(int type) {
    return BlocBuilder<B, S>(
      builder: (context, state) {
        if (state is SessionSlotsPreconsultationLoading ||
            state is SessionSlotsLoading ||
            state is SessionSlotsInPersonLoading) {
          return _buildShimmerView();
        }

        List<SessionSlotsEntity> sessionSlots = [];
        if (state is SessionSlotsPreconsultationSuccess) {
          sessionSlots = state.sessionSlots;
        } else if (state is SessionSlotsSuccess) {
          sessionSlots = state.sessionSlots;
        } else if (state is SessionSlotsInPersonSuccess) {
          sessionSlots = state.sessionSlots;
        }

        // On Error state, we still build the UI but with empty slots
        // This ensures the user can still add new slots even if the API fails

        return ListView.builder(
          padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
          itemCount: daysOfWeek.length,
          itemBuilder: (context, index) {
            // Sunday is 0, but our list starts with Sunday. API uses 1-6 for Mon-Sat and 0 for Sun.
            // We need to map our list index to the API's day index.
            int dayIndex = (index == 0) ? 0 : index; // Sunday maps to 0, others map directly for now
            if(index > 0) dayIndex = index; // Mon=1, Tue=2...
            if(index == 0) dayIndex = 0; // Sun=0. API has Sun=0, Mon=1...Sat=6. But our list is Sun, Mon, Tue...

            // Correct day mapping: Our list: Sun(0), Mon(1)...Sat(6). API: Sun(0), Mon(1)...Sat(6)
            int apiDayIndex = (index == 0) ? 0 : index; // This is now incorrect
            // Correct mapping: List[0]=Sun(API 0), List[1]=Mon(API 1), ... List[6]=Sat(API 6)
            int correctApiDayIndex = index == 0 ? 0 : index;
            // Days of week list starts with Sunday. Let's make it Monday-Sunday to match API logic 1-6 and 0
            final dayOrder = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"];
            final dayName = dayOrder[index];
            final apiDay = (index + 1) % 7; // Monday=1, ..., Saturday=6, Sunday=0


            return Padding(
              padding: EdgeInsets.symmetric(vertical: 4.h),
              child: _buildDayCard(dayName, sessionSlots, apiDay, type),
            );
          },
        );
      },
    );
  }

  // Shimmer View for loading state
  Widget _buildShimmerView() {
    return ListView.builder(
        padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
        itemCount: 7,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 4.h),
            child: Card(
              color: AppColors.whiteNormalColour,
              child: SizedBox(
                width: context.width,
                height: 80.h,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ShimmerEffect(
                        width: 100.w,
                        height: 15.h,
                        color: AppColors.whiteDarkActiveColour,
                        radius: 10.r,
                      ),
                      SizedBox(height: 10.h),
                      ShimmerEffect(
                        width: 180.w,
                        height: 12.h,
                        color: AppColors.whiteDarkActiveColour,
                        radius: 10.r,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        });
  }


  Card _buildDayCard(String day, List<SessionSlotsEntity> allSessionSlots,
      int dayIndex, int typo) {
    int index =
    allSessionSlots.indexWhere((session) => session.day == dayIndex);
    List<SlotEntity>? slots =
    index != -1 ? allSessionSlots[index].slots : null;

    return Card(
      color: AppColors.primary1Colour,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Column(
          children: [
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(day, style: AppTextStyles.nunito16w800.black10),
                    SizedBox(height: 4.h),
                    Text(
                      (slots != null && slots.isNotEmpty)
                          ? "${DateFormater().convert12Hour(slots.first.scheduleFrom)} to ${DateFormater().convert12Hour(slots.last.scheduleTo)}"
                          : "Not Available",
                      style: AppTextStyles.nunito14w400.black10,
                    ),
                  ],
                ),
                Spacer(),
                InkWell(
                  onTap: () => toggleDayView(dayIndex),
                  child: SvgPicture.asset(
                    (isDayExpanded[dayIndex] ?? false)
                        ? AppMedia.upArrowVector
                        : AppMedia.downArrowVector,
                  ),
                ),
              ],
            ),
            if (isDayExpanded[dayIndex] ?? false) ...[
              Divider(height: 20.h, color: AppColors.whiteDarkerColour),
              if (slots == null || slots.isEmpty)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 20.h),
                  child: Text(
                    "No slots available for this day.",
                    style: AppTextStyles.nunito14w600.white9,
                  ),
                )
              else
                ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: slots.length,
                    itemBuilder: (context, index) {
                      return _buildTimeSlotRow(slots[index], dayIndex, typo);
                    }),
              SizedBox(height: 10.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                      backgroundColor: AppColors.primary5Colour,
                      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 14.h),
                    ),
                    onPressed: () async {
                      TimeOfDay? newTime = await showTimePicker(
                        context: context,
                        initialTime: TimeOfDay.now(),
                      );

                      if (newTime != null) {
                        int startMinutes = newTime.hour * 60 + newTime.minute;
                        int endMinutes = startMinutes + 30;

                        TimeOfDay endTimeOfDay = TimeOfDay(
                          hour: (endMinutes ~/ 60) % 24,
                          minute: endMinutes % 60,
                        );

                        String formatTime(TimeOfDay time) {
                          return "${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}:00";
                        }

                        setState(() {
                          startTime = formatTime(newTime);
                          endTime = formatTime(endTimeOfDay);
                          if (typo == 1) {
                            addSlotsPreConsultationAPI(dayIndex);
                          } else if (typo == 2) {
                            addSlotsAPI(dayIndex);
                          } else {
                            addSlotsInPersonAPI(dayIndex);
                          }
                        });
                      }
                    },
                    child: Row(
                      children: [
                        SvgPicture.asset(
                          AppMedia.addIcon,
                          height: 12.h,
                          width: 12.w,
                          colorFilter: ColorFilter.mode(
                              AppColors.whiteLightColour, BlendMode.srcIn),
                        ),
                        SizedBox(width: 8.w),
                        Text(AppTexts.addMore,
                            style: AppTextStyles.nunito14w800.white1),
                      ],
                    ),
                  ),
                ],
              ),
            ]
          ],
        ),
      ),
    );
  }

  Widget _buildTimeSlotRow(SlotEntity slotEntity, int index, int typo) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        children: [
          _buildTimeTextField(context, index,
              DateFormater().convert12Hour(slotEntity.scheduleFrom)),
          SizedBox(width: 8.w),
          Text('to', style: AppTextStyles.nunito14w400.black10),
          SizedBox(width: 8.w),
          _buildTimeTextField(context, index,
              DateFormater().convert12Hour(slotEntity.scheduleTo)),
          Spacer(),
          InkWell(
              onTap: () {
                if (typo == 1) {
                  deleteSlotsPreConsultationAPI(
                      index, slotEntity.scheduleFrom, slotEntity.scheduleTo);
                } else if (typo == 2) {
                  deleteSlotsAPI(
                      index, slotEntity.scheduleFrom, slotEntity.scheduleTo);
                } else {
                  deleteSlotsInPersonAPI(
                      index, slotEntity.scheduleFrom, slotEntity.scheduleTo);
                }
              },
              child: SvgPicture.asset(
                AppMedia.icnRemove,
                height: 24.h,
                width: 24.w,
              )),
        ],
      ),
    );
  }

  Widget _buildTimeTextField(BuildContext context, int index, String time) {
    return SizedBox(
      width: 100.w, // Increased width for better visibility
      child: TextField(
        enabled: false,
        textAlign: TextAlign.center,
        style: AppTextStyles.nunito14w600.black10,
        controller: TextEditingController(text: time),
        decoration: InputDecoration(
          filled: true,
          fillColor: AppColors.whiteLightColour,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide.none,
          ),
          contentPadding: EdgeInsets.symmetric(vertical: 8.h),
        ),
      ),
    );
  }
}*/



import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:therapist/core/constants/media_constants.dart';
import 'package:therapist/core/constants/texts_constants.dart';
import 'package:therapist/core/extentions/context_extensions.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';
import 'package:therapist/core/styles/app_colors.dart';
import 'package:therapist/core/styles/app_text_styles.dart';
import 'package:therapist/features/my_account/domain/entities/session_entity.dart';
import 'package:therapist/features/my_account/presentation/manager/generate_session_slots/generat_session_slot_state.dart';
import 'package:therapist/features/my_account/presentation/manager/session_slots/session_slots_state.dart';

import '../../../../core/common/app/cache_helper.dart';
import '../../../../core/common/widgets/full_screen_loader.dart';
import '../../../../core/common/widgets/shimmer_effect.dart';
import '../../../../core/services/injection/injectiontion_container.dart';
import '../../../../core/utils/date_formater.dart';
import '../manager/delete_in_person_session_slots/delete_in_person_session_bloc.dart';
import '../manager/delete_pre_consultation_session_slots/delete_pre_consultation_session_bloc.dart';
import '../manager/generate_session_slots/generare_session_slot_bloc.dart';
import '../manager/generate_session_slots/generat_session_slot_event.dart';
import '../manager/generate_session_slots_in_person/generate_session_slots_in_person_bloc.dart';
import '../manager/generate_session_slots_pre_consultation/generate_session_slots_pre_consultation_bloc.dart';
import '../manager/session_slots/sessio_slots_event.dart';
import '../manager/session_slots/session_slots_bloc.dart';
import '../manager/session_slots_in_person/session_slots_in_person_bloc.dart';
import '../manager/session_slots_in_person/session_slots_in_person_event.dart';
import '../manager/session_slots_in_person/session_slots_in_person_state.dart';
import '../manager/session_slots_pre_consultation/session_slots_preconsultation_bloc.dart';
import '../manager/session_slots_pre_consultation/session_slots_preconsultation_event.dart';
import '../manager/session_slots_pre_consultation/session_slots_preconsultation_state.dart';

class CalendarScreen extends StatefulWidget {
  static const path = '/calendar';

  const CalendarScreen({super.key});

  @override
  _CalendarScreenState createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  final cacheHelper = sl<CacheHelper>();
  late final String? userId;
  late final String? accessToken;

  Map<int, bool> isDayExpanded = {};
  String startTime = "";
  String endTime = "";
  bool isAffordable = false;

  final List<String> daysOfWeek = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"];

  @override
  void initState() {
    super.initState();
    userId = cacheHelper.getTherapistId();
    accessToken = cacheHelper.getAccessToken();
    callGetAPIs();
  }

  void callGetAPIs() {
    context.read<SessionSlotsPreconsultationBloc>().add(
        GetSessionSlotsPreconsultationEvent(
            token: accessToken!,
            therapistId: userId!,
            priceType: isAffordable));
    context.read<SessionSlotsBloc>().add(GetSessionSlotsEvent(
        token: accessToken!,
        therapistId: userId!,
        priceType: isAffordable));
    context.read<SessionSlotsInPersonBloc>().add(GetSessionSlotsInPersonEvent(
        token: accessToken!,
        therapistId: userId!,
        priceType: isAffordable));
  }

  void addSlotsAPI(int dayIndex) {
    context.read<GenerateSessionSlotsBloc>().add(GetGenerateSessionSlotsEvent(
        token: accessToken!,
        therapistId: userId!,
        day: dayIndex,
        startTime: startTime,
        endTime: endTime,
        affordable: isAffordable));
  }

  void addSlotsInPersonAPI(int dayIndex) {
    context.read<GenerateSessionSlotsInPersonBloc>().add(
        GetGenerateSessionSlotsInPersonEvent(
            token: accessToken!,
            therapistId: userId!,
            day: dayIndex,
            startTime: startTime,
            endTime: endTime,
            affordable: isAffordable));
  }

  void addSlotsPreConsultationAPI(int dayIndex) {
    context.read<GenerateSessionSlotsPreConsultationBloc>().add(
        GetGenerateSessionSlotsPreConsultationEvent(
            token: accessToken!,
            therapistId: userId!,
            day: dayIndex,
            startTime: startTime,
            endTime: endTime,
            affordable: isAffordable));
  }

  void deleteSlotsAPI(int dayIndex, String delStartTime, String delEndTime) {
    context.read<GenerateSessionSlotsBloc>().add(GetDeleteSessionSlotsEvent(
        token: accessToken!,
        therapistId: userId!,
        day: dayIndex,
        startTime: delStartTime,
        endTime: delEndTime));
  }

  void deleteSlotsInPersonAPI(
      int dayIndex, String delStartTime, String delEndTime) {
    context.read<DeleteInPersonSessionBloc>().add(GetDeleteInPersonSessionEvent(
        token: accessToken!,
        therapistId: userId!,
        day: dayIndex,
        startTime: delStartTime,
        endTime: delEndTime));
  }

  void deleteSlotsPreConsultationAPI(
      int dayIndex, String delStartTime, String delEndTime) {
    context.read<DeletePreConsultationSessionBloc>().add(
        GetDeletePreConsultationSessionEvent(
            token: accessToken!,
            therapistId: userId!,
            day: dayIndex,
            startTime: delStartTime,
            endTime: delEndTime));
  }

  void toggleDayView(int dayIndex) {
    setState(() {
      isDayExpanded[dayIndex] = !(isDayExpanded[dayIndex] ?? false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.whiteLightColour,
        title: Text(
          AppTexts.myAccountCalender,
          style: AppTextStyles.nunito16w800.black10,
        ),
        actions: [
          Text(
            isAffordable ? AppTexts.affordable : AppTexts.standard,
            style: AppTextStyles.nunito12w400.black4,
          ),
          SizedBox(width: 5.w),
          Switch(
            activeColor: AppColors.whiteLightColour,
            activeTrackColor: AppColors.primary3Colour,
            inactiveThumbColor: AppColors.whiteDarkerColour,
            inactiveTrackColor: AppColors.whiteDarkHoverColour,
            value: isAffordable,
            onChanged: (bool value) {
              setState(() {
                isAffordable = value;
              });
              callGetAPIs();
            },
          ),
          SizedBox(width: 10.w),
        ],
      ),
      body: MultiBlocListener(
        listeners: [
          // --- THE FIX IS HERE: COMBINED LISTENER FOR ALL SUCCESS STATES ---
          BlocListener<GenerateSessionSlotsBloc, GenerateSessionSlotsState>(
            listener: (context, state) {
              // Listen for BOTH Add and Delete success states
              if (state is GenerateSessionSlotsSuccess || state is DeleteSessionSlotsSuccess) {
                if (Navigator.of(context, rootNavigator: true).canPop()) Navigator.of(context, rootNavigator: true).pop();
                callGetAPIs();
              } else if (state is GenerateSessionSlotsLoading) {
                showDialog(context: context, barrierDismissible: false, builder: (_) => const FullScreenLoader());
              } else if (state is GenerateSessionSlotsError) {
                if (Navigator.of(context, rootNavigator: true).canPop()) Navigator.of(context, rootNavigator: true).pop();
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
              }
            },
          ),
          BlocListener<GenerateSessionSlotsPreConsultationBloc, GenerateSessionSlotsPreConsultationState>(
            listener: (context, state) {
              if (state is GenerateSessionSlotsPreConsultationSuccess) {
                if (Navigator.of(context, rootNavigator: true).canPop()) Navigator.of(context, rootNavigator: true).pop();
                callGetAPIs();
              } else if (state is GenerateSessionSlotsPreConsultationLoading) {
                showDialog(context: context, barrierDismissible: false, builder: (_) => const FullScreenLoader());
              } else if (state is GenerateSessionSlotsPreConsultationError) {
                if (Navigator.of(context, rootNavigator: true).canPop()) Navigator.of(context, rootNavigator: true).pop();
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
              }
            },
          ),
          BlocListener<GenerateSessionSlotsInPersonBloc, GenerateSessionSlotsInPersonState>(
            listener: (context, state) {
              if (state is GenerateSessionSlotsInPersonSuccess) {
                if (Navigator.of(context, rootNavigator: true).canPop()) Navigator.of(context, rootNavigator: true).pop();
                callGetAPIs();
              } else if (state is GenerateSessionSlotsInPersonLoading) {
                showDialog(context: context, barrierDismissible: false, builder: (_) => const FullScreenLoader());
              } else if (state is GenerateSessionSlotsInPersonError) {
                if (Navigator.of(context, rootNavigator: true).canPop()) Navigator.of(context, rootNavigator: true).pop();
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
              }
            },
          ),
          BlocListener<DeleteInPersonSessionBloc, DeleteInPersonSessionState>(
            listener: (context, state) {
              if (state is DeleteSessionSlotsInPersonSuccess) {
                if (Navigator.of(context, rootNavigator: true).canPop()) Navigator.of(context, rootNavigator: true).pop();
                callGetAPIs();
              } else if (state is DeleteSessionSlotsInPersonLoading) {
                showDialog(context: context, barrierDismissible: false, builder: (_) => const FullScreenLoader());
              } else if (state is DeleteSessionSlotsInPersonError) {
                if (Navigator.of(context, rootNavigator: true).canPop()) Navigator.of(context, rootNavigator: true).pop();
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
              }
            },
          ),
          BlocListener<DeletePreConsultationSessionBloc, DeletePreConsultationSessionState>(
            listener: (context, state) {
              if (state is DeleteSessionSlotsPreConsultationSuccess) {
                if (Navigator.of(context, rootNavigator: true).canPop()) Navigator.of(context, rootNavigator: true).pop();
                callGetAPIs();
              } else if (state is DeleteSessionSlotsPreConsultationLoading) {
                showDialog(context: context, barrierDismissible: false, builder: (_) => const FullScreenLoader());
              } else if (state is DeleteSessionSlotsPreConsultationError) {
                if (Navigator.of(context, rootNavigator: true).canPop()) Navigator.of(context, rootNavigator: true).pop();
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
              }
            },
          ),
        ],
        child: DefaultTabController(
          length: 3,
          child: Column(
            children: [
              TabBar(
                indicatorColor: AppColors.primary4Colour,
                indicatorSize: TabBarIndicatorSize.tab,
                indicatorWeight: 3.h,
                labelColor: AppColors.blackDarkColour,
                unselectedLabelColor: AppColors.whiteDarkActiveColour,
                dividerColor: Colors.transparent,
                tabs: const [
                  Tab(text: AppTexts.preConsultation),
                  Tab(text: AppTexts.online),
                  Tab(text: AppTexts.inPerson),
                ],
              ),
              Expanded(
                child: Container(
                  color: AppColors.whiteLightColour,
                  child: TabBarView(
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      _buildTabContent<SessionSlotsPreconsultationBloc, SessionSlotsPreconsultationState>(1),
                      _buildTabContent<SessionSlotsBloc, SessionSlotsState>(2),
                      _buildTabContent<SessionSlotsInPersonBloc, SessionSlotsInPersonState>(3),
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

  Widget _buildTabContent<B extends Bloc<dynamic, S>, S>(int type) {
    return BlocBuilder<B, S>(
      builder: (context, state) {
        if (state is SessionSlotsPreconsultationLoading ||
            state is SessionSlotsLoading ||
            state is SessionSlotsInPersonLoading) {
          return _buildShimmerView();
        }

        List<SessionSlotsEntity> sessionSlots = [];
        if (state is SessionSlotsPreconsultationSuccess) {
          sessionSlots = state.sessionSlots;
        } else if (state is SessionSlotsSuccess) {
          sessionSlots = state.sessionSlots;
        } else if (state is SessionSlotsInPersonSuccess) {
          sessionSlots = state.sessionSlots;
        }

        return ListView.builder(
          padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
          itemCount: daysOfWeek.length,
          itemBuilder: (context, index) {
            final dayName = daysOfWeek[index];
            final apiDay = (index + 1) % 7; // Monday=1, ..., Saturday=6, Sunday=0

            return Padding(
              padding: EdgeInsets.symmetric(vertical: 4.h),
              child: _buildDayCard(dayName, sessionSlots, apiDay, type),
            );
          },
        );
      },
    );
  }

  Widget _buildShimmerView() {
    return ListView.builder(
        padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
        itemCount: 7,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 4.h),
            child: Card(
              color: AppColors.whiteNormalColour,
              child: SizedBox(
                width: context.width,
                height: 80.h,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ShimmerEffect(
                        width: 100.w,
                        height: 15.h,
                        color: AppColors.whiteDarkActiveColour,
                        radius: 10.r,
                      ),
                      SizedBox(height: 10.h),
                      ShimmerEffect(
                        width: 180.w,
                        height: 12.h,
                        color: AppColors.whiteDarkActiveColour,
                        radius: 10.r,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        });
  }

  Card _buildDayCard(String day, List<SessionSlotsEntity> allSessionSlots,
      int dayIndex, int typo) {
    int index =
    allSessionSlots.indexWhere((session) => session.day == dayIndex);
    List<SlotEntity>? slots =
    index != -1 ? allSessionSlots[index].slots : null;

    return Card(
      color: AppColors.primary1Colour,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Column(
          children: [
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(day, style: AppTextStyles.nunito16w800.black10),
                    SizedBox(height: 4.h),
                    Text(
                      (slots != null && slots.isNotEmpty)
                          ? "${DateFormater().convert12Hour(slots.first.scheduleFrom)} to ${DateFormater().convert12Hour(slots.last.scheduleTo)}"
                          : "Not Available",
                      style: AppTextStyles.nunito14w400.black10,
                    ),
                  ],
                ),
                Spacer(),
                InkWell(
                  onTap: () => toggleDayView(dayIndex),
                  child: SvgPicture.asset(
                    (isDayExpanded[dayIndex] ?? false)
                        ? AppMedia.upArrowVector
                        : AppMedia.downArrowVector,
                  ),
                ),
              ],
            ),
            if (isDayExpanded[dayIndex] ?? false) ...[
              Divider(height: 20.h, color: AppColors.whiteDarkerColour),
              if (slots == null || slots.isEmpty)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 20.h),
                  child: Text(
                    "No slots available for this day.",
                    style: AppTextStyles.nunito14w600.white9,
                  ),
                )
              else
                ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: slots.length,
                    itemBuilder: (context, index) {
                      return _buildTimeSlotRow(slots[index], dayIndex, typo);
                    }),
              SizedBox(height: 10.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                      backgroundColor: AppColors.primary5Colour,
                      padding: EdgeInsets.symmetric(
                          horizontal: 18.w, vertical: 14.h),
                    ),
                    onPressed: () async {
                      TimeOfDay? newTime = await showTimePicker(
                        context: context,
                        initialTime: TimeOfDay.now(),
                      );

                      if (newTime != null) {
                        int startMinutes = newTime.hour * 60 + newTime.minute;
                        int endMinutes = startMinutes + 30;

                        TimeOfDay endTimeOfDay = TimeOfDay(
                          hour: (endMinutes ~/ 60) % 24,
                          minute: endMinutes % 60,
                        );

                        String formatTime(TimeOfDay time) {
                          return "${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}:00";
                        }

                        setState(() {
                          startTime = formatTime(newTime);
                          endTime = formatTime(endTimeOfDay);
                          if (typo == 1) {
                            addSlotsPreConsultationAPI(dayIndex);
                          } else if (typo == 2) {
                            addSlotsAPI(dayIndex);
                          } else {
                            addSlotsInPersonAPI(dayIndex);
                          }
                        });
                      }
                    },
                    child: Row(
                      children: [
                        SvgPicture.asset(
                          AppMedia.addIcon,
                          height: 12.h,
                          width: 12.w,
                          colorFilter: ColorFilter.mode(
                              AppColors.whiteLightColour, BlendMode.srcIn),
                        ),
                        SizedBox(width: 8.w),
                        Text(AppTexts.addMore,
                            style: AppTextStyles.nunito14w800.white1),
                      ],
                    ),
                  ),
                ],
              ),
            ]
          ],
        ),
      ),
    );
  }

  Widget _buildTimeSlotRow(SlotEntity slotEntity, int index, int typo) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        children: [
          _buildTimeTextField(
              context, DateFormater().convert12Hour(slotEntity.scheduleFrom)),
          SizedBox(width: 8.w),
          Text('to', style: AppTextStyles.nunito14w400.black10),
          SizedBox(width: 8.w),
          _buildTimeTextField(
              context, DateFormater().convert12Hour(slotEntity.scheduleTo)),
          Spacer(),
          InkWell(
              onTap: () {
                if (typo == 1) {
                  deleteSlotsPreConsultationAPI(
                      index, slotEntity.scheduleFrom, slotEntity.scheduleTo);
                } else if (typo == 2) {
                  deleteSlotsAPI(
                      index, slotEntity.scheduleFrom, slotEntity.scheduleTo);
                } else {
                  deleteSlotsInPersonAPI(
                      index, slotEntity.scheduleFrom, slotEntity.scheduleTo);
                }
              },
              child: SvgPicture.asset(
                AppMedia.icnRemove,
                height: 24.h,
                width: 24.w,
              )),
        ],
      ),
    );
  }

  Widget _buildTimeTextField(BuildContext context, String time) {
    return SizedBox(
      width: 100.w,
      child: TextField(
        enabled: false,
        textAlign: TextAlign.center,
        style: AppTextStyles.nunito14w600.black10,
        controller: TextEditingController(text: time),
        decoration: InputDecoration(
          filled: true,
          fillColor: AppColors.whiteLightColour,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide.none,
          ),
          contentPadding: EdgeInsets.symmetric(vertical: 8.h),
        ),
      ),
    );
  }
}