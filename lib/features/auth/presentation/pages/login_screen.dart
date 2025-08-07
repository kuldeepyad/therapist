import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:therapist/core/common/widgets/full_screen_loader.dart';
import 'package:therapist/core/constants/texts_constants.dart';
import 'package:therapist/core/extentions/context_extensions.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';
import 'package:therapist/features/auth/presentation/bloc/sign_in/sign_in_bloc.dart';
import 'package:therapist/features/auth/presentation/pages/email_login_screen.dart';

import '../../../../core/constants/media_constants.dart';
import '../../../../core/styles/app_colors.dart';
import '../../../../core/styles/app_text_styles.dart';
import 'otp_verification_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  static const path = '/login';

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  String countryCode = '+91';
  final TextEditingController mobileController = TextEditingController();

  bool _isTermsChecked = true;

  final Map<String, int> countryPhoneLength = {
    '+91': 10, // India
    '+1': 10, // USA
    '+44': 10, // UK
    '+61': 9, // Australia
    '+49': 11, // Germany
    '+81': 10, // Japan
    '+33': 9, // France
    '+55': 11, // Brazil
    '+34': 9, // Spain
    '+39': 10, // Italy
    '+7': 10, // Russia
    '+27': 10, // South Africa
    '+971': 9, // UAE
    // Add more countries as needed
  };

  void onLogin() {
    final mobile = mobileController.text.trim();

    BlocProvider.of<SignInBloc>(context)
        .add(MobileSignInEvent(countryCode: countryCode, mobile: mobile));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocListener<SignInBloc, SignInState>(
          listener: (context, state) {
            if (state is SignInLoading) {
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (_) => const FullScreenLoader(),
              );
            } else if (state is SignInError) {
              Navigator.of(context, rootNavigator: true).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            } else if (state is SignInSuccess) {
              FocusManager.instance.primaryFocus?.unfocus();
              Navigator.of(context, rootNavigator: true).pop();
              context.push(
                OtpVerificationScreen.path,
                extra: {
                  'countryCode': countryCode,
                  'mobile': mobileController.text.toString(),
                },
              );
            }
          },
          child: SingleChildScrollView(
            child: Container(
              width: context.width,
              height: context.height,
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Images and Text.
                  SizedBox(height: 20.h),
                  SvgPicture.asset(
                    AppMedia.bookSession1,
                    height: 255.h,
                  ),
                  Center(
                    child: Text(
                      AppTexts.welcomeToSageTurtle,
                      style: AppTextStyles.nunito24w800.primary9,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Center(
                    child: Text(
                      AppTexts.loginPageSubTitle,
                      style: AppTextStyles.nunito16w600.white10,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Text(
                    AppTexts.therapistLogin,
                    style: AppTextStyles.nunito24w600.black10,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 20.h),
                  Text(
                    AppTexts.enterMobileNumber,
                    style: AppTextStyles.nunito20w800.primary10,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 20.h),

                  /// Input Fields
                  Form(
                    key: _formKey,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: () {
                            showCountryPicker(
                              context: context,
                              onSelect: (Country country) {
                                setState(() {
                                  countryCode =
                                      '+${country.phoneCode}'; // Update country code dynamically
                                });
                              },
                            );
                          },
                          child: Container(
                            padding: EdgeInsets.fromLTRB(10.w, 12.h, 5.w, 12.h),
                            decoration: BoxDecoration(
                              color: AppColors.primary1Colour,
                              borderRadius: BorderRadius.circular(10.r),
                              border: Border.all(
                                color: AppColors.primary4Colour,
                                width: 0.8.w,
                              ),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  countryCode, // Display dynamic country code
                                  style: AppTextStyles.nunito16w600.primary9,
                                ),
                                Icon(Icons.arrow_drop_down,
                                    color: AppColors.primary9Colour),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: 16.w),
                        Expanded(
                          flex: 3,
                          child: TextFormField(
                            controller: mobileController,
                            decoration: InputDecoration(
                              contentPadding:
                                  EdgeInsets.fromLTRB(16.w, 15.h, 16.w, 15.h),
                              filled: true,
                              fillColor: AppColors.primary1Colour,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10.r),
                                borderSide: BorderSide(
                                  color: AppColors.primary4Colour,
                                  width: 0.8.w,
                                ),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10.r),
                                borderSide: BorderSide(
                                  color: AppColors.errorColour,
                                  width: 0.8.w,
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10.r),
                                borderSide: BorderSide(
                                  color: AppColors.primary4Colour,
                                  width: 0.8.w,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10.r),
                                borderSide: BorderSide(
                                  color: AppColors.primary4Colour,
                                  width: 1.2.w,
                                ),
                              ),
                              hintText: AppTexts.zeros,
                              hintStyle: AppTextStyles.nunito16w600.white6,
                            ),
                            style: AppTextStyles.nunito16w600.primary9,
                            keyboardType: TextInputType.phone,

                            // Limit the length based on the selected country code
                            maxLength: countryPhoneLength[countryCode],
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your phone number';
                              }

                              // Check if country code exists in map and validate phone number length
                              if (countryPhoneLength.containsKey(countryCode)) {
                                int expectedLength =
                                    countryPhoneLength[countryCode]!;
                                if (value.length != expectedLength) {
                                  return 'Phone number must be $expectedLength digits for $countryCode';
                                }
                              } else {
                                return 'Country code not supported for validation';
                              }

                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                  ),

                  /// Terms and Condition
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Checkbox(
                        value: _isTermsChecked,
                        onChanged: (newValue) {
                          setState(() {
                            _isTermsChecked = newValue!;
                          });
                        },
                      ),
                      Flexible(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: AppTexts.iAgreeToTurtle,
                                    style: AppTextStyles.nunito10w600.primary8,
                                  ),
                                  TextSpan(
                                    text: AppTexts.termsCondition,
                                    style: AppTextStyles.nunito10w600.info,
                                  ),
                                ],
                              ),
                            ),
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: AppTexts.andAcknowledgeThe,
                                    style: AppTextStyles.nunito10w600.primary8,
                                  ),
                                  TextSpan(
                                    text: AppTexts.privacyPolicy,
                                    style: AppTextStyles.nunito10w600.info,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),

                  SizedBox(height: 10.h),

                  /// Button
                  SizedBox(
                    width: context.width,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(100.r),
                        ),
                        backgroundColor: AppColors.primary5Colour,
                        padding: EdgeInsets.fromLTRB(15.w, 15.h, 15.w, 15.h),
                      ),
                      onPressed: () {
                        if (_formKey.currentState?.validate() ?? false) {
                          // context.push(OtpVerificationScreen.path);
                          onLogin();
                        }
                      },
                      child: Text(
                        AppTexts.continue_,
                        style: AppTextStyles.nunito18w600.white1,
                      ),
                    ),
                  ),

                  SizedBox(height: 20.h),
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Expanded(
                        child: Container(
                          height: 1.h,
                          width: context.width,
                          color: AppColors.whiteDarkerColour,
                        ),
                      ),
                      SizedBox(width: 5.w),
                      Text(
                        "Or",
                        style: AppTextStyles.nunito16w400.white10,
                      ),
                      SizedBox(width: 5.w),
                      Expanded(
                        child: Container(
                          height: 1.h,
                          width: context.width,
                          color: AppColors.whiteDarkerColour,
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: 20.h),

                  /// Email Sign InButton
                  SizedBox(
                    width: context.width,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(100.r),
                        ),
                        side: BorderSide(
                            color: AppColors.primary5Colour, width: 1.w),
                        padding: EdgeInsets.fromLTRB(15.w, 15.h, 15.w, 15.h),
                      ),
                      onPressed: () {
                        context.push(EmailLoginScreen.path);
                      },
                      child: Text(
                        AppTexts.continueWithEmail,
                        style: AppTextStyles.nunito18w600.primary5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
