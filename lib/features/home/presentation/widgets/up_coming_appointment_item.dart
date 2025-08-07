import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/constants/texts_constants.dart';
import '../../../../core/styles/app_colors.dart';
import '../../../../core/styles/app_text_styles.dart';
import '../../../../core/utils/global_time_stream.dart';
import '../../../../core/utils/utils.dart';
import '../../../sessions/domain/entities/appointment_entity.dart';
import '../pages/appointment_details.dart';

class UpComingAppointmentItem extends StatelessWidget {
  const UpComingAppointmentItem({
    super.key,
    required this.appointment,
  });

  final AppointmentEntity appointment;

  @override
  Widget build(BuildContext context) {
    final bookingDate = appointment.bookingDate;
    final startTime =
        parseTime(appointment.bookingSlots.first.mSchdFrom, bookingDate);
    final endTime =
        parseTime(appointment.bookingSlots.last.mSchdTo, bookingDate);
    final enableTime = startTime.subtract(const Duration(minutes: 15));

    String appointmentDateStr =
        DateFormat('MMMM d, yyyy').format(appointment.bookingDate);
    String startTimeStr =
        convert12Hour(appointment.bookingSlots.first.mSchdFrom);
    String endTimeStr = convert12Hour(appointment.bookingSlots.last.mSchdTo);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5.h),
      child: InkWell(
        onTap: () {
          context.push(AppointmentDetailsScreen.path, extra: appointment.id);
        },
        child: Card(
          elevation: 5,
          color: AppColors.whiteLightColour,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: Column(
              children: [
                Row(
                  children: [
                    Text(
                      AppTexts.appointmentId,
                      style: AppTextStyles.nunito14w800.primary10,
                    ),
                    Expanded(
                      child: Text(
                        appointment.appointmentNo,
                        style: AppTextStyles.nunito14w800.primary10,
                        maxLines: 1,
                      ),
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
                        color: AppColors.primary3Colour,
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                      child: Center(
                        child: Text(
                          appointment.userDetails.name.substring(0, 1),
                          style: AppTextStyles.nunito24w600.white10,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 10.w,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          appointment.userDetails.name,
                          style: AppTextStyles.nunito14w800.black10,
                        ),
                        Text(
                          "${AppTexts.clientId} ${appointment.userDetails.id}",
                          style: AppTextStyles.nunito12w600.white10,
                        ),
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
                    Text(
                      appointmentDateStr,
                      style: AppTextStyles.nunito14w800.primary10,
                    ),
                    Spacer(),
                    Text(
                      "$startTimeStr to $endTimeStr",
                      style: AppTextStyles.nunito14w800.primary10,
                    ),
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
                        color: AppColors.primary5Colour,
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                    SizedBox(
                      width: 10.w,
                    ),
                    Text(
                      appointment.bookingType,
                      style: AppTextStyles.nunito14w800.primary10,
                    ),
                    Spacer(),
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

                          return ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(100.r),
                                side: BorderSide(
                                  color: joinEnabled
                                      ? AppColors.primary4Colour
                                      : AppColors.whiteDarkHoverColour,
                                  // Change this to your desired border color
                                  width: 1.w, // Adjust the width of the border
                                ),
                              ),
                              backgroundColor: joinEnabled
                                  ? AppColors.primary4Colour
                                  : AppColors.whiteDarkHoverColour,
                              padding: EdgeInsets.fromLTRB(
                                  24.5.w, 11.5.h, 24.5.w, 11.5.h),
                            ),
                            onPressed: () async {


                              if(joinEnabled){

                                final meetLink = appointment
                                        .meetLink;

                                // --- START: ROBUST CHECKS ---

                                // Check 1: Handle if the link from the API is null or an empty string.
                                if (meetLink.isEmpty) {
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(
                                    const SnackBar(
                                        content: Text(
                                            'Meeting link is not available.')),
                                  );

                                  return; // Stop execution
                                }

                                // Check 2: Safely try to parse the URL. Uri.tryParse returns null if the string is not a valid URL format.
                                final Uri? url =
                                Uri.tryParse(meetLink);
                                if (url == null) {
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(
                                    const SnackBar(
                                        content: Text(
                                            'The meeting link is invalid or malformed.')),
                                  );

                                  return; // Stop execution
                                }

                                // Check 3: If all checks pass, attempt to launch the valid URL.
                                if (!await launchUrl(
                                url,
                                mode: LaunchMode
                                    .externalApplication,
                                )) {
                              // This handles cases where the OS fails to open the link.

                              ScaffoldMessenger.of(context)
                                  .showSnackBar(
                              const SnackBar(
                              content: Text(
                              'Could not open the meeting link.')),
                              );
                              }
                              // --- END: ROBUST CHECKS ---

                              }else{


                                ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                        content: Text(
                                            "You can join 15 minutes before the session starts.")));

                              }

                            },
                            child: Text(
                              AppTexts.joinNowButtonText,
                              style: AppTextStyles.nunito14w800.white1,
                            ),
                          );
                        }),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
