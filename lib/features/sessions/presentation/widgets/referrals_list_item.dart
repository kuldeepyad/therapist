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
import '../../domain/entities/refer_entity.dart';
import '../pages/session_client_detail.dart';

class ReferralsListItem extends StatelessWidget {
  const ReferralsListItem({
    super.key,
    required this.refer,
  });

  final ReferEntity refer;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.symmetric(vertical: 5.h),


      child: InkWell(
        onTap: (){
          context.push(SessionClientDetail.path,extra: refer.id);
        },
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(6.r,),
                border: Border.all(
                  color:AppColors.whiteDarkHoverColour, // Replace Colors.blue with your desired color
                  width: 1.w,        // Optional: Adjust the border width
                ),
              ),
              width:context.width,
              child:
              Padding(
                padding:  EdgeInsets.symmetric(horizontal: 10.w,vertical: 15.h),
                child: Row(
                  children: [

                    Container(
                      width: 41.w,
                      height: 41.h,
                      decoration: BoxDecoration(color: AppColors.primary2Colour,borderRadius: BorderRadius.circular(50.r)),
                      child: Center(child: Text(refer.name.substring(0,1),style: AppTextStyles.nunito24w600.white10,)),
                    ),

                    Padding(
                      padding:  EdgeInsets.symmetric(horizontal: 5.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(refer.name,style: AppTextStyles.nunito18w800.black10,),
                          Text("${AppTexts.clientId}-${refer.id}",style: AppTextStyles.nunito10w400.white10,),
                        ],
                      ),
                    ),

                    Spacer(),

                    SvgPicture.asset(AppMedia.icnArrowRight,height: 20.h,width: 20.w,)

                  ],
                ),
              ),
            ),

            Positioned(
              left: 15.r,
              top: -1.r,

              child: Container(
                color: AppColors.whiteLightColour,
                child: Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 5.w,),
                  child: Center(child: Text("${AppTexts.referralTo} ${refer.referredTo[0].name}",style: AppTextStyles.nunito10w400.white9)),
                ),
              ),
            ),

          ],
        ),
      )
    );
  }
}