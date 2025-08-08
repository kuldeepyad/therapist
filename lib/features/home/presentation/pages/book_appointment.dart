import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:therapist/core/common/widgets/common_button.dart';
import 'package:therapist/core/constants/media_constants.dart';
import 'package:therapist/core/extentions/context_extensions.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';
import 'package:therapist/features/auth/domain/entities/therapist_entity.dart';
import 'package:therapist/features/home/presentation/manager/all_users/all_users_bloc.dart';
import 'package:therapist/features/home/presentation/manager/all_users/all_users_event.dart';
import 'package:therapist/features/home/presentation/manager/all_users/all_users_state.dart';
import 'package:therapist/features/home/presentation/pages/home.dart';

import '../../../../core/common/app/cache_helper.dart';
import '../../../../core/common/widgets/common_outline_button.dart';
import '../../../../core/common/widgets/full_screen_loader.dart';
import '../../../../core/constants/texts_constants.dart';
import '../../../../core/services/injection/injectiontion_container.dart';
import '../../../../core/styles/app_colors.dart';
import '../../../../core/styles/app_text_styles.dart';
import '../../../../core/utils/utils.dart';
import '../../domain/entities/all_user_entity.dart';
import '../../domain/entities/session_slots_entity.dart';
import '../manager/book_appointment/book_appointment_bloc.dart';
import '../manager/slots/slots_bloc.dart';

class BookAppointmentScreen extends StatefulWidget {
  static const path = '/bookAppointment';

  const BookAppointmentScreen({super.key});

  @override
  State<BookAppointmentScreen> createState() => _BookAppointmentScreenState();
}

class _BookAppointmentScreenState extends State<BookAppointmentScreen>
    with TickerProviderStateMixin {
  String _formattedDate = "Select A Date";
  String _selectedDate = "";
  String _day = "";

  final cacheHelper = sl<CacheHelper>();
  late final String? therapistId;
  late final String? token;
  late final TherapistEntity? therapis;

  int selectedOption = 1;
  String selectedOptionText =
      AppTexts.durationCount1; // Default to match initial selection

  // Mapping integer values to text
  final Map<int, String> optionTextMap = {
    1: AppTexts.durationCount1,
    2: AppTexts.durationCount2,
    3: AppTexts.durationCount3,
  };

  int selectedAppointType = 1;

  final Map<int, String> appointmentTypeMap = {
    1: AppTexts.inPerson,
    2: AppTexts.video,
    3: AppTexts.call,
  };

  String? selectedValue = 'A';

  late TabController _tabController;

  @override
  void initState() {
    token = cacheHelper.getAccessToken();
    therapistId = cacheHelper.getTherapistId();
    therapis = cacheHelper.getTherapist();

    _tabController = TabController(initialIndex: 0, length: 3, vsync: this);

    _getCurrentDateAndDay();
    fetchSlots();

    context.read<AllUserBloc>().add(GetAllUsersEvent(
          token: token!,
        ));

    super.initState();
  }

  List<SlotEntity> getMorningSlots(List<SlotEntity> slots) {
    return slots.where((slot) {
      final fromHour = int.parse(slot.scheduleFrom.split(":")[0]);
      return fromHour >= 6 && fromHour < 12;
    }).toList();
  }

  List<SlotEntity> getAfternoonSlots(List<SlotEntity> slots) {
    return slots.where((slot) {
      final fromHour = int.parse(slot.scheduleFrom.split(":")[0]);
      return fromHour >= 12 && fromHour < 18;
    }).toList();
  }

  List<SlotEntity> getEveningSlots(List<SlotEntity> slots) {
    return slots.where((slot) {
      final fromHour = int.parse(slot.scheduleFrom.split(":")[0]);
      return fromHour >= 18;
    }).toList();
  }

  void _getCurrentDateAndDay() {
    final now = DateTime.now();
    final dateFormat = DateFormat('dd MMMM yyyy');
    final apiDateFormat = DateFormat('yyyy-MM-dd');
    final dayFormat = DateFormat('EEEE');

    setState(() {
      _formattedDate = dateFormat.format(now);
      _selectedDate = apiDateFormat.format(now);
      _day = dayFormat.format(now).toString();
    });
  }

  bool isSlotDisabled(SlotEntity slot) {
    DateTime now = DateTime.now();
    DateTime selectedDateTime =
        DateFormat("dd MMMM yyyy").parse(_formattedDate);
    DateTime today = DateTime(now.year, now.month, now.day);
    DateTime selectedDay = DateTime(
        selectedDateTime.year, selectedDateTime.month, selectedDateTime.day);
    if (selectedDay.isAfter(today)) {
      return false;
    } else {
      final parts = slot.scheduleFrom.split(':');
      int hour = int.parse(parts[0]);
      int minute = int.parse(parts[1]);
      int second = int.parse(parts[2]);
      DateTime slotTime =
          DateTime(now.year, now.month, now.day, hour, minute, second);
      return slotTime.isBefore(now);
    }
  }

  bool isGroupDisabled(List<SlotEntity> group) {
    DateTime now = DateTime.now();
    DateTime selectedDateTime =
        DateFormat("dd MMMM yyyy").parse(_formattedDate);
    DateTime today = DateTime(now.year, now.month, now.day);
    DateTime selectedDay = DateTime(
        selectedDateTime.year, selectedDateTime.month, selectedDateTime.day);
    if (selectedDay.isAfter(today)) {
      return false;
    } else {
      return group.every((slot) {
        final parts = slot.scheduleFrom.split(':');
        int hour = int.parse(parts[0]);
        int minute = int.parse(parts[1]);
        int second = int.parse(parts[2]);
        DateTime slotTime =
            DateTime(now.year, now.month, now.day, hour, minute, second);
        return slotTime.isBefore(now) || slot.bookedStatus == 1;
      });
    }
  }

  int getDayIndex(String day) {
    switch (day.toLowerCase()) {
      case 'sunday':
        return 0;
      case 'monday':
        return 1;
      case 'tuesday':
        return 2;
      case 'wednesday':
        return 3;
      case 'thursday':
        return 4;
      case 'friday':
        return 5;
      case 'saturday':
        return 6;
      default:
        throw ArgumentError('Invalid day: $day');
    }
  }

  void fetchSlots() {
    context.read<BookingSlotsBloc>().add(GetSessionSlotsEvent(
        token: token!, therapistId: therapistId!, date: _selectedDate));
  }

  void onSlotTap(SlotEntity tappedSlot, List<SlotEntity> mainSlots) {
    final tappedIndex = mainSlots.indexOf(tappedSlot);

    if (tappedIndex == -1) return;

    setState(() {
      if (_selectedDuration == 30) {
        if (_selectedSlots.contains(tappedSlot)) {
          _selectedSlots.clear();
        } else {
          _selectedSlots.clear();
          _selectedSlots.add(tappedSlot);
        }
      } else {
        int nextIndex = tappedIndex + 1;
        if (nextIndex >= mainSlots.length) {
          _selectedSlots.clear();
          _selectedSlots.add(tappedSlot);
        } else {
          final consecutiveSlot = mainSlots[nextIndex];
          if (_selectedSlots.contains(tappedSlot) ||
              _selectedSlots.contains(consecutiveSlot)) {
            _selectedSlots.clear();
          } else {
            _selectedSlots.clear();
            _selectedSlots.add(tappedSlot);
            _selectedSlots.add(consecutiveSlot);
          }
        }
      }
    });
  }

  void updateDuration(int newDuration) {
    setState(() {
      _selectedDuration = newDuration;
      if (_selectedDuration == 30 && _selectedSlots.length > 1) {
        _selectedSlots = [_selectedSlots.first];
      } else {
        _selectedSlots.clear();
      }
    });
  }

  List<SlotEntity> _selectedSlots = [];
  int _selectedDuration = 30;
  String _selectedType = "in_person";
  String? clientId;

  void _bookAppointment(List<Map<String, String>> bookingSlots) {
    context.read<BookAppointmentBloc>().add(BookSessionEvent(
          token: token ?? "",
          userId: clientId ?? "",
          bookingDate: _selectedDate,
          duration: _selectedDuration,
          bookingSlots: bookingSlots,
          bookingType: _selectedType,
          therapistId: therapistId ?? "",
        ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.whiteLightColour,
          title: Text(
            AppTexts.bookAppointmentPageTitle,
            style: AppTextStyles.nunito20w800.black10,
          ),
        ),
        body: BlocListener<BookAppointmentBloc, BookAppointmentState>(
          listener: (context, state) {
            if (state is BookAppointmentSuccess) {
              Navigator.of(context, rootNavigator: true).pop();

              DateFormat inputFormat = DateFormat('yyyy-MM-dd');
              DateFormat outputFormat = DateFormat('MMMM dd, yyyy');

              String date =
                  outputFormat.format(inputFormat.parse(_selectedDate));

              String time = convert12Hour(_selectedSlots.first.scheduleFrom);

              responseDialog(context, true, date, time);
            } else if (state is BookAppointmentLoading) {
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (_) => const FullScreenLoader(),
              );
            } else if (state is BookAppointmentError) {
              Navigator.of(context, rootNavigator: true).pop();
              responseDialog(context, false, "", "");
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            }
          },
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 16.h,
              ),

              /// Main Booking Screen.

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 0),
                      child: Text(
                        context.localization!.date,
                        style: AppTextStyles.nunito16w800.black10,
                      ),
                    ),

                    SizedBox(
                      height: 10.h,
                    ),

                    /// Date Picker

                    Padding(
                      padding: EdgeInsets.fromLTRB(16.w, 0, 100.w, 0),
                      child: GestureDetector(
                        onTap: () async {
                          // Open the DatePicker to pick a single date
                          DateTime? pickedDate = await showDatePicker(
                            context: context,
                            firstDate: DateTime.now(),
                            lastDate: DateTime(2100),
                            initialDate: DateTime.now(),
                            builder: (context, child) {
                              return Theme(
                                data: Theme.of(context).copyWith(
                                  colorScheme: const ColorScheme.light(
                                    primary: AppColors.primary4Colour,
                                    // Header background color
                                    onPrimary: Colors.white,
                                    // Header text color
                                    onSurface: Colors.black, // Body text color
                                  ),
                                  textButtonTheme: TextButtonThemeData(
                                    style: TextButton.styleFrom(
                                      foregroundColor: AppColors.primary4Colour,
                                      // Button text color
                                    ),
                                  ),
                                ),
                                child: child!,
                              );
                            },
                          );

                          if (pickedDate != null) {
                            // Formatting the selected date to the format '1-08-2024'
                            String formattedDate =
                                DateFormat('dd MMMM yyyy').format(pickedDate);

                            String selectedDate =
                                DateFormat('yyyy-MM-dd').format(pickedDate);

                            String edtDay =
                                DateFormat("EEEE").format(pickedDate);

                            setState(() {
                              _formattedDate = formattedDate;
                              _selectedDate = selectedDate;
                              _day = edtDay;
                            });

                            fetchSlots();
                          }
                        },
                        child: Container(
                          alignment: Alignment.centerLeft,
                          decoration: BoxDecoration(
                            color: AppColors.whiteLightColour,
                            borderRadius: BorderRadius.circular(10.r),
                            border: Border.all(
                              color: AppColors.whiteDarkColour,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: 12.h, horizontal: 15.w),
                            child: Row(
                              children: [
                                Text(
                                  _formattedDate,
                                  style: AppTextStyles.nunito14w600.white10,
                                ),
                                Spacer(),
                                SvgPicture.asset(AppMedia.icnCalendar,
                                    height: 20.h, width: 20.w),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    /// Tuesday / Days
                    SizedBox(
                      height: 6.h,
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(18.w, 0, 18.w, 0),
                      child: Text(
                        _day,
                        style: AppTextStyles.nunito14w800.white8,
                      ),
                    ),

                    ///Duration
                    SizedBox(
                      height: 15.h,
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 0),
                      child: Text(
                        context.localization!.duration,
                        style: AppTextStyles.nunito16w800.black10,
                      ),
                    ),

                    /// Duration Radio Buttons
                    Padding(
                      padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Radio<int>(
                            value: 30,
                            groupValue: _selectedDuration,
                            onChanged: (value) {
                              updateDuration(value!);

                              // setState(() {
                              //   _selectedDuration = value!;
                              // });
                            },
                          ),
                          Text(
                            "30",
                            style: AppTextStyles.nunito18w600.black8,
                            textAlign: TextAlign.start,
                          ),

                          SizedBox(width: 16.w),

                          Radio<int>(
                            value: 50,
                            groupValue: _selectedDuration,
                            onChanged: (value) {
                              updateDuration(value!);

                              // setState(() {
                              //   _selectedDuration = value!;
                              // });
                            },
                          ),
                          Text(
                            "50",
                            style: AppTextStyles.nunito18w600.black8,
                            textAlign: TextAlign.start,
                          ),
                          SizedBox(width: 16.w),
                          // Spacing between radio buttons

                          Radio<int>(
                            value: 60,
                            groupValue: _selectedDuration,
                            onChanged: (value) {
                              updateDuration(value!);

                              // setState(() {
                              //   _selectedDuration = value!;
                              // });
                            },
                          ),
                          Text(
                            "60",
                            style: AppTextStyles.nunito18w600.black8,
                            textAlign: TextAlign.start,
                          ),
                        ],
                      ),
                    ),

                    /// Tab View
                    Expanded(
                      child: BlocConsumer<BookingSlotsBloc, SlotsState>(
                        listener: (context, state) {
                          if (state is SlotsSuccess) {
                            final List<SlotEntity> allSlots =
                                state.slots.slots!;
                            if (allSlots.isNotEmpty) {
                              final morningSlots = getMorningSlots(allSlots);
                              final afternoonSlots =
                                  getAfternoonSlots(allSlots);
                              final eveningSlots = getEveningSlots(allSlots);

                              final isMorningDisabled =
                                  isGroupDisabled(morningSlots);
                              final isAfternoonDisabled =
                                  isGroupDisabled(afternoonSlots);
                              final isEveningDisabled =
                                  isGroupDisabled(eveningSlots);

                              if (isAfternoonDisabled) {
                                _tabController.animateTo(2);
                              } else if (isMorningDisabled) {
                                _tabController.animateTo(1);
                              } else {
                                _tabController.animateTo(0);
                              }
                            }
                          }
                        },
                        builder: (context, state) {
                          if (state is SlotsLoading) {
                            return const Center(
                                child: CircularProgressIndicator());
                          } else if (state is SlotsSuccess) {
                            final List<SlotEntity> allSlots =
                                state.slots.slots!;
                            if (allSlots.isNotEmpty) {
                              final morningSlots = getMorningSlots(allSlots);
                              final afternoonSlots =
                                  getAfternoonSlots(allSlots);
                              final eveningSlots = getEveningSlots(allSlots);

                              // final isMorningDisabled =
                              //     isGroupDisabled(morningSlots);
                              // final isAfternoonDisabled =
                              //     isGroupDisabled(afternoonSlots);
                              // final isEveningDisabled =
                              //     isGroupDisabled(eveningSlots);
                              //
                              // if (isEveningDisabled) {
                              //   return Center(
                              //       child: Text(AppTexts.noSlotsAvailable));
                              // } else if (isAfternoonDisabled) {
                              //   _tabController.animateTo(2);
                              // } else if (isMorningDisabled) {
                              //   _tabController.animateTo(1);
                              // } else {
                              //   _tabController.animateTo(0);
                              // }

                              return SizedBox(
                                width: context.width,
                                child: Column(
                                  children: [
                                    TabBar(
                                      controller: _tabController,
                                      physics: NeverScrollableScrollPhysics(),
                                      labelStyle: AppTextStyles.nunito16w800,
                                      unselectedLabelStyle:
                                          AppTextStyles.nunito16w400,
                                      labelColor: AppColors.primary7Colour,
                                      unselectedLabelColor:
                                          AppColors.whiteDarkerColour,
                                      indicatorColor: AppColors.primary5Colour,
                                      indicatorSize: TabBarIndicatorSize.label,
                                      tabs: [
                                        Tab(
                                            text: AppTexts
                                                .bookAppointmentMorning),
                                        Tab(
                                            text: AppTexts
                                                .bookAppointmentAfternoon),
                                        Tab(
                                            text: AppTexts
                                                .bookAppointmentEvening),
                                      ],
                                    ),
                                    Expanded(
                                      child: TabBarView(
                                        controller: _tabController,
                                        children: [
                                          /// Morning
                                          morningSlots.isNotEmpty
                                              ? GridView.builder(
                                                  shrinkWrap: true,
                                                  padding: EdgeInsets.fromLTRB(
                                                      16.w, 10.h, 16.w, 10.h),
                                                  scrollDirection:
                                                      Axis.vertical,
                                                  physics:
                                                      AlwaysScrollableScrollPhysics(),
                                                  gridDelegate:
                                                      SliverGridDelegateWithFixedCrossAxisCount(
                                                          mainAxisExtent: 50.h,
                                                          crossAxisCount: 2,
                                                          mainAxisSpacing: 10.w,
                                                          crossAxisSpacing:
                                                              10.h,
                                                          childAspectRatio: 1),
                                                  itemCount:
                                                      morningSlots.length,
                                                  itemBuilder: (_, index) {
                                                    final morningSlot =
                                                        morningSlots[index];
                                                    bool slotBlocked =
                                                        morningSlot
                                                                .bookedStatus ==
                                                            1;

                                                    bool slotDisabled =
                                                        isSlotDisabled(
                                                                morningSlot) ||
                                                            morningSlot
                                                                    .bookedStatus !=
                                                                0;
                                                    bool isSelected =
                                                        _selectedSlots.contains(
                                                            morningSlot);
                                                    return GestureDetector(
                                                      onTap: slotDisabled
                                                          ? null
                                                          : () {
                                                              onSlotTap(
                                                                  morningSlot,
                                                                  allSlots);
                                                            },
                                                      child: Container(
                                                        height: 40.h,
                                                        width: 80.w,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: isSelected
                                                              ? AppColors
                                                                  .successColour
                                                              : AppColors
                                                                  .whiteLightColour,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      10.r),
                                                          border: Border.all(
                                                            color: slotBlocked
                                                                ? AppColors
                                                                    .errorColour
                                                                : slotDisabled
                                                                    ? AppColors
                                                                        .blackLightActiveColour
                                                                    : slotDisabled
                                                                        ? AppColors
                                                                            .blackLightActiveColour
                                                                        : isSelected
                                                                            ? AppColors.whiteLightColour
                                                                            : AppColors.successColour,
                                                          ),
                                                        ),
                                                        alignment:
                                                            Alignment.center,
                                                        // Center text
                                                        child: Text(
                                                          "${convert12Hour2(morningSlot.scheduleFrom)} To ${convert12Hour2(morningSlot.scheduleTo)}",
                                                          style: slotBlocked
                                                              ? AppTextStyles
                                                                  .nunito14w600
                                                                  .error
                                                              : slotDisabled
                                                                  ? AppTextStyles
                                                                      .nunito14w600
                                                                      .black3
                                                                  : isSelected
                                                                      ? AppTextStyles
                                                                          .nunito14w600
                                                                          .white1 // Style when selected
                                                                      : AppTextStyles
                                                                          .nunito14w600
                                                                          .success, // Style when not selected
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                )
                                              : Center(
                                                  child: Text(AppTexts
                                                      .noSlotsAvailable)),

                                          /// After Noon
                                          afternoonSlots.isNotEmpty
                                              ? GridView.builder(
                                                  shrinkWrap: true,
                                                  padding: EdgeInsets.fromLTRB(
                                                      16.w, 10.h, 16.w, 10.h),
                                                  scrollDirection:
                                                      Axis.vertical,
                                                  physics:
                                                      AlwaysScrollableScrollPhysics(),
                                                  gridDelegate:
                                                      SliverGridDelegateWithFixedCrossAxisCount(
                                                          mainAxisExtent: 50.h,
                                                          crossAxisCount: 2,
                                                          mainAxisSpacing: 10.w,
                                                          crossAxisSpacing:
                                                              10.h,
                                                          childAspectRatio: 1),
                                                  itemCount:
                                                      afternoonSlots.length,
                                                  itemBuilder: (_, index) {
                                                    final afternoonSlot =
                                                        afternoonSlots[index];
                                                    bool slotBlocked =
                                                        afternoonSlot
                                                                .bookedStatus ==
                                                            1;

                                                    bool slotDisabled =
                                                        isSlotDisabled(
                                                                afternoonSlot) ||
                                                            afternoonSlot
                                                                    .bookedStatus !=
                                                                0;
                                                    bool isSelected =
                                                        _selectedSlots.contains(
                                                            afternoonSlot);
                                                    return GestureDetector(
                                                      onTap: slotDisabled
                                                          ? null
                                                          : () {
                                                              onSlotTap(
                                                                  afternoonSlot,
                                                                  allSlots);
                                                            },
                                                      child: Container(
                                                        height: 40.h,
                                                        width: 80.w,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: isSelected
                                                              ? AppColors
                                                                  .successColour
                                                              : AppColors
                                                                  .whiteLightColour,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      10.r),
                                                          border: Border.all(
                                                            color: slotBlocked
                                                                ? AppColors
                                                                    .errorColour
                                                                : slotDisabled
                                                                    ? AppColors
                                                                        .blackLightActiveColour
                                                                    : isSelected
                                                                        ? AppColors
                                                                            .whiteLightColour
                                                                        : AppColors
                                                                            .successColour,
                                                          ),
                                                        ),
                                                        alignment:
                                                            Alignment.center,
                                                        // Center text
                                                        child: Text(
                                                          "${convert12Hour2(afternoonSlot.scheduleFrom)} To ${convert12Hour2(afternoonSlot.scheduleTo)}",
                                                          style: slotBlocked
                                                              ? AppTextStyles
                                                                  .nunito14w600
                                                                  .error
                                                              : slotDisabled
                                                                  ? AppTextStyles
                                                                      .nunito14w600
                                                                      .black3
                                                                  : isSelected
                                                                      ? AppTextStyles
                                                                          .nunito14w600
                                                                          .white1 // Style when selected
                                                                      : AppTextStyles
                                                                          .nunito14w600
                                                                          .success, // Style when not selected
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                )
                                              : Center(
                                                  child: Text(AppTexts
                                                      .noSlotsAvailable)),

                                          /// Evening
                                          eveningSlots.isNotEmpty
                                              ? GridView.builder(
                                                  shrinkWrap: true,
                                                  padding: EdgeInsets.fromLTRB(
                                                      16.w, 10.h, 16.w, 10.h),
                                                  scrollDirection:
                                                      Axis.vertical,
                                                  physics:
                                                      AlwaysScrollableScrollPhysics(),
                                                  gridDelegate:
                                                      SliverGridDelegateWithFixedCrossAxisCount(
                                                          mainAxisExtent: 50.h,
                                                          crossAxisCount: 2,
                                                          mainAxisSpacing: 10.w,
                                                          crossAxisSpacing:
                                                              10.h,
                                                          childAspectRatio: 1),
                                                  itemCount:
                                                      eveningSlots.length,
                                                  itemBuilder: (_, index) {
                                                    final eveningSlot =
                                                        eveningSlots[index];
                                                    bool isSelected =
                                                        _selectedSlots.contains(
                                                            eveningSlot);
                                                    bool slotBlocked =
                                                        eveningSlot
                                                                .bookedStatus ==
                                                            1;

                                                    bool slotDisabled =
                                                        isSlotDisabled(
                                                                eveningSlot) ||
                                                            eveningSlot
                                                                    .bookedStatus !=
                                                                0;
                                                    return GestureDetector(
                                                      onTap: slotDisabled
                                                          ? null
                                                          : () {
                                                              onSlotTap(
                                                                  eveningSlot,
                                                                  allSlots);
                                                            },
                                                      child: Container(
                                                        height: 40.h,
                                                        // Increased size for better click response
                                                        width: 80.w,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: isSelected
                                                              ? AppColors
                                                                  .successColour
                                                              : AppColors
                                                                  .whiteLightColour,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      10.r),
                                                          border: Border.all(
                                                            color: slotBlocked
                                                                ? AppColors
                                                                    .errorColour
                                                                : slotDisabled
                                                                    ? AppColors
                                                                        .blackLightActiveColour
                                                                    : isSelected
                                                                        ? AppColors
                                                                            .whiteLightColour
                                                                        : AppColors
                                                                            .successColour,
                                                          ),
                                                        ),
                                                        alignment:
                                                            Alignment.center,
                                                        // Center text
                                                        child: Text(
                                                          "${convert12Hour2(eveningSlot.scheduleFrom)} To ${convert12Hour2(eveningSlot.scheduleTo)}",
                                                          style: slotBlocked
                                                              ? AppTextStyles
                                                                  .nunito14w600
                                                                  .error
                                                              : slotDisabled
                                                                  ? AppTextStyles
                                                                      .nunito14w600
                                                                      .black3
                                                                  : isSelected
                                                                      ? AppTextStyles
                                                                          .nunito14w600
                                                                          .white1 // Style when selected
                                                                      : AppTextStyles
                                                                          .nunito14w600
                                                                          .success, // Style when not selected
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                )
                                              : Center(
                                                  child: Text(AppTexts
                                                      .noSlotsAvailable)),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            } else {
                              return Center(
                                  child: Text(AppTexts.noSlotsAvailable));
                            }
                          } else if (state is SlotsError) {
                            return Center(
                                child: Text(AppTexts.noSlotsAvailable));
                          } else {
                            return Container();
                          }
                        },
                      ),
                    ),

                    SizedBox(height: 10.h),

                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Row(
                        children: [
                          Container(
                            height: 16.h,
                            width: 16.w,
                            decoration: BoxDecoration(
                                color: AppColors.blackLightActiveColour,
                                borderRadius: BorderRadius.circular(100.r)),
                          ),
                          SizedBox(
                            width: 10.w,
                          ),
                          Text(
                            AppTexts.unavailable,
                            style: AppTextStyles.nunito16w400.black6,
                          ),
                          SizedBox(
                            width: 16.w,
                          ),
                          Container(
                            height: 16.h,
                            width: 16.w,
                            decoration: BoxDecoration(
                                color: AppColors.successColour,
                                borderRadius: BorderRadius.circular(100.r)),
                          ),
                          SizedBox(
                            width: 10.w,
                          ),
                          Text(
                            AppTexts.available,
                            style: AppTextStyles.nunito16w400.black6,
                          ),
                          SizedBox(
                            width: 16.w,
                          ),
                          Container(
                            height: 16.h,
                            width: 16.w,
                            decoration: BoxDecoration(
                                color: AppColors.errorColour,
                                borderRadius: BorderRadius.circular(100.r)),
                          ),
                          SizedBox(
                            width: 10.w,
                          ),
                          Text(
                            AppTexts.booked,
                            style: AppTextStyles.nunito16w400.black6,
                          ),
                        ],
                      ),
                    ),

                    /// Proceed Button 1

                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 16.w, vertical: 16.h),
                      child: CommonOutLineButton(
                        buttonText: AppTexts.proceedButtonText,
                        textStyle: AppTextStyles.nunito16w800.white1,
                        backgroundColor: AppColors.primary4Colour,
                        borderColor: AppColors.primary4Colour,
                        ontap: () {
                          _selectedSlots.isEmpty
                              ? null
                              : setState(() {
                                  showModalBottomSheet(
                                    isScrollControlled: true,
                                    backgroundColor: Colors.white,
                                    context: context,
                                    builder: (BuildContext context) {
                                      int selectedOption =
                                          1; // Default selected option

                                      return StatefulBuilder(
                                        builder: (context, setState) {
                                          return SizedBox(
                                            width: MediaQuery.of(context)
                                                .size
                                                .width,
                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 16.h),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  /// Close Button
                                                  Padding(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 16.w),
                                                    child: InkWell(
                                                      onTap: () =>
                                                          Navigator.pop(
                                                              context),
                                                      child: SvgPicture.asset(
                                                        AppMedia.crossDialog,
                                                        height: 30.h,
                                                      ),
                                                    ),
                                                  ),

                                                  SizedBox(
                                                    height: 20.h,
                                                  ),

                                                  /// Appointment Type Title
                                                  Padding(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 16.w),
                                                    child: Text(
                                                      AppTexts.appointmentType,
                                                      style: AppTextStyles
                                                          .nunito16w800
                                                          .primary8,
                                                    ),
                                                  ),

                                                  SizedBox(
                                                    height: 10.h,
                                                  ),

                                                  /// Radio Buttons
                                                  Padding(
                                                    padding:
                                                        EdgeInsets.fromLTRB(
                                                            16.w, 0, 16.w, 0),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .start,
                                                      children: [
                                                        Radio<String>(
                                                          value: "in_person",
                                                          groupValue:
                                                              _selectedType,
                                                          onChanged: (value) {
                                                            setState(() {
                                                              _selectedType =
                                                                  value!;
                                                            });
                                                          },
                                                        ),
                                                        Text(
                                                          context.localization!
                                                              .inPerson,
                                                          style: AppTextStyles
                                                              .nunito16w600
                                                              .black8,
                                                          textAlign:
                                                              TextAlign.start,
                                                        ),

                                                        SizedBox(width: 16.w),

                                                        Radio<String>(
                                                          value: "video",
                                                          groupValue:
                                                              _selectedType,
                                                          onChanged: (value) {
                                                            setState(() {
                                                              _selectedType =
                                                                  value!;
                                                            });
                                                          },
                                                        ),
                                                        Text(
                                                          context.localization!
                                                              .video,
                                                          style: AppTextStyles
                                                              .nunito16w600
                                                              .black8,
                                                          textAlign:
                                                              TextAlign.start,
                                                        ),
                                                        SizedBox(width: 16.w),
                                                        // Spacing between radio buttons

                                                        Radio<String>(
                                                          value: "audio",
                                                          groupValue:
                                                              _selectedType,
                                                          onChanged: (value) {
                                                            setState(() {
                                                              _selectedType =
                                                                  value!;
                                                            });
                                                          },
                                                        ),
                                                        Text(
                                                          context.localization!
                                                              .call,
                                                          style: AppTextStyles
                                                              .nunito16w600
                                                              .black8,
                                                          textAlign:
                                                              TextAlign.start,
                                                        ),
                                                      ],
                                                    ),
                                                  ),

                                                  SizedBox(
                                                    height: 20.h,
                                                  ),

                                                  /// Client's Name.
                                                  Padding(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 16.w),
                                                    child: Text(
                                                      AppTexts.clientName,
                                                      style: AppTextStyles
                                                          .nunito16w800
                                                          .primary8,
                                                    ),
                                                  ),

                                                  SizedBox(
                                                    height: 10.h,
                                                  ),

                                                  /// DropDown

                                                  BlocBuilder<AllUserBloc,
                                                      AllUsersState>(
                                                    builder: (context, state) {
                                                      if (state
                                                          is AllUsersLoading) {
                                                        return Center(
                                                            child:
                                                                CircularProgressIndicator()); // Or a loading indicator if desired.
                                                      } else if (state
                                                          is AllUsersError) {
                                                        return const Center(
                                                            child: Text(
                                                                'Failed to load Users List'));
                                                      } else if (state
                                                          is AllUsersSuccess) {
                                                        final allUse =
                                                            state.allUsers;

                                                        return Padding(
                                                          padding: EdgeInsets
                                                              .symmetric(
                                                                  horizontal:
                                                                      16.w),
                                                          child:
                                                              DropdownButtonFormField<
                                                                  String>(
                                                            decoration:
                                                                InputDecoration(
                                                              hintText:
                                                                  "Select Your Client",
                                                              border:
                                                                  OutlineInputBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            10.0), // Adjust border radius as needed
                                                              ),
                                                              enabledBorder:
                                                                  OutlineInputBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            10.0),
                                                                borderSide: BorderSide(
                                                                    color: Colors
                                                                        .grey),
                                                              ),
                                                              focusedBorder:
                                                                  OutlineInputBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            10.0),
                                                                borderSide: BorderSide(
                                                                    color: AppColors
                                                                        .blackDarkColour),
                                                              ),
                                                            ),
                                                            value: clientId,
                                                            items: allUse.map<
                                                                    DropdownMenuItem<
                                                                        String>>(
                                                                (AllUserEntity
                                                                    allusers) {
                                                              return DropdownMenuItem<
                                                                  String>(
                                                                value:
                                                                    allusers.id,
                                                                child: Text(
                                                                    allusers
                                                                        .name),
                                                              );
                                                            }).toList(),
                                                            onChanged: (value) {
                                                              setState(() {
                                                                clientId =
                                                                    value;
                                                              });
                                                            },
                                                            validator: (value) {
                                                              if (value ==
                                                                  null) {
                                                                return 'Please select an Client';
                                                              }
                                                              return null;
                                                            },
                                                          ),
                                                        );
                                                      } else {
                                                        return const SizedBox
                                                            .shrink();
                                                      }
                                                    },
                                                  ),

                                                  SizedBox(
                                                    height: 20.h,
                                                  ),

                                                  /// Buttons
                                                  Padding(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 16.w),
                                                    child: Row(
                                                      children: [
                                                        /// Save Button
                                                        Expanded(
                                                          child: CommonButton(
                                                            buttonText:
                                                                AppTexts.save,
                                                            onTap: () {
                                                              List<
                                                                      Map<String,
                                                                          String>>
                                                                  bookingSlots =
                                                                  _selectedSlots
                                                                      .map(
                                                                          (obj) {
                                                                return {
                                                                  "m_schd_from":
                                                                      obj.scheduleFrom,
                                                                  "m_schd_to": obj
                                                                      .scheduleTo,
                                                                };
                                                              }).toList();
                                                              context.pop();
                                                              _bookAppointment(
                                                                  bookingSlots);
                                                            },
                                                            textStyle:
                                                                AppTextStyles
                                                                    .nunito14w800
                                                                    .white1,
                                                            buttonWidth:
                                                                MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .width,
                                                            backgroundColor:
                                                                AppColors
                                                                    .primary5Colour,
                                                          ),
                                                        ),

                                                        SizedBox(width: 10.w),

                                                        /// Close Button
                                                        Expanded(
                                                          child:
                                                              CommonOutLineButton(
                                                            buttonText: AppTexts
                                                                .closeButtonText,
                                                            ontap: () {
                                                              context.pop();
                                                            },
                                                            buttonWidth:
                                                                MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .width,
                                                            textStyle:
                                                                AppTextStyles
                                                                    .nunito14w800
                                                                    .primary5,
                                                            backgroundColor:
                                                                AppColors
                                                                    .whiteLightColour,
                                                            borderColor: AppColors
                                                                .whiteDarkerColour,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },
                                  );
                                });
                        },
                        buttonWidth: context.width,
                      ),
                    ),

                    SizedBox(
                      width: 16.w,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ));
  }
}

void responseDialog(BuildContext context, bool isSuccess, String date, String time) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return Dialog(
        backgroundColor: AppColors.whiteLightColour,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(48.r)),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 32.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              /// Doted Container.

              SvgPicture.asset(
                isSuccess
                    ? AppMedia.successCheckVector
                    : AppMedia.failureCloseVector,
                height: 130.h,
                width: 130.w,
              ),
              SizedBox(
                height: 32.h,
              ),
              Text(
                isSuccess ? "Appointment Booked" : "Sorry...!",
                style: AppTextStyles.nunito20w600.black10,
              ),
              SizedBox(
                height: 8.h,
              ),
              Text(
                isSuccess
                    ? "Appointment with your Client is confirmed for $date, at $time."
                    : "Your appointment has not been booked.",
                style: AppTextStyles.nunito14w400.primary8,
                textAlign: TextAlign.center,
              ),
              SizedBox(
                height: 32.h,
              ),

              Row(
                children: [
                  Expanded(
                      child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 5.w),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(100.r),
                          side: BorderSide(
                            color: AppColors.primary4Colour,
                            // Change this to your desired border color
                            width: 1.w, // Adjust the width of the border
                          ),
                        ),
                        backgroundColor: AppColors.primary4Colour,
                        padding: EdgeInsets.fromLTRB(15.w, 12.h, 15.w, 12.h),
                      ),
                      onPressed: () {
                        if (isSuccess) {
                          // context.go(TherapistConnectScreen.path, extra: 1);

                          context.go(HomeScreen.path);
                        } else {
                          context.pop();
                        }
                      },
                      child: Text(
                        isSuccess ? "OK" : "Try Again",
                        style: AppTextStyles.nunito12w800.white1,
                      ),
                    ),
                  )),
                ],
              )
            ],
          ),
        ),
      );
    },
  );
}
