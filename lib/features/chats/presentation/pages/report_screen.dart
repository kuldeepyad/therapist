import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:therapist/core/extentions/context_extensions.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';

import '../../../../core/constants/media_constants.dart';
import '../../../../core/constants/texts_constants.dart';
import '../../../../core/styles/app_colors.dart';
import '../../../../core/styles/app_text_styles.dart';
import '../../../home/presentation/widgets/pdf_item.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  static const path = '/reportScreen';

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  int _selectedReasonValue = 1;
  String _selectedReason = AppTexts.scheduleChange;
  final TextEditingController reasonController = TextEditingController();

  void updateDuration(int newDuration) {
    setState(() {
      _selectedReasonValue = newDuration;

      switch (_selectedReasonValue) {
        case 1:
          _selectedReason = AppTexts.scheduleChange;
          break;
        case 2:
          _selectedReason = AppTexts.unexpectedWork;
          break;
        case 3:
          _selectedReason = AppTexts.betterTherapist;
          break;
        case 4:
          _selectedReason = AppTexts.noConcernAnymore;
          break;
        case 5:
          _selectedReason = AppTexts.report;
          break;
        default:
          _selectedReason = AppTexts.report;
      }

      if (kDebugMode) {
        print("Selected Reason --> $_selectedReason");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.whiteLightColour,
        title: Text(
          AppTexts.reason,
          style: AppTextStyles.nunito16w800.black10,
        ),
      ),
      body: Column(
        children: [
          /// Body
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Radio Selectors
                  Padding(
                    padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Radio<int>(
                              value: 1,
                              groupValue: _selectedReasonValue,
                              onChanged: (value) {
                                updateDuration(value!);
                              },
                            ),
                            Text(
                              AppTexts.scheduleChange,
                              style: AppTextStyles.nunito18w600.black8,
                              textAlign: TextAlign.start,
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Radio<int>(
                              value: 2,
                              groupValue: _selectedReasonValue,
                              onChanged: (value) {
                                updateDuration(value!);
                              },
                            ),
                            Text(
                              AppTexts.unexpectedWork,
                              style: AppTextStyles.nunito18w600.black8,
                              textAlign: TextAlign.start,
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Radio<int>(
                              value: 3,
                              groupValue: _selectedReasonValue,
                              onChanged: (value) {
                                updateDuration(value!);
                              },
                            ),
                            Text(
                              AppTexts.betterTherapist,
                              style: AppTextStyles.nunito18w600.black8,
                              textAlign: TextAlign.start,
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Radio<int>(
                              value: 4,
                              groupValue: _selectedReasonValue,
                              onChanged: (value) {
                                updateDuration(value!);
                              },
                            ),
                            Text(
                              AppTexts.noConcernAnymore,
                              style: AppTextStyles.nunito18w600.black8,
                              textAlign: TextAlign.start,
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Radio<int>(
                              value: 5,
                              groupValue: _selectedReasonValue,
                              onChanged: (value) {
                                updateDuration(value!);
                              },
                            ),
                            Text(
                              AppTexts.report,
                              style: AppTextStyles.nunito18w600.black8,
                              textAlign: TextAlign.start,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  /// Input Text Field
                  Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                    child: TextField(
                      controller: reasonController,
                      maxLines: 10,
                      minLines: 5,
                      decoration: InputDecoration(
                        hintText: AppTexts.reason,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.0),
                          borderSide: BorderSide(
                              color: AppColors.whiteNormalActiveColour,
                              width: 1.w),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10.0),
                          borderSide: BorderSide(
                              color: AppColors.whiteNormalActiveColour,
                              width: 1.w),
                        ),
                      ),
                      keyboardType: TextInputType.text,
                    ),
                  ),

                  /// Add Attachments

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Text(
                      AppTexts.addAttachments,
                      style: AppTextStyles.nunito16w600.black10,
                    ),
                  ),

                  /// Upload Attachment Box
                  Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                    child: DottedBorder(
                      borderType: BorderType.RRect,
                      radius: Radius.circular(10.r),
                      dashPattern: [7, 6],
                      color: AppColors.whiteDarkColour,
                      strokeWidth: 1.w,
                      child: Container(
                        width: context.width,
                        // or specify a width as needed
                        height: 79.h,
                        // Adjust height as needed
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                              8.0), // Add a slight border radius
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(AppMedia.icnUpload,
                                  height: 18.h, width: 18.w),
                              SizedBox(height: 8.h),
                              Text(AppTexts.uploadAttach1,
                                  textAlign: TextAlign.center,
                                  style: AppTextStyles.nunito12w600.primary10),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  /// PDF List
                  ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      scrollDirection: Axis.vertical,
                      itemCount: 5,
                      itemBuilder: (context, index) {
                        return PDFListItem();
                      }),
                ],
              ),
            ),
          ),

          /// Buttons
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
            child: SizedBox(
              width: context.width,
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
                  padding: EdgeInsets.fromLTRB(11.5.w, 13.5.h, 11.5.w, 13.5.h),
                ),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return Dialog(
                        backgroundColor: AppColors.whiteLightColour,
                        insetPadding: EdgeInsets.symmetric(
                            horizontal: 16.w, vertical: 20.h),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: 16.w, vertical: 20.h),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                AppTexts.sureCancelAppointment,
                                style: AppTextStyles.nunito20w600.black4,
                                textAlign: TextAlign.center,
                              ),
                              SizedBox(
                                height: 12.h,
                              ),
                              Text(AppTexts.cancellationPolicy,
                                  style: AppTextStyles.nunito14w600.black4),
                              SizedBox(
                                height: 8.h,
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("1. ",
                                      style: AppTextStyles.nunito14w600.white6),
                                  Expanded(
                                      child: Text(AppTexts.profileBioDesc,
                                          style: AppTextStyles
                                              .nunito14w600.white7)),
                                ],
                              ),
                              SizedBox(
                                height: 8.h,
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("2. ",
                                      style: AppTextStyles.nunito14w600.white6),
                                  Expanded(
                                      child: Text(AppTexts.profileBioDesc,
                                          style: AppTextStyles
                                              .nunito14w600.white7)),
                                ],
                              ),
                              SizedBox(
                                height: 8.h,
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("3. ",
                                      style: AppTextStyles.nunito14w600.white6),
                                  Expanded(
                                      child: Text(AppTexts.profileBioDesc,
                                          style: AppTextStyles
                                              .nunito14w600.white7)),
                                ],
                              ),
                              SizedBox(
                                height: 12.h,
                              ),
                              Row(
                                children: [
                                  Expanded(
                                      child: Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 5.w),
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(100.r),
                                          side: BorderSide(
                                            color: AppColors.blackDarkColour,
                                            // Change this to your desired border color
                                            width: 0.5
                                                .w, // Adjust the width of the border
                                          ),
                                        ),
                                        backgroundColor:
                                            AppColors.whiteLightColour,
                                        padding: EdgeInsets.fromLTRB(
                                            15.w, 13.5.h, 15.w, 13.5.h),
                                      ),
                                      onPressed: () {
                                        // context.go(HomeScreen.path);
                                      },
                                      child: Text(
                                        AppTexts.yes,
                                        style:
                                            AppTextStyles.nunito16w600.black10,
                                      ),
                                    ),
                                  )),
                                  Expanded(
                                      child: Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 5.w),
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(100.r),
                                          side: BorderSide(
                                            color: AppColors.primary4Colour,
                                            // Change this to your desired border color
                                            width: 1
                                                .w, // Adjust the width of the border
                                          ),
                                        ),
                                        backgroundColor:
                                            AppColors.primary4Colour,
                                        padding: EdgeInsets.fromLTRB(
                                            15.w, 13.5.h, 15.w, 13.5.h),
                                      ),
                                      onPressed: () {
                                        context.pop();
                                      },
                                      child: Text(
                                        AppTexts.no,
                                        style:
                                            AppTextStyles.nunito16w600.white1,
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
                },
                child: Text(
                  AppTexts.submit,
                  style: AppTextStyles.nunito14w800.white1,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
