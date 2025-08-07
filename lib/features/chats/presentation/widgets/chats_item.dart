import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';

import '../../../../core/constants/media_constants.dart';
import '../../../../core/styles/app_text_styles.dart';

class ChatItem extends StatelessWidget {
  const ChatItem({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){

      },
      child: Column(
        children: [
          SizedBox(
            height: 12.h,
          ),
          Row(
            children: [
              /// Profile Image
              ClipRRect(
                borderRadius: BorderRadius.circular(60.r),
                child: CachedNetworkImage(
                  imageUrl: "${AppMedia.profileUrl}therapist.profileImage",
                  fit: BoxFit.cover,
                  height: 52.h,
                  width: 52.w,
                  placeholder: (context, url) => const Center(
                    child: CircularProgressIndicator(),
                  ),
                  errorWidget: (context, url, error) => Image.asset(
                    AppMedia.profilePictureImage,
                  ),
                ),
              ),

              SizedBox(
                width: 11.w,
              ),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// chat Name & time
                    Row(
                      children: [
                        Expanded(
                            child: Text(
                              "Chat Name",
                              style: AppTextStyles.nunito14w600.white10,
                            )),
                        Expanded(
                            child: Text(
                              "12:30 AM",
                              style: AppTextStyles.nunito10w600.white10,
                              textAlign: TextAlign.right,
                            )),
                      ],
                    ),

                    /// Chat preview
                    Text(
                      "chat Preview",
                      style: AppTextStyles.nunito12w400.black10,
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(
            height: 8.h,
          ),
          Divider(
            height: 0.5.h,
          )
        ],
      ),
    );
  }
}