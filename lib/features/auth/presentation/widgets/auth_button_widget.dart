// import 'package:flutter/gestures.dart';
// import 'package:flutter/material.dart';
// import 'dart:developer';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import 'package:meelo_dating_app/core/extentions/context_extensions.dart';
// import 'package:meelo_dating_app/core/extentions/text_style_extentions.dart';
// import 'package:meelo_dating_app/core/styles/app_text_styles.dart';
//
// import '../../../../core/styles/app_colors.dart';
//
// class AuthButtonWidget extends StatelessWidget {
//   const AuthButtonWidget({
//     super.key, this.onPressed, required this.text,
//   });
//
//   final void Function()? onPressed;
//   final String text;
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: context.width,
//       margin: EdgeInsets.symmetric(horizontal: 25.w),
//       decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(50.r),
//           gradient: const LinearGradient(
//             colors: [
//
//               AppColors.primaryColour,
//               AppColors.primaryLightColour,
//             ],
//             begin: Alignment.centerLeft,
//             end: Alignment.centerRight,
//           )),
//       child: ElevatedButton(
//           onPressed: onPressed,
//           style: ElevatedButton.styleFrom(
//               surfaceTintColor: AppColors.transparentColour,
//               backgroundColor: AppColors.transparentColour,
//               foregroundColor: AppColors.transparentColour,
//               shadowColor: AppColors.transparentColour,
//               padding: EdgeInsets.symmetric(
//                   vertical: 16.h, horizontal: 30.w)),
//           child: Text(
//             text.toUpperCase(),
//             style: AppTextStyles.montserrat16w600.white,
//           )),
//     );
//   }
// }