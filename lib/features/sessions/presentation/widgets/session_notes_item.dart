import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:therapist/core/extentions/context_extensions.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/constants/media_constants.dart';
import '../../../../core/constants/texts_constants.dart';
import '../../../../core/styles/app_colors.dart';
import '../../../../core/styles/app_text_styles.dart';
import '../../../../core/utils/utils.dart';
import '../../domain/entities/session_notes_entity.dart';

class SessionNotesItem extends StatelessWidget {
  const SessionNotesItem({
    super.key,
    required this.sessionNotesEntity,
  });

  final SessionNotesEntity sessionNotesEntity;

  @override
  Widget build(BuildContext context) {
    String date = DateFormat('d-MM-yyyy').format(sessionNotesEntity.createdAt);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Container(
        decoration: BoxDecoration(
            color: AppColors.whiteLightColour,
            borderRadius: BorderRadius.circular(10.r),
            border: Border.all(
              color: AppColors.primary2Colour,
            )),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 18.h, horizontal: 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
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
                      child: SvgPicture.asset(AppMedia.icnNotes,
                          height: 20.h, width: 20.w)),
                ),
              ),
              Expanded(
                flex: 3,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${AppTexts.sessionID} : ${sessionNotesEntity.id}",
                        style: AppTextStyles.nunito12w800.primary8,
                      ),
                      SizedBox(
                        height: 5.h,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              "${AppTexts.date} : $date",
                              style: AppTextStyles.nunito10w400.white10,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              "${AppTexts.time} : ${getTime(sessionNotesEntity.createdAt.toString())}",
                              style: AppTextStyles.nunito10w400.white10,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                  flex: 1,
                  child: InkWell(
                    onTap: () {
                      viewNotesAlertDialog(context, sessionNotesEntity);
                    },
                    child: SvgPicture.asset(
                      AppMedia.icnEye,
                      height: 19.h,
                      width: 19.w,
                      colorFilter: ColorFilter.mode(
                          AppColors.primary4Colour, BlendMode.srcIn),
                    ),
                  )),

            ],
          ),
        ),
      ),
    );
  }
}


// --- NEW: Helper function to extract a filename from a URL ---
String _getFilenameFromUrl(String url) {
  try {
    // Find the last '/' and get the substring after it
    return url.substring(url.lastIndexOf('/') + 1);
  } catch (e) {
    // If parsing fails for any reason, return a generic placeholder
    return "attachment.file";
  }
}

// --- NEW: Helper function to safely launch the URL ---
Future<void> _launchAttachmentUrl(BuildContext context, String urlString) async {
  if (urlString.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Attachment link is not available.')),
    );
    return;
  }

  final Uri? url = Uri.tryParse(urlString);
  if (url == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('The attachment link is invalid.')),
    );
    return;
  }

  if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Could not open the attachment: $urlString')),
    );
  }
}

void viewNotesAlertDialog(
    BuildContext context, SessionNotesEntity sessionNotesEntity) {
  showDialog(
    context: context,
    builder: (BuildContext context) {

      final String attachmentFilename = _getFilenameFromUrl(sessionNotesEntity.attachment);


      String date = DateFormat('d/MM/yyyy').format(sessionNotesEntity.createdAt);

      return Dialog(
        backgroundColor: AppColors.whiteLightColour,
        insetPadding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 20.h),
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 20.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Title
                Row(
                  children: [
                    Text(
                      AppTexts.sessionNotes,
                      style: AppTextStyles.nunito16w800.black10,
                    ),
                    Spacer(),
                    InkWell(
                      onTap: () {
                        context.pop();
                      },
                      child: SvgPicture.asset(
                        AppMedia.crossDialog,
                        height: 14.h,
                        width: 14.w,
                      ),
                    ),
                  ],
                ),

                SizedBox(
                  height: 15.h,
                ),

                /// Body
                SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppTexts.sessionID,
                        style: AppTextStyles.nunito14w800.black10,
                      ),
                      Text(
                        sessionNotesEntity.id,
                        style: AppTextStyles.nunito12w400.primary8,
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      Text(
                        AppTexts.dateTime1,
                        style: AppTextStyles.nunito14w800.black10,
                      ),
                      Text(
                        "$date ${getTime(sessionNotesEntity.createdAt.toString())}",
                        style: AppTextStyles.nunito12w400.primary8,
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      Text(
                        AppTexts.diagnosticImpression,
                        style: AppTextStyles.nunito14w800.black10,
                      ),
                      Text(
                        sessionNotesEntity.diagnosticImpression,
                        style: AppTextStyles.nunito12w400.primary8,
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      Text(
                        AppTexts.sessionFocus,
                        style: AppTextStyles.nunito14w800.black10,
                      ),
                      Text(
                        sessionNotesEntity.sessionFocus,
                        style: AppTextStyles.nunito12w400.primary8,
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      Text(
                        AppTexts.observations,
                        style: AppTextStyles.nunito14w800.black10,
                      ),
                      Text(
                        sessionNotesEntity.observations,
                        style: AppTextStyles.nunito12w400.primary8,
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      Text(
                        AppTexts.studentGoals,
                        style: AppTextStyles.nunito14w800.black10,
                      ),
                      Text(
                        sessionNotesEntity.clientGoals,
                        style: AppTextStyles.nunito12w400.primary8,
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      Text(
                        AppTexts.therapeuticIntervention,
                        style: AppTextStyles.nunito14w800.black10,
                      ),
                      Text(
                        sessionNotesEntity.therapeuticIntervention,
                        style: AppTextStyles.nunito12w400.primary8,
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      Text(
                        AppTexts.tasksGiven,
                        style: AppTextStyles.nunito14w800.black10,
                      ),
                      Text(
                        sessionNotesEntity.tasksGiven,
                        style: AppTextStyles.nunito12w400.primary8,
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      Text(
                        AppTexts.plannedIntervention,
                        style: AppTextStyles.nunito14w800.black10,
                      ),
                      Text(
                        sessionNotesEntity.plannedIntervention,
                        style: AppTextStyles.nunito12w400.primary8,
                      ),
                      SizedBox(
                        height: 12.h,
                      ),
                      Text(
                        AppTexts.importantNotes,
                        style: AppTextStyles.nunito14w800.black10,
                      ),
                      Text(
                        sessionNotesEntity.importantNotes,
                        style: AppTextStyles.nunito12w400.primary8,
                      ),


                      /// Attachment and View Button.
                      // Row(
                      //   children: [
                      //     Expanded(
                      //       flex: 4,
                      //       child: Column(
                      //         crossAxisAlignment: CrossAxisAlignment.start,
                      //         children: [
                      //           Text(
                      //             AppTexts.attachment,
                      //             style: AppTextStyles.nunito14w800.black10,
                      //           ),
                      //           Text(
                      //             "${sessionNotesEntity.attachment}",
                      //             style: AppTextStyles.nunito12w400.primary8,
                      //           ),
                      //         ],
                      //       ),
                      //     ),
                      //
                      //     Expanded(
                      //       flex: 2,
                      //       child: Padding(
                      //         padding: EdgeInsets.symmetric(vertical: 16.h),
                      //         child: SizedBox(
                      //           width: context.width,
                      //           child: ElevatedButton(
                      //             style: ElevatedButton.styleFrom(
                      //               shape: RoundedRectangleBorder(
                      //                 borderRadius: BorderRadius.circular(100.r),
                      //                 side: BorderSide(
                      //                   color: AppColors.primary4Colour,
                      //                   // Change this to your desired border color
                      //                   width: 1.w, // Adjust the width of the border
                      //                 ),
                      //               ),
                      //               backgroundColor: AppColors.whiteLightColour,
                      //               padding: EdgeInsets.fromLTRB(10.w, 10.h, 10.w, 10.h),
                      //             ),
                      //             onPressed: () {
                      //               context.pop();
                      //             },
                      //             child: Row(
                      //               mainAxisAlignment: MainAxisAlignment.center,
                      //               children: [
                      //                 SvgPicture.asset(
                      //                   AppMedia.icnEye,
                      //                   height: 18.h,
                      //                   width: 18.w,
                      //                   colorFilter: ColorFilter.mode(
                      //                       AppColors.primary4Colour, BlendMode.srcIn),
                      //                 ),
                      //                 SizedBox(
                      //                   width: 4.w,
                      //                 ),
                      //                 Text(
                      //                   AppTexts.view,
                      //                   style: AppTextStyles.nunito12w800.primary4,
                      //                 ),
                      //               ],
                      //             ),
                      //           ),
                      //         ),
                      //       ),
                      //     ),
                      //   ],
                      // ),

                      if (sessionNotesEntity.attachment.isNotEmpty)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              flex: 4,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    AppTexts.attachment,
                                    style: AppTextStyles.nunito14w800.black10,
                                  ),
                                  SizedBox(height: 4.h),
                                  Text(
                                    // Display the clean filename, not the long URL
                                    attachmentFilename,
                                    style: AppTextStyles.nunito12w400.primary8,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(100.r),
                                    side: BorderSide(
                                      color: AppColors.primary4Colour,
                                      width: 1.w,
                                    ),
                                  ),
                                  backgroundColor: AppColors.whiteLightColour,
                                  padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
                                  elevation: 2,
                                ),
                                // --- UPDATED onPressed LOGIC ---
                                onPressed: () {
                                  _launchAttachmentUrl(context, sessionNotesEntity.attachment);
                                },
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset(
                                      AppMedia.icnEye,
                                      height: 18.h,
                                      width: 18.w,
                                      colorFilter: ColorFilter.mode(
                                          AppColors.primary4Colour, BlendMode.srcIn),
                                    ),
                                    SizedBox(width: 4.w),
                                    Text(
                                      AppTexts.view,
                                      style: AppTextStyles.nunito12w800.primary4,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),

                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      );
    },
  );
}