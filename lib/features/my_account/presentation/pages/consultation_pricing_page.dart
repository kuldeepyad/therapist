import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:therapist/core/extentions/context_extensions.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';
import 'package:therapist/core/styles/app_text_styles.dart';
import 'package:therapist/features/my_account/presentation/manager/consultancy_bloc/consultant_pricing_bloc.dart';

import '../../../../core/common/app/cache_helper.dart';
import '../../../../core/common/widgets/shimmer_effect.dart';
import '../../../../core/constants/texts_constants.dart';
import '../../../../core/services/injection/injectiontion_container.dart';
import '../../../../core/styles/app_colors.dart';
import '../manager/consultancy_bloc/consultant_pricing_event.dart';
import '../manager/consultancy_bloc/consultant_pricing_state.dart';

class ConsultationPricingScreen extends StatefulWidget {
  const ConsultationPricingScreen({super.key});

  static const path = '/consultation_pricing';

  @override
  State<ConsultationPricingScreen> createState() =>
      _ConsultationPricingScreenState();
}

class _ConsultationPricingScreenState extends State<ConsultationPricingScreen> {

  final cacheHelper = sl<CacheHelper>();
  late final String? userId;
  late final String? accessToken;


  @override
  void initState() {

    accessToken = cacheHelper.getAccessToken();
    userId = cacheHelper.getTherapistId();
    super.initState();

    context.read<ConsultantPricingBloc>().add(PricingEvent(token: accessToken.toString(), id: userId.toString()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.whiteLightColour,
          title: Text(
            AppTexts.consultationPricingPageTitle,
            style: AppTextStyles.nunito16w800.black10,
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              children: [

                /// Consultation Pricing card
                BlocBuilder<ConsultantPricingBloc, ConsultantPricingState>(
                  builder: (context, state) {
                    if (state is ConsultantPricingLoading) {
                      return ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            scrollDirection: Axis.vertical,
                            itemCount: 5,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: EdgeInsets.symmetric(vertical: 10.h),
                                child: Container(
                                  width: context.width,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10.r),
                                      border: Border.all(color: AppColors.whiteDarkColour, width: 0.5.w),
                                      color: AppColors.whiteNormalColour),
                                  child: Padding(
                                    padding: EdgeInsets.all(16.r),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        ShimmerEffect(width: 100.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),

                                        Padding(
                                          padding: EdgeInsets.symmetric(vertical: 10.h),
                                          child: Row(
                                            children: [
                                              ShimmerEffect(width: 50.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
                                              Spacer(),
                                              ShimmerEffect(width: 60.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: EdgeInsets.symmetric(vertical: 10.h),
                                          child: Row(
                                            children: [
                                              ShimmerEffect(width: 50.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
                                              Spacer(),
                                              ShimmerEffect(width: 60.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: EdgeInsets.symmetric(vertical: 10.h),
                                          child: Row(
                                            children: [
                                              ShimmerEffect(width: 50.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
                                              Spacer(),
                                              ShimmerEffect(width: 60.w,height: 10.h,color: AppColors.whiteDarkActiveColour,radius: 10.r,),
                                            ],
                                          ),
                                        ),


                                      ],
                                    ),
                                  ),
                                ),
                              );
                            });


                         // Or a loading indicator if desired.
                    } else if (state is ConsultantPricingError) {
                      return const Center(
                          child: Text('Failed to load Profile Details'));
                    } else if (state is ConsultantPricingSuccess) {
                      final pricing = state.pricingEntity;
                      return  Column(
                        children: [
                          /// inPerson
                          Padding(
                            padding: EdgeInsets.symmetric(vertical: 10.h),
                            child: Container(
                              width: context.width,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10.r),
                                  border: Border.all(color: AppColors.whiteDarkColour, width: 0.5.w),
                                  color: AppColors.primary1Colour),
                              child: Padding(
                                padding: EdgeInsets.all(16.r),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "In-Person",
                                      style: AppTextStyles.nunito16w800.black10,
                                    ),

                                    Padding(
                                      padding: EdgeInsets.symmetric(vertical: 10.h),
                                      child: Row(
                                        children: [
                                          Text(
                                            "30 Mins",
                                            style: AppTextStyles.nunito14w400.black10,
                                          ),
                                          Spacer(),
                                          Text(
                                            "\u20B9 ${pricing.inPerson["30"].toString()}",
                                            style: AppTextStyles.nunito14w400.black10,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.symmetric(vertical: 10.h),
                                      child: Row(
                                        children: [
                                          Text(
                                            "50 Mins",
                                            style: AppTextStyles.nunito14w400.black10,
                                          ),
                                          Spacer(),
                                          Text(
                                            "\u20B9 ${pricing.inPerson["50"].toString()}",
                                            style: AppTextStyles.nunito14w400.black10,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.symmetric(vertical: 10.h),
                                      child: Row(
                                        children: [
                                          Text(
                                            "60 Mins",
                                            style: AppTextStyles.nunito14w400.black10,
                                          ),
                                          Spacer(),
                                          Text(
                                            "\u20B9 ${pricing.inPerson["60"].toString()}",
                                            style: AppTextStyles.nunito14w400.black10,
                                          ),
                                        ],
                                      ),
                                    ),


                                  ],
                                ),
                              ),
                            ),
                          ),
                          /// Audio
                          Padding(
                            padding: EdgeInsets.symmetric(vertical: 10.h),
                            child: Container(
                              width: context.width,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10.r),
                                  border: Border.all(color: AppColors.whiteDarkColour, width: 0.5.w),
                                  color: AppColors.primary1Colour),
                              child: Padding(
                                padding: EdgeInsets.all(16.r),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Audio",
                                      style: AppTextStyles.nunito16w800.black10,
                                    ),

                                    Padding(
                                      padding: EdgeInsets.symmetric(vertical: 10.h),
                                      child: Row(
                                        children: [
                                          Text(
                                            "30 Mins",
                                            style: AppTextStyles.nunito14w400.black10,
                                          ),
                                          Spacer(),
                                          Text(
                                            "\u20B9 ${pricing.audio["30"].toString()}",
                                            style: AppTextStyles.nunito14w400.black10,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.symmetric(vertical: 10.h),
                                      child: Row(
                                        children: [
                                          Text(
                                            "50 Mins",
                                            style: AppTextStyles.nunito14w400.black10,
                                          ),
                                          Spacer(),
                                          Text(
                                            "\u20B9 ${pricing.audio["50"].toString()}",
                                            style: AppTextStyles.nunito14w400.black10,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.symmetric(vertical: 10.h),
                                      child: Row(
                                        children: [
                                          Text(
                                            "60 Mins",
                                            style: AppTextStyles.nunito14w400.black10,
                                          ),
                                          Spacer(),
                                          Text(
                                            "\u20B9 ${pricing.audio["60"].toString()}",
                                            style: AppTextStyles.nunito14w400.black10,
                                          ),
                                        ],
                                      ),
                                    ),


                                  ],
                                ),
                              ),
                            ),
                          ),
                          /// video
                          Padding(
                            padding: EdgeInsets.symmetric(vertical: 10.h),
                            child: Container(
                              width: context.width,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10.r),
                                  border: Border.all(color: AppColors.whiteDarkColour, width: 0.5.w),
                                  color: AppColors.primary1Colour),
                              child: Padding(
                                padding: EdgeInsets.all(16.r),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Video",
                                      style: AppTextStyles.nunito16w800.black10,
                                    ),

                                    Padding(
                                      padding: EdgeInsets.symmetric(vertical: 10.h),
                                      child: Row(
                                        children: [
                                          Text(
                                            "30 Mins",
                                            style: AppTextStyles.nunito14w400.black10,
                                          ),
                                          Spacer(),
                                          Text(
                                            "\u20B9 ${pricing.video["30"].toString()}",
                                            style: AppTextStyles.nunito14w400.black10,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.symmetric(vertical: 10.h),
                                      child: Row(
                                        children: [
                                          Text(
                                            "50 Mins",
                                            style: AppTextStyles.nunito14w400.black10,
                                          ),
                                          Spacer(),
                                          Text(
                                            "\u20B9 ${pricing.video["50"].toString()}",
                                            style: AppTextStyles.nunito14w400.black10,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.symmetric(vertical: 10.h),
                                      child: Row(
                                        children: [
                                          Text(
                                            "60 Mins",
                                            style: AppTextStyles.nunito14w400.black10,
                                          ),
                                          Spacer(),
                                          Text(
                                            "\u20B9 ${pricing.video["60"].toString()}",
                                            style: AppTextStyles.nunito14w400.black10,
                                          ),
                                        ],
                                      ),
                                    ),


                                  ],
                                ),
                              ),
                            ),
                          ),
                          /// chats
                          Padding(
                            padding: EdgeInsets.symmetric(vertical: 10.h),
                            child: Container(
                              width: context.width,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10.r),
                                  border: Border.all(color: AppColors.whiteDarkColour, width: 0.5.w),
                                  color: AppColors.primary1Colour),
                              child: Padding(
                                padding: EdgeInsets.all(16.r),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Chats",
                                      style: AppTextStyles.nunito16w800.black10,
                                    ),

                                    Padding(
                                      padding: EdgeInsets.symmetric(vertical: 10.h),
                                      child: Row(
                                        children: [
                                          Text(
                                            "Per- Min",
                                            style: AppTextStyles.nunito14w400.black10,
                                          ),
                                          Spacer(),
                                          Text(
                                            "\u20B9 ${pricing.chat["per_min"].toString()}",
                                            style: AppTextStyles.nunito14w400.black10,
                                          ),
                                        ],
                                      ),
                                    ),



                                  ],
                                ),
                              ),
                            ),
                          ),
                          /// preconsultation
                          Padding(
                            padding: EdgeInsets.symmetric(vertical: 10.h),
                            child: Container(
                              width: context.width,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10.r),
                                  border: Border.all(color: AppColors.whiteDarkColour, width: 0.5.w),
                                  color: AppColors.primary1Colour),
                              child: Padding(
                                padding: EdgeInsets.all(16.r),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Pre-consultation",
                                      style: AppTextStyles.nunito16w800.black10,
                                    ),

                                    Padding(
                                      padding: EdgeInsets.symmetric(vertical: 10.h),
                                      child: Row(
                                        children: [
                                          Text(
                                            "30 Mins",
                                            style: AppTextStyles.nunito14w400.black10,
                                          ),
                                          Spacer(),
                                          Text(
                                            "\u20B9 ${pricing.preConsultation["30"].toString()}",
                                            style: AppTextStyles.nunito14w400.black10,
                                          ),
                                        ],
                                      ),
                                    ),



                                  ],
                                ),
                              ),
                            ),
                          ),

                        ],
                      ) ;

                    } else {
                      return const SizedBox.shrink();
                    }
                  },
                ),
              ],
            ),
          ),
        ));
  }
}
