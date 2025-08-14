

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:therapist/core/extentions/context_extensions.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';
import 'package:therapist/core/styles/app_text_styles.dart';

import '../../../../core/common/app/cache_helper.dart';
import '../../../../core/constants/texts_constants.dart';
import '../../../../core/services/injection/injectiontion_container.dart';
import '../../../../core/styles/app_colors.dart';
import '../../../auth/data/models/therapist_model.dart';

class ConsultationPricingScreen extends StatefulWidget {
  const ConsultationPricingScreen({super.key});

  static const path = '/consultation_pricing';

  @override
  State<ConsultationPricingScreen> createState() =>
      _ConsultationPricingScreenState();
}

class _ConsultationPricingScreenState extends State<ConsultationPricingScreen> {
  final cacheHelper = sl<CacheHelper>();
  // We will hold the therapist model in the state.
  TherapistModel? therapistModel;

  @override
  void initState() {
    super.initState();
    // Load the therapist model directly from the cache.
    therapistModel = cacheHelper.getTherapist();
  }

  @override
  Widget build(BuildContext context) {
    // Extract the pricing object. If the therapistModel is null,
    // we'll have a fallback state.
    final pricing = therapistModel?.sessionPricing;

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
              // Check if pricing data is available.
              if (pricing != null)
                Column(
                  children: [
                    // --- In-Person Pricing Card ---
                    _buildPricingCard(
                      title: "In-Person",
                      rows: {
                        "30 Mins": pricing.inPerson.priceFor30Min,
                        "50 Mins": pricing.inPerson.priceFor50Min,
                        "60 Mins": pricing.inPerson.priceFor60Min,
                      },
                    ),
                    // --- Online Pricing Card ---
                    _buildPricingCard(
                      title: "Online",
                      rows: {
                        "30 Mins": pricing.online.priceFor30Min,
                        "50 Mins": pricing.online.priceFor50Min,
                        "60 Mins": pricing.online.priceFor60Min,
                      },
                    ),
                    // --- Chat Pricing Card ---
                    _buildPricingCard(
                      title: "Chats",
                      rows: {
                        "Per-Min": pricing.chat.perMin,
                      },
                    ),
                  ],
                )
              else
              // Fallback UI if therapist data couldn't be loaded from cache.
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(32.0),
                    child: Text(
                      'Could not load pricing details. Please try logging in again.',
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  /// Helper widget to build a reusable pricing card, avoiding code duplication.
  Widget _buildPricingCard(
      {required String title, required Map<String, double> rows}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: Container(
        width: context.width,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(color: AppColors.whiteDarkColour, width: 0.5.w),
          color: AppColors.primary1Colour,
        ),
        child: Padding(
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTextStyles.nunito16w800.black10,
              ),
              // Use map entry to build rows dynamically from the provided map.
              ...rows.entries.map((entry) => Padding(
                padding: EdgeInsets.symmetric(vertical: 10.h),
                child: Row(
                  children: [
                    Text(
                      entry.key, // e.g., "30 Mins"
                      style: AppTextStyles.nunito14w400.black10,
                    ),
                    const Spacer(),
                    Text(
                      "\u20B9 ${entry.value.toStringAsFixed(0)}", // e.g., "₹ 1000"
                      style: AppTextStyles.nunito14w400.black10,
                    ),
                  ],
                ),
              )),
            ],
          ),
        ),
      ),
    );
  }
}