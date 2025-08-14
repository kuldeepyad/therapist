import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:therapist/core/extentions/context_extensions.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';
import 'package:therapist/features/sessions/domain/entities/user_entity.dart';

import '../../../../core/constants/media_constants.dart';
import '../../../../core/constants/texts_constants.dart';
import '../../../../core/styles/app_colors.dart';
import '../../../../core/styles/app_text_styles.dart';
import '../pages/session_client_detail.dart';

class ClientListItem extends StatelessWidget {
  const ClientListItem({
    super.key,
    required this.client,
  });

  final UserEntity client;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.symmetric(vertical: 5.h),
      child: InkWell(
        onTap: (){
          context.push(SessionClientDetail.path,extra: client.id);
        },
        child: Container(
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
                  child: Center(child: Text(client.name.substring(0,1),style: AppTextStyles.nunito24w600.white10,)),


                ),

                Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 5.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(client.name,style: AppTextStyles.nunito18w800.black10,),
                      Text(
                        "${AppTexts.clientId} ${client.clientNo}",style: AppTextStyles.nunito10w400.white10,),
                    ],
                  ),
                ),

                Spacer(),

                SvgPicture.asset(AppMedia.icnArrowRight,height: 20.h,width: 20.w,)

              ],
            ),
          ),
        ),
      ),
    );
  }
}