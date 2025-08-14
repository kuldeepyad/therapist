//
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
// import 'package:therapist/features/my_account/domain/entities/all_slots_entity.dart';
// import 'package:therapist/features/my_account/domain/entities/slot_entity.dart';
// import 'package:therapist/features/my_account/presentation/manager/slots/slots_bloc.dart';
//
// import '../../../../core/common/app/cache_helper.dart';
// import '../../../../core/common/widgets/full_screen_loader.dart';
// import '../../../../core/common/widgets/shimmer_effect.dart';
// import '../../../../core/services/injection/injectiontion_container.dart';
// import '../../../../core/utils/date_formater.dart';
//
// /// Provides the SlotsBloc to the CalendarScreen.
// class CalendarScreenProvider extends StatelessWidget {
//   const CalendarScreenProvider({super.key});
//   static const path = '/calendar';
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) => sl<SlotsBloc>(),
//       child: const CalendarScreen(),
//     );
//   }
// }
//
// /// The main UI for managing therapist slots.
// class CalendarScreen extends StatefulWidget {
//   const CalendarScreen({super.key});
//
//   @override
//   _CalendarScreenState createState() => _CalendarScreenState();
// }
//
// class _CalendarScreenState extends State<CalendarScreen>
//     with SingleTickerProviderStateMixin {
//   final cacheHelper = sl<CacheHelper>();
//   late final String userId;
//   late final String accessToken;
//   late final TabController _tabController;
//
//   Map<int, bool> isDayExpanded = {};
//   bool isAffordable = false;
//
//   // For display purposes, in a user-friendly order.
//   final List<DayOfWeek> dayDisplayOrder = [
//     DayOfWeek.monday,
//     DayOfWeek.tuesday,
//     DayOfWeek.wednesday,
//     DayOfWeek.thursday,
//     DayOfWeek.friday,
//     DayOfWeek.saturday,
//     DayOfWeek.sunday,
//   ];
//
//   @override
//   void initState() {
//     super.initState();
//     userId = cacheHelper.getTherapistId()!;
//     accessToken = cacheHelper.getAccessToken()!;
//     _tabController = TabController(length: 3, vsync: this);
//
//     // Add a listener to fetch data whenever the tab changes.
//     _tabController.addListener(() {
//       if (_tabController.indexIsChanging) {
//         _fetchSlotsForCurrentTab();
//       }
//     });
//
//     // Initial data fetch for the first tab.
//     _fetchSlotsForCurrentTab();
//   }
//
//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }
//
//   /// Determines the current tab and switch state, then dispatches a single event to fetch slots.
//   void _fetchSlotsForCurrentTab() {
//     final sessionType = _getSessionTypeForIndex(_tabController.index);
//     final appointmentType = isAffordable ? 'affordable' : 'session';
//
//     context.read<SlotsBloc>().add(FetchSlotsEvent(
//       token: accessToken,
//       therapistId: userId,
//       sessionType: sessionType,
//       appointmentType: appointmentType,
//     ));
//   }
//
//   /// Dispatches an event to create a new slot.
//   void _createSlot(DayOfWeek day, String startTime, String endTime) {
//     final sessionType = _getSessionTypeForIndex(_tabController.index);
//     final appointmentType = isAffordable ? 'affordable' : 'session';
//
//     context.read<SlotsBloc>().add(CreateSlotEvent(
//       token: accessToken,
//       therapistId: userId,
//       day: day.index, // The enum index is already correct (0=Sun, 1=Mon...)
//       startTime: startTime,
//       endTime: endTime,
//       sessionType: sessionType,
//       appointmentType: appointmentType,
//     ));
//   }
//
//   /// Dispatches an event to delete a slot.
//   void _deleteSlot(SlotEntity slot) {
//     final sessionType = _getSessionTypeForIndex(_tabController.index);
//     final appointmentType = isAffordable ? 'affordable' : 'session';
//
//     context.read<SlotsBloc>().add(DeleteSlotEvent(
//       token: accessToken,
//       therapistId: userId,
//       day: slot.dayOfWeek.index,
//       startTime: slot.startTime,
//       endTime: slot.endTime,
//       sessionType: sessionType,
//       appointmentType: appointmentType,
//     ));
//   }
//
//   /// Helper to map tab index to session type string.
//   String _getSessionTypeForIndex(int index) {
//     switch (index) {
//       case 0:
//         return 'preconsultation';
//       case 1:
//         return 'online';
//       case 2:
//         return 'inperson';
//       default:
//         return 'online';
//     }
//   }
//
//   void toggleDayView(DayOfWeek day) {
//     // Use the enum's index for a stable key.
//     setState(() {
//       isDayExpanded[day.index] = !(isDayExpanded[day.index] ?? false);
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: AppColors.whiteLightColour,
//         title: Text(AppTexts.myAccountCalender, style: AppTextStyles.nunito16w800.black10),
//         actions: [
//           Text(isAffordable ? AppTexts.affordable : AppTexts.standard, style: AppTextStyles.nunito12w400.black4),
//           SizedBox(width: 5.w),
//           Switch(
//             activeColor: AppColors.whiteLightColour,
//             activeTrackColor: AppColors.primary3Colour,
//             inactiveThumbColor: AppColors.whiteDarkerColour,
//             inactiveTrackColor: AppColors.whiteDarkHoverColour,
//             value: isAffordable,
//             onChanged: (bool value) {
//               setState(() { isAffordable = value; });
//               _fetchSlotsForCurrentTab(); // Refetch data when switch changes
//             },
//           ),
//           SizedBox(width: 10.w),
//         ],
//       ),
//       body: BlocConsumer<SlotsBloc, SlotsState>(
//         listener: (context, state) {
//           if (state is SlotActionLoading) {
//             showDialog(context: context, barrierDismissible: false, builder: (_) => const FullScreenLoader());
//           } else if (state is SlotActionSuccess) {
//             if (Navigator.of(context, rootNavigator: true).canPop()) {
//               Navigator.of(context, rootNavigator: true).pop();
//             }
//             ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message ?? 'Success!')));
//             _fetchSlotsForCurrentTab(); // Refresh the list after success
//           } else if (state is SlotActionFailure) {
//             if (Navigator.of(context, rootNavigator: true).canPop()) {
//               Navigator.of(context, rootNavigator: true).pop();
//             }
//             ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
//           }
//         },
//         builder: (context, state) {
//           return Column(
//             children: [
//               TabBar(
//                 controller: _tabController,
//                 indicatorColor: AppColors.primary4Colour,
//                 indicatorSize: TabBarIndicatorSize.tab,
//                 indicatorWeight: 3.h,
//                 labelColor: AppColors.blackDarkColour,
//                 unselectedLabelColor: AppColors.whiteDarkActiveColour,
//                 dividerColor: Colors.transparent,
//                 tabs: const [
//                   Tab(text: AppTexts.preConsultation),
//                   Tab(text: AppTexts.online),
//                   Tab(text: AppTexts.inPerson),
//                 ],
//               ),
//               Expanded(
//                 child: Container(
//                   color: AppColors.whiteLightColour,
//                   child: Builder(
//                     builder: (context) {
//                       if (state is SlotsLoading) {
//                         return _buildShimmerView();
//                       }
//                       if (state is SlotsError) {
//                         return Center(
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Text(state.message),
//                               ElevatedButton(onPressed: _fetchSlotsForCurrentTab, child: const Text('Retry'))
//                             ],
//                           ),
//                         );
//                       }
//                       if (state is SlotsLoaded) {
//                         return _buildTabContent(state.allSlots);
//                       }
//                       // For initial and action states, show a shimmer or empty view
//                       return _buildShimmerView();
//                     },
//                   ),
//                 ),
//               ),
//             ],
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _buildTabContent(AllSlotsEntity allSlots) {
//     return ListView.builder(
//       padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
//       itemCount: dayDisplayOrder.length,
//       itemBuilder: (context, index) {
//         final day = dayDisplayOrder[index];
//         final slotsForDay = allSlots.slotsByDay[day] ?? [];
//
//         return Padding(
//           padding: EdgeInsets.symmetric(vertical: 4.h),
//           child: _buildDayCard(day, slotsForDay),
//         );
//       },
//     );
//   }
//
//   Widget _buildShimmerView() {
//     return ListView.builder(
//       padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
//       itemCount: 7,
//       itemBuilder: (context, index) {
//         return Padding(
//           padding: EdgeInsets.symmetric(vertical: 4.h),
//           child: Card(
//             color: AppColors.whiteNormalColour,
//             child: SizedBox(
//               width: context.width,
//               height: 80.h,
//               child: Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     ShimmerEffect(width: 100.w, height: 15.h),
//                     SizedBox(height: 10.h),
//                     ShimmerEffect(width: 180.w, height: 12.h),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   Card _buildDayCard(DayOfWeek day, List<SlotEntity> slots) {
//     return Card(
//       color: AppColors.primary1Colour,
//       elevation: 2,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
//       child: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
//         child: Column(
//           children: [
//             Row(
//               children: [
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(day.name[0].toUpperCase() + day.name.substring(1), style: AppTextStyles.nunito16w800.black10),
//                     SizedBox(height: 4.h),
//                     Text(
//                       slots.isNotEmpty
//                           ? "${DateFormater().convert12Hour(slots.first.startTime)} to ${DateFormater().convert12Hour(slots.last.endTime)}"
//                           : "Not Available",
//                       style: AppTextStyles.nunito14w400.black10,
//                     ),
//                   ],
//                 ),
//                 const Spacer(),
//                 InkWell(
//                   onTap: () => toggleDayView(day),
//                   child: SvgPicture.asset(
//                     (isDayExpanded[day.index] ?? false)
//                         ? AppMedia.upArrowVector
//                         : AppMedia.downArrowVector,
//                   ),
//                 ),
//               ],
//             ),
//             if (isDayExpanded[day.index] ?? false) ...[
//               Divider(height: 20.h, color: AppColors.whiteDarkerColour),
//               if (slots.isEmpty)
//                 Padding(
//                   padding: EdgeInsets.symmetric(vertical: 20.h),
//                   child: Text("No slots available for this day.", style: AppTextStyles.nunito14w600.white9),
//                 )
//               else
//                 ListView.builder(
//                   shrinkWrap: true,
//                   physics: const NeverScrollableScrollPhysics(),
//                   itemCount: slots.length,
//                   itemBuilder: (context, index) {
//                     return _buildTimeSlotRow(slots[index]);
//                   },
//                 ),
//               SizedBox(height: 10.h),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.end,
//                 children: [
//                   ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100.r)),
//                       backgroundColor: AppColors.primary5Colour,
//                       padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 14.h),
//                     ),
//                     onPressed: () async {
//                       TimeOfDay? newTime = await showTimePicker(context: context, initialTime: TimeOfDay.now());
//                       if (newTime != null) {
//                         int startMinutes = newTime.hour * 60 + newTime.minute;
//                         int endMinutes = startMinutes + 30;
//                         TimeOfDay endTimeOfDay = TimeOfDay(hour: (endMinutes ~/ 60) % 24, minute: endMinutes % 60);
//                         String formatTime(TimeOfDay time) => "${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}";
//                         _createSlot(day, formatTime(newTime), formatTime(endTimeOfDay));
//                       }
//                     },
//                     child: Row(
//                       children: [
//                         SvgPicture.asset(AppMedia.addIcon, height: 12.h, width: 12.w, colorFilter: ColorFilter.mode(AppColors.whiteLightColour, BlendMode.srcIn)),
//                         SizedBox(width: 8.w),
//                         Text(AppTexts.addMore, style: AppTextStyles.nunito14w800.white1),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ]
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildTimeSlotRow(SlotEntity slot) {
//     return Padding(
//       padding: EdgeInsets.symmetric(vertical: 4.h),
//       child: Row(
//         children: [
//           _buildTimeTextField(DateFormater().convert12Hour(slot.startTime)),
//           SizedBox(width: 8.w),
//           Text('to', style: AppTextStyles.nunito14w400.black10),
//           SizedBox(width: 8.w),
//           _buildTimeTextField(DateFormater().convert12Hour(slot.endTime)),
//           const Spacer(),
//           InkWell(
//             onTap: () => _deleteSlot(slot),
//             child: SvgPicture.asset(AppMedia.icnRemove, height: 24.h, width: 24.w),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildTimeTextField(String time) {
//     return SizedBox(
//       width: 100.w,
//       child: TextField(
//         enabled: false,
//         textAlign: TextAlign.center,
//         style: AppTextStyles.nunito14w600.black10,
//         controller: TextEditingController(text: time),
//         decoration: InputDecoration(
//           filled: true,
//           fillColor: AppColors.whiteLightColour,
//           border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.r), borderSide: BorderSide.none),
//           contentPadding: EdgeInsets.symmetric(vertical: 8.h),
//         ),
//       ),
//     );
//   }
// }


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
import 'package:therapist/features/my_account/domain/entities/all_slots_entity.dart';
import 'package:therapist/features/my_account/domain/entities/slot_entity.dart';
import 'package:therapist/features/my_account/presentation/manager/slots/slots_bloc.dart';

import '../../../../core/common/app/cache_helper.dart';
import '../../../../core/common/widgets/full_screen_loader.dart';
import '../../../../core/common/widgets/shimmer_effect.dart';
import '../../../../core/services/injection/injectiontion_container.dart';
import '../../../../core/utils/date_formater.dart';

/// Provides the SlotsBloc to the CalendarScreen.
class CalendarScreenProvider extends StatelessWidget {
  const CalendarScreenProvider({super.key});
  static const path = '/calendar';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<SlotsBloc>(),
      child: const CalendarScreen(),
    );
  }
}

/// The main UI for managing therapist slots.
class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  _CalendarScreenState createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen>
    with SingleTickerProviderStateMixin {
  final cacheHelper = sl<CacheHelper>();
  late final String userId;
  late final String accessToken;
  late final TabController _tabController;

  Map<DayOfWeek, bool> isDayExpanded = {};
  bool isOnline = true; // Switch state for sessionType

  // For display purposes, in a user-friendly order.
  final List<DayOfWeek> dayDisplayOrder = [
    DayOfWeek.monday,
    DayOfWeek.tuesday,
    DayOfWeek.wednesday,
    DayOfWeek.thursday,
    DayOfWeek.friday,
    DayOfWeek.saturday,
    DayOfWeek.sunday,
  ];

  @override
  void initState() {
    super.initState();
    userId = cacheHelper.getTherapistId()!;
    accessToken = cacheHelper.getAccessToken()!;
    _tabController = TabController(length: 3, vsync: this);

    // Add a listener to fetch data whenever the tab changes.
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        _fetchSlotsForCurrentTab();
      }
    });

    // Initial data fetch for the first tab.
    _fetchSlotsForCurrentTab();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  /// Determines the current tab and switch state, then dispatches a single event to fetch slots.
  void _fetchSlotsForCurrentTab() {
    final sessionType = isOnline ? 'online' : 'in_person';
    final appointmentType = _getAppointmentTypeForIndex(_tabController.index);

    context.read<SlotsBloc>().add(FetchSlotsEvent(
      token: accessToken,
      therapistId: userId,
      sessionType: sessionType,
      appointmentType: appointmentType,
    ));
  }

  /// Dispatches an event to create a new slot.
  void _createSlot(DayOfWeek day, String startTime, String endTime) {
    final sessionType = isOnline ? 'online' : 'in_person';
    final appointmentType = _getAppointmentTypeForIndex(_tabController.index);

    context.read<SlotsBloc>().add(CreateSlotEvent(
      token: accessToken,
      therapistId: userId,
      day: day.index, // The enum index is already correct (0=Sun, 1=Mon...)
      startTime: startTime,
      endTime: endTime,
      sessionType: sessionType,
      appointmentType: appointmentType,
    ));
  }

  /// Dispatches an event to delete a slot.
  void _deleteSlot(SlotEntity slot) {
    final sessionType = isOnline ? 'online' : 'in_person';
    final appointmentType = _getAppointmentTypeForIndex(_tabController.index);

    context.read<SlotsBloc>().add(DeleteSlotEvent(
      token: accessToken,
      therapistId: userId,
      day: slot.dayOfWeek.index,
      startTime: slot.startTime,
      endTime: slot.endTime,
      sessionType: sessionType,
      appointmentType: appointmentType,
    ));
  }

  /// Helper to map tab index to appointment type string.
  String _getAppointmentTypeForIndex(int index) {
    switch (index) {
      case 0:
        return 'preconsultation';
      case 1:
        return 'session';
      case 2:
        return 'affordable';
      default:
        return 'session';
    }
  }

  void toggleDayView(DayOfWeek day) {
    setState(() {
      isDayExpanded[day] = !(isDayExpanded[day] ?? false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.whiteLightColour,
        title: Text(AppTexts.myAccountCalender,
            style: AppTextStyles.nunito16w800.black10),
        actions: [
          Text(isOnline ? AppTexts.online : AppTexts.inPerson,
              style: AppTextStyles.nunito12w400.black4),
          SizedBox(width: 5.w),
          Switch(
            activeColor: AppColors.whiteLightColour,
            activeTrackColor: AppColors.primary3Colour,
            inactiveThumbColor: AppColors.whiteDarkerColour,
            inactiveTrackColor: AppColors.whiteDarkHoverColour,
            value: isOnline,
            onChanged: (bool value) {
              setState(() {
                isOnline = value;
              });
              _fetchSlotsForCurrentTab();
            },
          ),
          SizedBox(width: 10.w),
        ],
      ),
      body: BlocConsumer<SlotsBloc, SlotsState>(
        listener: (context, state) {
          if (state is SlotActionLoading) {
            showDialog(context: context, barrierDismissible: false, builder: (_) => const FullScreenLoader());
          } else if (state is SlotActionSuccess) {
            if (Navigator.of(context, rootNavigator: true).canPop()) Navigator.of(context, rootNavigator: true).pop();
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message ?? 'Success!')));
            _fetchSlotsForCurrentTab();
          } else if (state is SlotActionFailure) {
            if (Navigator.of(context, rootNavigator: true).canPop()) Navigator.of(context, rootNavigator: true).pop();
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          return Column(
            children: [
              TabBar(
                controller: _tabController,
                indicatorColor: AppColors.primary4Colour,
                indicatorSize: TabBarIndicatorSize.tab,
                indicatorWeight: 3.h,
                labelColor: AppColors.blackDarkColour,
                unselectedLabelColor: AppColors.whiteDarkActiveColour,
                dividerColor: Colors.transparent,
                tabs: const [
                  Tab(text: AppTexts.preConsultation),
                  Tab(text: AppTexts.standard),
                  Tab(text: AppTexts.affordable),
                ],
              ),
              Expanded(
                child: Container(
                  color: AppColors.whiteLightColour,
                  child: Builder(
                    builder: (context) {
                      if (state is SlotsLoading) return _buildShimmerView();
                      if (state is SlotsError) {
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(state.message),
                              ElevatedButton(onPressed: _fetchSlotsForCurrentTab, child: const Text('Retry'))
                            ],
                          ),
                        );
                      }
                      if (state is SlotsLoaded) return _buildTabContent(state.allSlots);
                      return _buildShimmerView();
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTabContent(AllSlotsEntity allSlots) {
    return ListView.builder(
      padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
      itemCount: dayDisplayOrder.length,
      itemBuilder: (context, index) {
        final day = dayDisplayOrder[index];
        final slotsForDay = allSlots.slotsByDay[day] ?? [];
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 4.h),
          child: _buildDayCard(day, slotsForDay),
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
                    ShimmerEffect(width: 100.w, height: 15.h),
                    SizedBox(height: 10.h),
                    ShimmerEffect(width: 180.w, height: 12.h),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Card _buildDayCard(DayOfWeek day, List<SlotEntity> slots) {
    final isExpanded = isDayExpanded[day] ?? false;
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
                    Text(day.name[0].toUpperCase() + day.name.substring(1), style: AppTextStyles.nunito16w800.black10),
                    SizedBox(height: 4.h),
                    Text(
                      slots.isNotEmpty
                          ? "${DateFormater().convert12Hour(slots.first.startTime)} to ${DateFormater().convert12Hour(slots.last.endTime)}"
                          : "Not Available",
                      style: AppTextStyles.nunito14w400.black10,
                    ),
                  ],
                ),
                const Spacer(),
                InkWell(
                  onTap: () => toggleDayView(day),
                  child: SvgPicture.asset(isExpanded ? AppMedia.upArrowVector : AppMedia.downArrowVector),
                ),
              ],
            ),
            if (isExpanded) ...[
              Divider(height: 20.h, color: AppColors.whiteDarkerColour),
              if (slots.isEmpty)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 20.h),
                  child: Text("No slots available for this day.", style: AppTextStyles.nunito14w600.white9),
                )
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: slots.length,
                  itemBuilder: (context, index) => _buildTimeSlotRow(slots[index]),
                ),
              SizedBox(height: 10.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100.r)),
                      backgroundColor: AppColors.primary5Colour,
                      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 14.h),
                    ),
                    onPressed: () async {
                      TimeOfDay? newTime = await showTimePicker(context: context, initialTime: TimeOfDay.now());
                      if (newTime != null) {
                        int startMinutes = newTime.hour * 60 + newTime.minute;
                        int endMinutes = startMinutes + 30;
                        TimeOfDay endTimeOfDay = TimeOfDay(hour: (endMinutes ~/ 60) % 24, minute: endMinutes % 60);
                        String formatTime(TimeOfDay time) => "${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}";
                        _createSlot(day, formatTime(newTime), formatTime(endTimeOfDay));
                      }
                    },
                    child: Row(
                      children: [
                        SvgPicture.asset(AppMedia.addIcon, height: 12.h, width: 12.w, colorFilter: ColorFilter.mode(AppColors.whiteLightColour, BlendMode.srcIn)),
                        SizedBox(width: 8.w),
                        Text(AppTexts.addMore, style: AppTextStyles.nunito14w800.white1),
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

  Widget _buildTimeSlotRow(SlotEntity slot) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        children: [
          _buildTimeTextField(DateFormater().convert12Hour(slot.startTime)),
          SizedBox(width: 8.w),
          Text('to', style: AppTextStyles.nunito14w400.black10),
          SizedBox(width: 8.w),
          _buildTimeTextField(DateFormater().convert12Hour(slot.endTime)),
          const Spacer(),
          InkWell(
            onTap: () => _deleteSlot(slot),
            child: SvgPicture.asset(AppMedia.icnRemove, height: 24.h, width: 24.w),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeTextField(String time) {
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
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.r), borderSide: BorderSide.none),
          contentPadding: EdgeInsets.symmetric(vertical: 8.h),
        ),
      ),
    );
  }
}