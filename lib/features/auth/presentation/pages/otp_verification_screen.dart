import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:therapist/core/common/app/cache_helper.dart';
import 'package:therapist/core/constants/media_constants.dart';
import 'package:therapist/core/extentions/context_extensions.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';
import 'package:therapist/features/auth/data/models/therapist_model.dart';
import 'package:therapist/features/home/presentation/pages/home.dart';

import '../../../../core/common/widgets/common_button.dart';
import '../../../../core/common/widgets/common_outline_button.dart';
import '../../../../core/common/widgets/full_screen_loader.dart';
import '../../../../core/constants/texts_constants.dart';
import '../../../../core/services/injection/injectiontion_container.dart';
import '../../../../core/styles/app_colors.dart';
import '../../../../core/styles/app_text_styles.dart';
import '../bloc/send_otp/send_otp_bloc.dart';
import '../bloc/verify_otp/verify_otp_bloc.dart';

class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen(
      {super.key,
      required this.countryCode,
      required this.mobile,
      required this.email});

  static const path = '/otp-screen';

  final String countryCode;

  final String mobile;

  final String email;

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final cacheHelper = sl<CacheHelper>();

  late Timer _timer;
  int _countdown = 59;
  bool _isResendEnabled = false;
  String _otp = "";

  late bool isEmail;

  @override
  void initState() {
    _startCountdown();

    if (widget.email.isNotEmpty) {
      isEmail = true;
    } else {
      isEmail = false;
    }

    super.initState();
  }

  void _startCountdown() {
    setState(() {
      _isResendEnabled = false;
      _countdown = 30;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_countdown == 0) {
        setState(() {
          _isResendEnabled = true;
        });
        _timer.cancel();
      } else {
        setState(() {
          _countdown--;
        });
      }
    });
  }

  void _resendOtp() {
    if (_isResendEnabled) {
      if (widget.email.isNotEmpty) {
        context.read<SendOtpBloc>().add(EmailSendOtpEvent(email: widget.email));
      } else {
        context.read<SendOtpBloc>().add(MobileSendOtpEvent(
              countryCode: widget.countryCode,
              mobile: widget.mobile,
            ));
      }

      _startCountdown();
    }
  }

  void _verifyOtp() {
    if (_otp.length == 6) {
      if (widget.email.isNotEmpty) {
        context
            .read<VerifyOtpBloc>()
            .add(EmailVerifyOtpEvent(email: widget.email, otp: _otp));
      } else {
        context.read<VerifyOtpBloc>().add(MobileVerifyOtpEvent(
            countryCode: widget.countryCode, mobile: widget.mobile, otp: _otp));
      }
    } else {
      // OTP is invalid, show an error message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid 6-digit OTP')),
      );
    }
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.whiteLightColour,
        title: Text(''),
      ),
      body: MultiBlocListener(
        listeners: [
          BlocListener<SendOtpBloc, SendOtpState>(
            listener: (context, state) {
              if (state is SendOtpLoading) {
                showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (_) => const FullScreenLoader(),
                );
              } else if (state is SendOtpError) {
                Navigator.of(context, rootNavigator: true).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.message)),
                );
              } else if (state is SendOtpSuccess) {
                Navigator.of(context, rootNavigator: true).pop();
              }
            },
          ),
          BlocListener<VerifyOtpBloc, VerifyOtpState>(
            listener: (context, state) {
              if (state is VerifyOtpLoading) {
                showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (_) => const FullScreenLoader(),
                );
              } else if (state is VerifyOtpError) {
                Navigator.of(context, rootNavigator: true).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.message)),
                );
                // showCustomModalBottomSheet(context);
              } else if (state is VerifyOtpSuccess) {
                FocusManager.instance.primaryFocus?.unfocus();
                Navigator.of(context, rootNavigator: true).pop();

                cacheHelper.cacheTherapistId(state.user.id);
                cacheHelper.cacheTherapist(TherapistModel.fromEntity(state.user));
                cacheHelper.cacheAccessToken(state.user.token);
                cacheHelper.cacheRefreshToken(state.user.refreshToken);

                context.go(HomeScreen.path);
              }
            },
          ),
        ],
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            // mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: 50.h,
              ),
              Text(
                "Enter the 6-digit code sent to you ",
                style: AppTextStyles.nunito20w600.primary7,
                textAlign: TextAlign.center,
              ),
              SizedBox(
                height: 5.h,
              ),
              Text(
                widget.email.isNotEmpty
                    ? widget.email
                    : "${widget.countryCode} ${widget.mobile}",
                style: AppTextStyles.nunito20w800.white10,
                textAlign: TextAlign.center,
              ),
              SizedBox(
                height: 30.h,
              ),
              PinCodeTextField(
                //controller: otpController.otp,
                // validator: (value) => Validate.validateEmptyText(value),
                textStyle: AppTextStyles.nunito16w600.primary9,
                appContext: context,
                length: 6,
                keyboardType: TextInputType.number,
                onCompleted: (pin) {
                  setState(() {
                    _otp = pin;
                  });
                  _verifyOtp();
                },
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                animationType: AnimationType.slide,
                autoFocus: true,
                enableActiveFill: true,
                pinTheme: PinTheme(
                  shape: PinCodeFieldShape.box,
                  // Changed to underline for more flexible customization
                  borderRadius: BorderRadius.circular(10.r),
                  // Adjusted border radius for rounding corners
                  fieldHeight: 46.h,
                  fieldWidth: 46.w,
                  selectedColor: AppColors.primary4Colour,
                  inactiveFillColor: AppColors.primary2Colour,
                  selectedFillColor: AppColors.primary2Colour,
                  activeFillColor: AppColors.primary2Colour,
                  activeColor: AppColors.primary4Colour,
                  inactiveColor: AppColors.primary2Colour,
                ),
              ),
              SizedBox(
                height: 40.h,
              ),
              CommonButton(
                buttonText: AppTexts.verify,
                onTap: () {
                  _verifyOtp();
                },
                textStyle: AppTextStyles.nunito14w800.white1,
                buttonWidth: context.width,
                backgroundColor: AppColors.primary5Colour,
              ),
              SizedBox(
                height: 20.h,
              ),
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Text(
                    //   "Resend OTP in ",
                    //   style: AppTextStyles.nunito16w400.white10,
                    //   textAlign: TextAlign.center,
                    // ),
                    // Text(
                    //   "00:54",
                    //   style: AppTextStyles.nunito16w400.primary9,
                    //   textAlign: TextAlign.center,
                    // ),

                    InkWell(
                      onTap: _isResendEnabled
                          ? _resendOtp
                          : null, // Disable click when countdown is running
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(8.w, 8.h, 8.w, 8.w),
                        child: Text(
                          textAlign: TextAlign.center,
                          _isResendEnabled
                              ? "Resend OTP"
                              : 'Resend OTP in in 00:${_countdown.toString().padLeft(2, '0')}',
                          style: AppTextStyles.nunito16w400.primary9,
                        ),
                      ),
                    )
                  ],
                ),
              ),
              // SizedBox(
              //   height: 5.h,
              // ),
              // Center(
              //   child: Text(
              //     "Resend OTP ",
              //     style: AppTextStyles.nunito16w600.white10,
              //     textAlign: TextAlign.center,
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}

void showCustomModalBottomSheet(BuildContext context) {
  showModalBottomSheet(
      isScrollControlled: true,
      showDragHandle: false,
      backgroundColor: Colors.white,
      context: context,
      builder: (BuildContext context) {
        return SizedBox(
          width: context.width,
          child: Wrap(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: () {
                        context.pop();
                      },
                      child: SvgPicture.asset(
                        AppMedia.crossDialog,
                        height: 30.h,
                      ),
                    ),
                    Center(
                      child: SvgPicture.asset(
                        AppMedia.alertIcon,
                        height: 155.h,
                      ),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    Text(
                      AppTexts.alertDialogOTPDesc,
                      style: AppTextStyles.nunito14w400.primary8,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    CommonOutLineButton(
                      buttonText: AppTexts.contactAdminSupport,
                      ontap: () {
                        context.pop();
                      },
                      textStyle: AppTextStyles.nunito14w800.primary5,
                      buttonWidth: context.width,
                      backgroundColor: AppColors.primary2Colour,
                      borderColor: AppColors.whiteDarkHoverColour,
                    ),
                  ],
                ),
              )
            ],
          ),
        );
      });
}
