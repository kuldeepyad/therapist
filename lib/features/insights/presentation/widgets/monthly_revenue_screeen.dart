// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:intl/intl.dart';
// import 'package:syncfusion_flutter_charts/charts.dart';
// import 'package:therapist/core/extentions/context_extensions.dart';
// import 'package:therapist/core/extentions/text_style_extentions.dart';
// import 'package:therapist/features/insights/presentation/manager/appointment_graph/appointment_graph_bloc.dart';
// import 'package:therapist/features/insights/presentation/manager/live_chat_graph/live_chat_graph_bloc.dart';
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
// import '../../domain/entities/appointment_graph_entity.dart';
// import '../../domain/entities/live_chat_graph_entity.dart';
//
// class MonthlyRevenueScreeen extends StatefulWidget {
//   const MonthlyRevenueScreeen({
//     super.key,
//   });
//
//
//
//   @override
//   State<MonthlyRevenueScreeen> createState() => _MonthlyRevenueScreeenState();
// }
//
// class _MonthlyRevenueScreeenState extends State<MonthlyRevenueScreeen> {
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
//     context.read<AppointmentGraphBloc>().add(GetAppointmentGraph(token: token!));
//
//     context.read<LiveChatGraphBloc>().add(GetLiveChatGraph(token: token!));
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
//     return SingleChildScrollView(
//       child: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 16.w),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             /// Revenue DropDown
//             Padding(
//               padding: EdgeInsets.symmetric(vertical: 20.h),
//               child: Row(
//                 children: [
//                   Text(
//                     AppTexts.earningRevenue,
//                     style: AppTextStyles.nunito14w600.black10,
//                   ),
//                   Spacer(),
//                   Text(
//                     selectedDateRange,
//                     style: AppTextStyles.nunito14w600.black10,
//                   ),
//                   SizedBox(
//                     width: 5.w,
//                   ),
//                   InkWell(
//                     onTap: () async {
//                       DateTimeRange? pickedDateRange =
//                           await showDateRangePicker(
//                         context: context,
//                         firstDate: DateTime(2000),
//                         lastDate: DateTime(2100),
//                         initialDateRange: DateTimeRange(
//                           start: DateTime.now(),
//                           end: DateTime.now(),
//                         ),
//                         builder: (context, child) {
//                           return Theme(
//                             data: Theme.of(context).copyWith(
//                               colorScheme: const ColorScheme.light(
//                                 primary: AppColors.primary4Colour,
//                                 onPrimary: Colors.white,
//                                 onSurface: Colors.black,
//                               ),
//                               textButtonTheme: TextButtonThemeData(
//                                 style: TextButton.styleFrom(
//                                   foregroundColor: AppColors.primary4Colour,
//                                 ),
//                               ),
//                             ),
//                             child: child!,
//                           );
//                         },
//                       );
//
//                       if (pickedDateRange != null) {
//                         String formattedStartDate =
//                             DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'")
//                                 .format(pickedDateRange.start);
//                         String formattedEndDate =
//                             DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'")
//                                 .format(pickedDateRange.end);
//
//                         setState(() {
//                           String initDate =
//                               DateFormat("dd").format(pickedDateRange.start);
//                           String initMonth =
//                               DateFormat("MMM").format(pickedDateRange.start);
//
//                           String endDate =
//                               DateFormat("dd").format(pickedDateRange.end);
//                           String endMonth =
//                               DateFormat("MMM").format(pickedDateRange.end);
//                           String year =
//                               DateFormat("yyyy").format(pickedDateRange.start);
//                           selectedDateRange =
//                               "($initDate $initMonth - $endDate $endMonth) $year";
//
//                           getEarningCount(formattedEndDate, formattedStartDate);
//                         });
//                       }
//                     },
//                     child: SvgPicture.asset(AppMedia.downArrowVector),
//                   ),
//                 ],
//               ),
//             ),
//
//             /// Total Earning Card
//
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
//                         padding: EdgeInsets.symmetric(
//                             horizontal: 16.w, vertical: 10.h),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               AppTexts.totalEarning,
//                               style: AppTextStyles.nunito14w600.white8,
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
//                                 Spacer(),
//                                 SvgPicture.asset(AppMedia.icnArrowRight,
//                                     height: 20.h, width: 20.w),
//                               ],
//                             ),
//                             SizedBox(
//                               height: 10.h,
//                             ),
//                             Row(
//                               children: [
//                                 Text(
//                                   AppTexts.receivedAmount,
//                                   style: AppTextStyles.nunito12w400.white10,
//                                 ),
//                                 Spacer(),
//                                 Text(
//                                   AppTexts.dueAmount,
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
//                                   "${earnings.receivedAmount.toString()}/-",
//                                   style: AppTextStyles.nunito14w800.success,
//                                 ),
//                                 Spacer(),
//                                 Text(
//                                   "${earnings.dueAmount.toString()}/-",
//                                   style: AppTextStyles.nunito14w800.error,
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   );
//                 } else if (state is EarningError) {
//                   return Center(child: Text(state.message));
//                 } else {
//                   return Container();
//                 }
//               },
//             ),
//
//             /// Appointments
//             Padding(
//               padding: EdgeInsets.symmetric(vertical: 20.h),
//               child: Text(
//                 AppTexts.appointments,
//                 style: AppTextStyles.nunito16w600.primary9,
//               ),
//             ),
//
//             /// Appointment Double Bar Graph
//
//             BlocBuilder<AppointmentGraphBloc, AppointmentGraphState>(
//               builder: (context, state) {
//                 if (state is AppointmentGraphLoading) {
//                   return const Center(child: CircularProgressIndicator());
//                 } else if (state is AppointmentGraphSuccess) {
//                   final graphData = state.appointmentGraph;
//
//                   return Card(
//                     color: AppColors.whiteLightColour,
//                     shadowColor: AppColors.whiteDarkColour,
//                     elevation: 8.r,
//                     child: Padding(
//                       padding: EdgeInsets.symmetric(
//                           horizontal: 16.w, vertical: 16.h),
//                       child: Column(
//                         children: [
//                           Row(
//                             children: [
//                               Text(
//                                 AppTexts.totalNoOfAppointments,
//                                 style: AppTextStyles.nunito8w400.black10,
//                               ),
//                               Spacer(),
//                               Text(
//                                 AppTexts.totalEarning,
//                                 style: AppTextStyles.nunito8w400.black10,
//                               )
//                             ],
//                           ),
//                           Row(
//                             children: [
//                               Text(
//                                 (graphData.totalCompleted +
//                                         graphData.totalCancelled)
//                                     .toString(),
//                                 style: AppTextStyles.nunito20w800.black10,
//                               ),
//                               Spacer(),
//                               Text(
//                                 "\u20B9${graphData.totalEarnings.toString()}/-",
//                                 style: AppTextStyles.nunito20w800.black10,
//                               )
//                             ],
//                           ),
//                           Divider(),
//                           Padding(
//                             padding: const EdgeInsets.all(8.0),
//                             child: SizedBox(
//                               height: 160.h,
//                               child: SfCartesianChart(
//                                 trackballBehavior: TrackballBehavior(
//                                     lineColor: AppColors.primary4Colour,
//                                     enable: true,
//                                     tooltipAlignment: ChartAlignment.center,
//                                     activationMode: ActivationMode.singleTap,
//                                     tooltipDisplayMode:
//                                         TrackballDisplayMode.groupAllPoints),
//                                 zoomPanBehavior: ZoomPanBehavior(
//                                   enablePinching: true,
//                                   enablePanning: true,
//                                   enableDoubleTapZooming: true,
//                                   enableMouseWheelZooming: false,
//                                   zoomMode: ZoomMode.x,
//                                 ),
//                                 primaryXAxis: CategoryAxis(
//                                   autoScrollingDelta: 5,
//                                   autoScrollingMode: AutoScrollingMode.start,
//                                   majorGridLines: MajorGridLines(width: 0),
//                                   // Remove grid lines
//                                   axisLine: AxisLine(width: 0),
//                                 ),
//                                 primaryYAxis: NumericAxis(
//                                   majorGridLines: MajorGridLines(width: 0),
//                                   // Remove grid lines
//                                   axisLine: AxisLine(width: 0),
//                                 ),
//                                 series: <CartesianSeries>[
//                                   ///bar1
//                                   ColumnSeries<GraphEntity, String>(
//                                     name: AppTexts.appointmentsCompleted,
//                                     dataSource: graphData.graphData,
//                                     xValueMapper: (GraphEntity data, _) =>
//                                         data.month,
//                                     yValueMapper: (GraphEntity data, _) =>
//                                         data.completed.toDouble(),
//                                     borderRadius: BorderRadius.only(
//                                       topLeft: Radius.circular(15),
//                                       topRight: Radius.circular(15),
//                                     ),
//                                     color: AppColors.primary4Colour,
//                                     width: 0.3.w,
//                                     spacing: 0.2.r,
//                                   ),
//
//                                   ///bar2
//                                   ColumnSeries<GraphEntity, String>(
//                                     name: AppTexts.appointmentCancelled,
//                                     dataSource: graphData.graphData,
//                                     xValueMapper: (GraphEntity data, _) =>
//                                         data.month,
//                                     yValueMapper: (GraphEntity data, _) =>
//                                         data.cancelled.toDouble(),
//                                     borderRadius: BorderRadius.only(
//                                       topLeft: Radius.circular(15),
//                                       topRight: Radius.circular(15),
//                                     ),
//                                     // Rou
//                                     color: AppColors.errorColour,
//                                     //// Different color for comparison
//                                     width: 0.3.w,
//                                     // Reduce bar thickness (default is 0.7)
//                                     spacing: 0.2.r,
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                           Row(
//                             children: [
//                               SvgPicture.asset(
//                                 AppMedia.icnCircle1,
//                                 height: 10.h,
//                                 width: 10,
//                               ),
//                               SizedBox(
//                                 width: 5.w,
//                               ),
//                               Text(
//                                 "${AppTexts.appointmentsCompleted} ${graphData.totalCompleted.toString()}",
//                                 style: AppTextStyles.nunito8w400.black10,
//                               ),
//                               Spacer(),
//                               SvgPicture.asset(
//                                 AppMedia.icnCircle2,
//                                 height: 10.h,
//                                 width: 10,
//                               ),
//
//                               SizedBox(
//                                 width: 5.w,
//                               ),
//                               Text(
//                                 "${AppTexts.appointmentCancelled} ${graphData.totalCancelled.toString()}",
//                                 style: AppTextStyles.nunito8w400.black10,
//                               ),
//
//
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 } else if (state is AppointmentGraphError) {
//                   return Center(child: Text(state.message));
//                 } else {
//                   return Container();
//                 }
//               },
//             ),
//
//             /// Live Chat
//             Padding(
//               padding: EdgeInsets.symmetric(vertical: 20.h),
//               child: Text(
//                 AppTexts.liveChat,
//                 style: AppTextStyles.nunito16w600.primary9,
//               ),
//             ),
//
//             ///Live Chat Bar Graph
//
//             BlocBuilder<LiveChatGraphBloc, LiveChatGraphState>(
//               builder: (context, state) {
//                 if (state is LiveChatGraphLoading) {
//                   return const Center(child: CircularProgressIndicator());
//                 } else if (state is LiveChatGraphSuccess) {
//                   final liveGraph = state.liveChatGraph;
//                   return Card(
//                     color: AppColors.whiteLightColour,
//                     shadowColor: AppColors.whiteDarkColour,
//                     elevation: 8.r,
//                     child: Padding(
//                       padding: EdgeInsets.symmetric(
//                           horizontal: 16.w, vertical: 16.h),
//                       child: Column(
//                         children: [
//                           Row(
//                             children: [
//                               Text(
//                                 AppTexts.totalNoOfAppointments,
//                                 style: AppTextStyles.nunito8w400.black10,
//                               ),
//                               Spacer(),
//                               Text(
//                                 AppTexts.totalEarning,
//                                 style: AppTextStyles.nunito8w400.black10,
//                               )
//                             ],
//                           ),
//                           Row(
//                             children: [
//                               Text(
//                                 liveGraph.totalSessions.toString(),
//                                 style: AppTextStyles.nunito20w800.black10,
//                               ),
//                               Spacer(),
//                               Text(
//                                 "\u20B9 ${liveGraph.totalEarnings.toString()}/-",
//                                 style: AppTextStyles.nunito20w800.black10,
//                               )
//                             ],
//                           ),
//                           Divider(),
//                           SizedBox(
//                             height: 160.h,
//                             child: SfCartesianChart(
//                               trackballBehavior: TrackballBehavior(
//                                   lineColor: AppColors.primary4Colour,
//                                   enable: true,
//                                   tooltipAlignment: ChartAlignment.center,
//                                   activationMode: ActivationMode.singleTap,
//                                   tooltipDisplayMode:
//                                       TrackballDisplayMode.groupAllPoints),
//                               zoomPanBehavior: ZoomPanBehavior(
//                                 enablePinching: true,
//                                 enablePanning: true,
//                                 enableDoubleTapZooming: true,
//                                 enableMouseWheelZooming: false,
//                                 zoomMode: ZoomMode.x,
//                               ),
//                               primaryXAxis: CategoryAxis(
//                                 autoScrollingDelta: 5,
//                                 autoScrollingMode: AutoScrollingMode.start,
//                                 majorGridLines: MajorGridLines(width: 0),
//                                 // Remove grid lines
//                                 axisLine: AxisLine(width: 0),
//                               ),
//                               primaryYAxis: NumericAxis(
//                                 majorGridLines: MajorGridLines(width: 0),
//                                 // Remove grid lines
//                                 axisLine: AxisLine(width: 0),
//                               ),
//                               series: <CartesianSeries>[
//                                 ///bar1
//                                 ColumnSeries<LiveGraphEntity, String>(
//                                   name: "No.Of Mins",
//                                   dataSource: liveGraph.liveGraphData,
//                                   xValueMapper: (LiveGraphEntity data, _) => data.month,
//                                   yValueMapper: (LiveGraphEntity data, _) => data.totalDuration.toDouble(),
//                                   borderRadius: BorderRadius.only(
//                                     topLeft: Radius.circular(15.r),
//                                     topRight: Radius.circular(15.r),
//                                   ),
//                                   color: AppColors.primary4Colour,
//                                   width: 0.3.w,
//                                   spacing: 0.2.r,
//                                 ),
//                               ],
//                             ),
//                           ),
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               SvgPicture.asset(
//                                 AppMedia.icnCircle1,
//                                 height: 10.h,
//                                 width: 10,
//                               ),
//                               SizedBox(
//                                 width: 5.w,
//                               ),
//                               Text(
//                                 " ${liveGraph.totalDuration.toString()} ${AppTexts.minsSpent}",
//                                 style: AppTextStyles.nunito10w400.black10,
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 } else if (state is LiveChatGraphError) {
//                   return Center(child: Text(state.message));
//                 } else {
//                   return Container();
//                 }
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
//


import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:therapist/core/extentions/context_extensions.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';
import 'package:therapist/features/insights/presentation/manager/appointment_graph/appointment_graph_bloc.dart';
import 'package:therapist/features/insights/presentation/manager/live_chat_graph/live_chat_graph_bloc.dart';

import '../../../../core/common/app/cache_helper.dart';
import '../../../../core/common/widgets/shimmer_effect.dart';
import '../../../../core/constants/media_constants.dart';
import '../../../../core/constants/texts_constants.dart';
import '../../../../core/services/injection/injectiontion_container.dart';
import '../../../../core/styles/app_colors.dart';
import '../../../../core/styles/app_text_styles.dart';
import '../../../home/presentation/manager/earnings_counts/earning_bloc.dart';
import '../../domain/entities/appointment_graph_entity.dart';
import '../../domain/entities/live_chat_graph_entity.dart';

class MonthlyRevenueScreeen extends StatefulWidget {
  const MonthlyRevenueScreeen({
    super.key,
  });

  @override
  State<MonthlyRevenueScreeen> createState() => _MonthlyRevenueScreeenState();
}

class _MonthlyRevenueScreeenState extends State<MonthlyRevenueScreeen> {
  final cacheHelper = sl<CacheHelper>();
  late final String? therapistId;
  late final String? token;

  // State variables for date management
  String _apiStartDate = "";
  String _apiEndDate = "";
  String _displayDateRange = "";

  @override
  void initState() {
    super.initState();
    token = cacheHelper.getAccessToken();
    therapistId = cacheHelper.getTherapistId();
    _setDefaultDateRange();
  }

  void _setDefaultDateRange() {
    final now = DateTime.now();
    final firstDayOfMonth = DateTime(now.year, now.month, 1);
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

    if (token != null) {
      _fetchData();
    }
  }

  void _fetchData() {
    // Fetch total earnings
    context.read<EarningBloc>().add(GetEarningEvent(
        token: token!,
        therapistId: therapistId ?? "",
        endDate: _apiEndDate,
        startDate: _apiStartDate));

    // Fetch appointment graph data
    // ASSUMPTION: The event is updated to take date parameters
    context.read<AppointmentGraphBloc>().add(GetAppointmentGraph(
      token: token!,
      // startDate: _apiStartDate,
      // endDate: _apiEndDate,
    ));

    // Fetch live chat graph data
    // ASSUMPTION: The event is updated to take date parameters
    context.read<LiveChatGraphBloc>().add(GetLiveChatGraph(
      token: token!,
      // startDate: _apiStartDate,
      // endDate: _apiEndDate,
    ));
  }

  Future<void> _pickDateRange() async {
    DateTimeRange? pickedDateRange = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime.now().add(const Duration(days: 365)),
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
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Revenue DropDown
            Padding(
              padding: EdgeInsets.symmetric(vertical: 20.h),
              child: Row(
                children: [
                  Text(
                    AppTexts.earningRevenue,
                    style: AppTextStyles.nunito14w600.black10,
                  ),
                  const Spacer(),
                  Text(
                    _displayDateRange,
                    style: AppTextStyles.nunito14w600.black10,
                  ),
                  SizedBox(width: 5.w),
                  InkWell(
                    onTap: _pickDateRange,
                    child: SvgPicture.asset(AppMedia.downArrowVector),
                  ),
                ],
              ),
            ),

            /// Total Earning Card
            _buildEarningCard(),

            /// Appointments Title
            Padding(
              padding: EdgeInsets.symmetric(vertical: 20.h),
              child: Text(
                AppTexts.appointments,
                style: AppTextStyles.nunito16w600.primary9,
              ),
            ),

            /// Appointment Double Bar Graph
            _buildAppointmentGraph(),

            /// Live Chat Title
            Padding(
              padding: EdgeInsets.symmetric(vertical: 20.h),
              child: Text(
                AppTexts.liveChat,
                style: AppTextStyles.nunito16w600.primary9,
              ),
            ),

            ///Live Chat Bar Graph
            _buildLiveChatGraph(),

            SizedBox(height: 20.h), // Some padding at the bottom
          ],
        ),
      ),
    );
  }

  Widget _buildEarningCard() {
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
                padding:
                EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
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
                          "${earnings.totalEarnings}/-",
                          style: AppTextStyles.nunito24w800.black10,
                        ),
                        const Spacer(),
                        SvgPicture.asset(AppMedia.icnArrowRight,
                            height: 20.h, width: 20.w),
                      ],
                    ),
                    SizedBox(height: 10.h),
                    Row(
                      children: [
                        Text(
                          AppTexts.receivedAmount,
                          style: AppTextStyles.nunito12w400.white10,
                        ),
                        const Spacer(),
                        Text(
                          AppTexts.dueAmount,
                          style: AppTextStyles.nunito12w400.white10,
                        ),
                      ],
                    ),
                    SizedBox(height: 5.h),
                    Row(
                      children: [
                        Text(
                          "${earnings.receivedAmount}/-",
                          style: AppTextStyles.nunito14w800.success,
                        ),
                        const Spacer(),
                        Text(
                          "${earnings.dueAmount}/-",
                          style: AppTextStyles.nunito14w800.error,
                        ),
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
          return _buildEarningCardShimmer();
        }
      },
    );
  }

  Widget _buildAppointmentGraph() {
    return BlocBuilder<AppointmentGraphBloc, AppointmentGraphState>(
      builder: (context, state) {
        if (state is AppointmentGraphLoading) {
          return _buildGraphCardShimmer();
        } else if (state is AppointmentGraphSuccess) {
          final graphData = state.appointmentGraph;
          return Card(
            color: AppColors.whiteLightColour,
            shadowColor: AppColors.whiteDarkColour,
            elevation: 8.r,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        AppTexts.totalNoOfAppointments,
                        style: AppTextStyles.nunito8w400.black10,
                      ),
                      const Spacer(),
                      Text(
                        AppTexts.totalEarning,
                        style: AppTextStyles.nunito8w400.black10,
                      )
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        (graphData.totalCompleted + graphData.totalCancelled)
                            .toString(),
                        style: AppTextStyles.nunito20w800.black10,
                      ),
                      const Spacer(),
                      Text(
                        "\u20B9${graphData.totalEarnings}/-",
                        style: AppTextStyles.nunito20w800.black10,
                      )
                    ],
                  ),
                  const Divider(),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      height: 160.h,
                      child: SfCartesianChart(
                        trackballBehavior: TrackballBehavior(
                            lineColor: AppColors.primary4Colour,
                            enable: true,
                            tooltipAlignment: ChartAlignment.center,
                            activationMode: ActivationMode.singleTap,
                            tooltipDisplayMode:
                            TrackballDisplayMode.groupAllPoints),
                        zoomPanBehavior: ZoomPanBehavior(
                          enablePinching: true,
                          enablePanning: true,
                          enableDoubleTapZooming: true,
                          enableMouseWheelZooming: false,
                          zoomMode: ZoomMode.x,
                        ),
                        primaryXAxis: CategoryAxis(
                          autoScrollingDelta: 5,
                          autoScrollingMode: AutoScrollingMode.start,
                          majorGridLines: const MajorGridLines(width: 0),
                          axisLine: const AxisLine(width: 0),
                        ),
                        primaryYAxis: NumericAxis(
                          majorGridLines: const MajorGridLines(width: 0),
                          axisLine: const AxisLine(width: 0),
                        ),
                        series: <CartesianSeries>[
                          ColumnSeries<GraphEntity, String>(
                            name: AppTexts.appointmentsCompleted,
                            dataSource: graphData.graphData,
                            xValueMapper: (GraphEntity data, _) => data.month,
                            yValueMapper: (GraphEntity data, _) =>
                                data.completed.toDouble(),
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(15),
                              topRight: Radius.circular(15),
                            ),
                            color: AppColors.primary4Colour,
                            width: 0.3,
                            spacing: 0.2,
                          ),
                          ColumnSeries<GraphEntity, String>(
                            name: AppTexts.appointmentCancelled,
                            dataSource: graphData.graphData,
                            xValueMapper: (GraphEntity data, _) => data.month,
                            yValueMapper: (GraphEntity data, _) =>
                                data.cancelled.toDouble(),
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(15),
                              topRight: Radius.circular(15),
                            ),
                            color: AppColors.errorColour,
                            width: 0.3,
                            spacing: 0.2,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      SvgPicture.asset(AppMedia.icnCircle1,
                          height: 10.h, width: 10),
                      SizedBox(width: 5.w),
                      Text(
                        "${AppTexts.appointmentsCompleted} ${graphData.totalCompleted}",
                        style: AppTextStyles.nunito8w400.black10,
                      ),
                      const Spacer(),
                      SvgPicture.asset(AppMedia.icnCircle2,
                          height: 10.h, width: 10),
                      SizedBox(width: 5.w),
                      Text(
                        "${AppTexts.appointmentCancelled} ${graphData.totalCancelled}",
                        style: AppTextStyles.nunito8w400.black10,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        } else if (state is AppointmentGraphError) {
          return Center(child: Text(state.message));
        } else {
          return _buildGraphCardShimmer();
        }
      },
    );
  }

  Widget _buildLiveChatGraph() {
    return BlocBuilder<LiveChatGraphBloc, LiveChatGraphState>(
      builder: (context, state) {
        if (state is LiveChatGraphLoading) {
          return _buildGraphCardShimmer();
        } else if (state is LiveChatGraphSuccess) {
          final liveGraph = state.liveChatGraph;
          return Card(
            color: AppColors.whiteLightColour,
            shadowColor: AppColors.whiteDarkColour,
            elevation: 8.r,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        AppTexts.totalNoOfAppointments,
                        style: AppTextStyles.nunito8w400.black10,
                      ),
                      const Spacer(),
                      Text(
                        AppTexts.totalEarning,
                        style: AppTextStyles.nunito8w400.black10,
                      )
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        liveGraph.totalSessions.toString(),
                        style: AppTextStyles.nunito20w800.black10,
                      ),
                      const Spacer(),
                      Text(
                        "\u20B9 ${liveGraph.totalEarnings}/-",
                        style: AppTextStyles.nunito20w800.black10,
                      )
                    ],
                  ),
                  const Divider(),
                  SizedBox(
                    height: 160.h,
                    child: SfCartesianChart(
                      trackballBehavior: TrackballBehavior(
                          lineColor: AppColors.primary4Colour,
                          enable: true,
                          tooltipAlignment: ChartAlignment.center,
                          activationMode: ActivationMode.singleTap,
                          tooltipDisplayMode:
                          TrackballDisplayMode.groupAllPoints),
                      zoomPanBehavior: ZoomPanBehavior(
                        enablePinching: true,
                        enablePanning: true,
                        enableDoubleTapZooming: true,
                        enableMouseWheelZooming: false,
                        zoomMode: ZoomMode.x,
                      ),
                      primaryXAxis: CategoryAxis(
                        autoScrollingDelta: 5,
                        autoScrollingMode: AutoScrollingMode.start,
                        majorGridLines: const MajorGridLines(width: 0),
                        axisLine: const AxisLine(width: 0),
                      ),
                      primaryYAxis: NumericAxis(
                        majorGridLines: const MajorGridLines(width: 0),
                        axisLine: const AxisLine(width: 0),
                      ),
                      series: <CartesianSeries>[
                        ColumnSeries<LiveGraphEntity, String>(
                          name: "No.Of Mins",
                          dataSource: liveGraph.liveGraphData,
                          xValueMapper: (LiveGraphEntity data, _) =>
                          data.month,
                          yValueMapper: (LiveGraphEntity data, _) =>
                              data.totalDuration.toDouble(),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(15.r),
                            topRight: Radius.circular(15.r),
                          ),
                          color: AppColors.primary4Colour,
                          width: 0.3,
                          spacing: 0.2,
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(AppMedia.icnCircle1,
                          height: 10.h, width: 10),
                      SizedBox(width: 5.w),
                      Text(
                        " ${liveGraph.totalDuration} ${AppTexts.minsSpent}",
                        style: AppTextStyles.nunito10w400.black10,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        } else if (state is LiveChatGraphError) {
          return Center(child: Text(state.message));
        } else {
          return _buildGraphCardShimmer();
        }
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
              ShimmerEffect(width: 150.w, height: 10.h),
              SizedBox(height: 10.h),
              ShimmerEffect(width: 150.w, height: 30.h),
              SizedBox(height: 12.h),
              Row(
                children: [
                  ShimmerEffect(width: 150.w, height: 10.h),
                  const Spacer(),
                  ShimmerEffect(width: 120.w, height: 10.h),
                ],
              ),
              SizedBox(height: 2.h),
              Row(
                children: [
                  ShimmerEffect(width: 50.w, height: 10.h),
                  const Spacer(),
                  ShimmerEffect(width: 50.w, height: 10.h),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGraphCardShimmer() {
    return Card(
      color: AppColors.whiteLightColour,
      elevation: 8.r,
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            Row(
              children: [
                ShimmerEffect(width: 100.w, height: 10.h),
                const Spacer(),
                ShimmerEffect(width: 100.w, height: 10.h),
              ],
            ),
            SizedBox(height: 8.h),
            Row(
              children: [
                ShimmerEffect(width: 80.w, height: 20.h),
                const Spacer(),
                ShimmerEffect(width: 80.w, height: 20.h),
              ],
            ),
            const Divider(),
            SizedBox(
              height: 160.h,
              child: ShimmerEffect(width: double.infinity, height: 160.h),
            ),
            SizedBox(height: 8.h),
            Row(
              children: [
                ShimmerEffect(width: 120.w, height: 10.h),
                const Spacer(),
                ShimmerEffect(width: 120.w, height: 10.h),
              ],
            ),
          ],
        ),
      ),
    );
  }
}