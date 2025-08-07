import 'package:therapist/core/constants/texts_constants.dart';
import 'package:therapist/core/extentions/context_extensions.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';
import 'package:therapist/features/auth/presentation/bloc/sign_in/sign_in_bloc.dart';
import 'package:therapist/features/auth/presentation/pages/otp_verification_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/common/widgets/full_screen_loader.dart';
import '../../../../core/styles/app_colors.dart';
import '../../../../core/styles/app_text_styles.dart';

class EmailLoginScreen extends StatefulWidget {
  const EmailLoginScreen({super.key});

  static const path = '/email-login';

  @override
  _EmailLoginScreenState createState() => _EmailLoginScreenState();
}

class _EmailLoginScreenState extends State<EmailLoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();

  void onLogin() {
    final email = emailController.text.trim();
    BlocProvider.of<SignInBloc>(context).add(EmailSignInEvent(email: email));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.whiteLightColour,
        leading: InkWell(
          onTap: () {
            context.pop();
          },
          child: Container(
            height: 26.h,
            width: 26.w,
            margin: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
            decoration: BoxDecoration(
              color: AppColors.primary2Colour,
              borderRadius: BorderRadius.circular(50.r),
            ),
            child: Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 16.r,
            ),
          ),
        ),
      ),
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
                  'email': emailController.text.toString(),
                },
              );
            }
          },
          child: Container(
            width: context.width,
            height: context.height,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20.h),
                Text(
                  AppTexts.enterYourEmail,
                  style: AppTextStyles.nunito20w800.primary10,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 20.h),
                Form(
                  key: _formKey,
                  child: TextFormField(
                    controller: emailController,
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
                      hintText: AppTexts.email,
                      hintStyle: AppTextStyles.nunito16w600.white6,
                    ),
                    style: AppTextStyles.nunito16w600.primary9,
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return AppTexts.pleaseEnterValidEmail;
                      }

                      // Regular expression for email validation
                      final emailRegex = RegExp(
                          r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$");
                      if (!emailRegex.hasMatch(value)) {
                        return AppTexts.pleaseEnterValidEmail;
                      }

                      return null;
                    },
                  ),
                ),
                SizedBox(height: 30.h),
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
