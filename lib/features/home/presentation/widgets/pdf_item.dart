import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';

import '../../../../core/constants/media_constants.dart';
import '../../../../core/styles/app_text_styles.dart';
class PDFListItem extends StatelessWidget {
  const PDFListItem({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: 16.w,vertical: 16.h),
      child: Row(
        children: [
          Image.asset(AppMedia.imgPdfImage,height: 28.h,width: 28.w,),

          SizedBox(width: 12.w,),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("File Title.pdf",style: AppTextStyles.nunito14w400.primary9,),
              Text("313 KB . 31 Aug, 2022  ",style: AppTextStyles.nunito12w400.white8,),
            ],
          ),

          Spacer(),
          Row(
            children: [
              SvgPicture.asset(AppMedia.icnDownload,height: 13.5.h,width: 13.5.w,),
              SizedBox(width: 8.w,),
              SvgPicture.asset(AppMedia.icnTrash1,height: 13.5.h,width: 13.5.w,),
            ],
          )
        ],
      ),
    );
  }
}