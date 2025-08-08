// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:therapist/core/extentions/text_style_extentions.dart';
//
// import '../../../../core/constants/media_constants.dart';
// import '../../../../core/constants/texts_constants.dart';
// import '../../../../core/styles/app_text_styles.dart';
//
// class BillingHistoryItem extends StatelessWidget {
//   const BillingHistoryItem({
//     super.key,
//   });
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Padding(
//           padding: EdgeInsets.symmetric(vertical: 10.h),
//           child: Row(
//             children: [
//               ClipRRect(
//                 borderRadius:
//                 BorderRadius.circular(20.r),
//                 child: Image.asset(
//                   AppMedia.profilePictureImage,
//                   height: 32.h,
//                   width: 32.w,
//                 ),
//               ),
//               SizedBox(width: 10.w),
//               Column(
//                 crossAxisAlignment:
//                 CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     AppTexts.clientName,
//                     style: AppTextStyles
//                         .nunito12w600.white10,
//                   ),
//                   SizedBox(height: 2.h),
//                   Text(
//                     AppTexts.today,
//                     style: AppTextStyles
//                         .nunito12w400.white10,
//                   )
//                 ],
//               ),
//               Spacer(),
//               Column(
//                 crossAxisAlignment:
//                 CrossAxisAlignment.end,
//                 children: [
//                   Row(
//                     children: [
//                       Text(
//                         "-5000",
//                         style: AppTextStyles
//                             .nunito12w400.error,
//                       ),
//                       SizedBox(width: 10.w),
//                       SvgPicture.asset(AppMedia.icnArrowRight,height: 15.h,width: 15.w,),
//                     ],
//                   ),
//                   SizedBox(height: 2.h),
//                   Row(
//                     children: [
//                       Text(
//                         AppTexts.filterPayStatusPending,
//                         style: AppTextStyles
//                             .nunito12w400.error,
//                       ),
//                       SizedBox(width: 5.w),
//                       SvgPicture.asset(AppMedia.icnWarning,height: 15.h,width: 15.w,),
//
//                     ],
//                   ),
//
//                 ],
//               )
//             ],
//           ),
//         ),
//         Divider(),
//       ],
//     );
//   }
// }






import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart'; // Import for date formatting
import 'package:therapist/core/extentions/text_style_extentions.dart';
import 'package:therapist/features/insights/domain/entities/transaction_entity.dart';

import '../../../../core/constants/media_constants.dart';
import '../../../../core/styles/app_colors.dart'; // Assuming you have success/warning colors here
import '../../../../core/styles/app_text_styles.dart';

class BillingHistoryItem extends StatelessWidget {
  const BillingHistoryItem({
    super.key,
    required this.transactionEntity,
  });

  final TransactionEntity transactionEntity;

  // Helper to format the amount and sign based on direction
  String get _formattedAmount {
    final sign =
    transactionEntity.direction == TransactionDirection.credit ? '+' : '-';
    // Using a non-breaking space for currency symbol if needed, e.g., '₹\u{00A0}'
    return '$sign₹${transactionEntity.amount.toStringAsFixed(0)}';
  }

  // Helper to determine the color for the amount
  Color get _amountColor {
    return transactionEntity.direction == TransactionDirection.credit
        ? AppColors.successColour // Assuming a green color like Color(0xFF28A745)
        : AppColors.errorColour; // The existing red color
  }

  // Helper to format the date
  String get _formattedDate {
    // You can customize this format as you like
    return DateFormat('MMMM d, yyyy').format(transactionEntity.date);
  }

  // Helper to get the status text, capitalized
  String get _statusText {
    // Converts "captured" -> "Captured"
    final statusName = transactionEntity.status.name;
    return statusName[0].toUpperCase() + statusName.substring(1);
  }

  // Helper to get the status color
  Color get _statusColor {
    switch (transactionEntity.status) {
      case TransactionStatus.captured:
        return AppColors.successColour; // Green
      case TransactionStatus.pending:
        return AppColors.warningColour; // Assuming an orange/yellow color
      case TransactionStatus.failed:
        return AppColors.errorColour; // Red
      default:
        return AppColors.whiteDarkerColour; // A neutral color
    }
  }

  // Helper to get the status icon
  Widget? get _statusIcon {
    switch (transactionEntity.status) {
      case TransactionStatus.pending:
      case TransactionStatus.failed:
        return SvgPicture.asset(
          AppMedia.icnWarning, // Warning icon for pending/failed
          height: 15.h,
          width: 15.w,
          colorFilter: ColorFilter.mode(_statusColor, BlendMode.srcIn),
        );
      case TransactionStatus.captured:
        return Icon(Icons.check_circle_outline,size: 15.r,color: _statusColor,);
      default:
        return null; // No icon for other statuses
    }
  }

  @override
  Widget build(BuildContext context) {
    final icon = _statusIcon; // Get the icon once

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // --- Profile Picture ---
              // TODO: Replace with dynamic image from user/therapist entity if available
              ClipRRect(
                borderRadius: BorderRadius.circular(20.r),
                // Example of using CachedNetworkImage if you have a URL
                // child: CachedNetworkImage(
                //   imageUrl: transactionEntity.profilePictureUrl ?? '', // Assuming this field exists
                //   placeholder: (context, url) => const CircularProgressIndicator(),
                //   errorWidget: (context, url, error) => Image.asset(AppMedia.profilePictureImage),
                //   height: 32.h,
                //   width: 32.w,
                //   fit: BoxFit.cover,
                // ),
                child: Image.asset(
                  AppMedia.profilePictureImage, // Fallback static image
                  height: 32.h,
                  width: 32.w,
                ),
              ),
              SizedBox(width: 10.w),

              // --- Name and Date ---
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    transactionEntity.name, // Dynamic Name
                    style: AppTextStyles.nunito12w600.white10,
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    _formattedDate, // Dynamic and Formatted Date
                    style: AppTextStyles.nunito12w400.white10,
                  )
                ],
              ),
              const Spacer(),

              // --- Amount and Status ---
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    children: [
                      Text(
                        _formattedAmount, // Dynamic Amount with sign
                        style:
                        AppTextStyles.nunito12w400.copyWith(color: _amountColor),
                      ),
                      SizedBox(width: 10.w),
                      SvgPicture.asset(
                        AppMedia.icnArrowRight,
                        height: 15.h,
                        width: 15.w,
                      ),
                    ],
                  ),
                  SizedBox(height: 2.h),
                  Row(
                    children: [
                      Text(
                        _statusText, // Dynamic Status
                        style:
                        AppTextStyles.nunito12w400.copyWith(color:_statusColor),
                      ),
                      if (icon != null) ...[
                        SizedBox(width: 5.w),
                        icon, // Dynamic Icon
                      ],
                    ],
                  ),
                ],
              )
            ],
          ),
        ),
        const Divider(),
      ],
    );
  }
}
