import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';

import '../../../../core/constants/media_constants.dart';
import '../../../../core/constants/texts_constants.dart';
import '../../../../core/styles/app_colors.dart';
import '../../../../core/styles/app_text_styles.dart';
import '../../../../core/utils/utils.dart';
import '../../domain/entities/booking_history_entity.dart';

class AppointmentTimeLineItem extends StatelessWidget {
  const AppointmentTimeLineItem({
    super.key, required this.appointment,
  });

 final  BookingHistoryEntity appointment;

  @override
  Widget build(BuildContext context) {

    final bookingDate = appointment.bookingDate;
    final startTime = convert12Hour(appointment.bookingSlots.first.scheduleFrom);
    final endTime = convert12Hour(appointment.bookingSlots.last.scheduleTo);
    String appointmentDateStr = DateFormat('d-MM-yyyy').format(appointment.bookingDate);

    return Padding(
      padding:  EdgeInsets.symmetric(vertical: 4.h),
      child: Container(
        decoration: BoxDecoration(color: AppColors.whiteLightColour,

            borderRadius: BorderRadius.circular(10.r),
            border: Border.all(
              color: AppColors.primary2Colour,
            )

        ),
        child: Padding(
          padding:  EdgeInsets.symmetric(vertical: 18.h,horizontal: 8),
          child: Row(
            children: [
              Expanded(
                flex: 0,
                child: Container(
                  width: 40.w,
                  height: 40.h,
                  decoration: BoxDecoration(
                      color: AppColors.primary2Colour,
                      borderRadius: BorderRadius.circular(100.r)),
                  child: Center(
                      child: SvgPicture.asset(AppMedia.icnCalendar1,
                          height: 20.h, width: 20.w)),
                ),
              ),


              Expanded(
                child: Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 16.h),
                  child: Column(
                    crossAxisAlignment:  CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppTexts.newAppointmentBookedFor,
                        style: AppTextStyles.nunito12w800.primary8,
                      ),
                      Text(
                        "$appointmentDateStr $startTime - $endTime",
                        style: AppTextStyles.nunito12w800.primary8,
                      ),

                      SizedBox(height: 5.h,),

                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              "${AppTexts.date} $appointmentDateStr",
                              style: AppTextStyles.nunito10w400.white10,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              "${AppTexts.time} ${startTime} ",
                              style: AppTextStyles.nunito10w400.white10,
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
  }
}