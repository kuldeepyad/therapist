import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';
import 'package:therapist/features/home/presentation/pages/appointment_details.dart';

import '../../../../core/constants/texts_constants.dart';
import '../../../../core/styles/app_colors.dart';
import '../../../../core/styles/app_text_styles.dart';
import '../../../../core/utils/utils.dart';
import '../../domain/entities/appointment_entity.dart';

class CancelledAppointmentItem extends StatelessWidget {
  const CancelledAppointmentItem({
    super.key, required this.appointment,
  });

  final AppointmentEntity appointment ;

  @override
  Widget build(BuildContext context) {

    final bookingDate = appointment.bookingDate;
    final startTime = parseTime(appointment.bookingSlots.first.mSchdFrom, bookingDate);
    final endTime = parseTime(appointment.bookingSlots.last.mSchdTo, bookingDate);
    final enableTime = startTime.subtract(const Duration(minutes: 15));

    String appointmentDateStr = DateFormat('MMMM d, yyyy').format(appointment.bookingDate);
    String startTimeStr = convert12Hour(appointment.bookingSlots.first.mSchdFrom);
    String endTimeStr = convert12Hour(appointment.bookingSlots.last.mSchdTo);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5.h),
      child: InkWell(
        onTap: (){
          context.push(AppointmentDetailsScreen.path,extra: appointment.id);
        },
        child: Card(
          elevation: 5,
          color: AppColors.whiteLightColour,
          child: Padding(
            padding:  EdgeInsets.symmetric(horizontal: 16.w,vertical: 16.h),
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
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 10.h,),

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
                          appointment.userDetails.name.substring(0,1),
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

                SizedBox(height: 10.h,),

                Divider(),

                SizedBox(height: 10.h,),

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

                SizedBox(height: 10.h,),

                Row(
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(100.r),
                          side: BorderSide(
                            color: AppColors.whiteDarkColour,
                            // Change this to your desired border color
                            width: 1.w, // Adjust the width of the border
                          ),
                        ),
                        backgroundColor: AppColors.primary2Colour,
                        padding: EdgeInsets.fromLTRB(41.w, 11.5.h, 41.w, 11.5.h),
                      ),
                      onPressed: () {
                      },
                      child: Text(
                        AppTexts.reBookButtonText,
                        style: AppTextStyles.nunito14w800.primary5,
                      ),
                    ),

                    Spacer(),

                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(100.r),
                          side: BorderSide(
                            color: AppColors.whiteDarkColour,
                            // Change this to your desired border color
                            width: 1.w, // Adjust the width of the border
                          ),
                        ),
                        backgroundColor: AppColors.whiteLightColour,
                        padding: EdgeInsets.fromLTRB(21.5.w, 11.5.h, 21.5.w, 11.5.h),
                      ),
                      onPressed: () {
                      },
                      child: Text(
                        AppTexts.cancelledButtonText,
                        style: AppTextStyles.nunito14w800.white7,
                      ),
                    ),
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
