import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:therapist/core/common/app/cache_helper.dart';
import 'package:therapist/core/constants/media_constants.dart';
import 'package:therapist/features/auth/data/models/therapist_model.dart';
import 'package:therapist/features/auth/presentation/bloc/token/token_bloc.dart';
import 'package:therapist/features/auth/presentation/pages/login_screen.dart';
import 'package:therapist/features/auth/presentation/pages/welcome_screen.dart';
import 'package:therapist/features/home/presentation/pages/home.dart';
import 'package:therapist/features/my_account/presentation/manager/account_bloc.dart';

import '../../../../core/services/injection/injectiontion_container.dart';


class SplashScreenProvider extends StatelessWidget {
  const SplashScreenProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // For resending OTP
        BlocProvider(create: (context) => sl<TokenBloc>()),
        // For verifying OTP
        BlocProvider(create: (context) => sl<AccountBloc>()),
      ],
      child: SplashScreen(),
    );
  }
}


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final cacheHelper = sl<CacheHelper>();

  void _checkAuthentication() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final refreshToken = cacheHelper.getRefreshToken();

      if (refreshToken == null) {

        await Future.delayed(const Duration(milliseconds: 2500));
        if (!mounted) return;

        if (cacheHelper.isFirstTime()) {
          context.go(WelcomeScreen.path);
        } else {
          context.go(LoginScreen.path);
        }
      } else {
        context.read<TokenBloc>().add(
            RefreshTokenEvent(refreshToken: refreshToken));
      }
    });
  }

  @override
  void initState() {
    _checkAuthentication();
    super.initState();
  }

  Future<void> _navigateBasedOnSession() async {
    await Future.delayed(const Duration(seconds: 3));
    context.go(WelcomeScreen.path);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MultiBlocListener(
        listeners: [
          BlocListener<TokenBloc, TokenState>(
            listener: (context, state) {
              if (state is TokenError) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content:
                    Text("You have been logged out\nPlease login again")));

                context.go(LoginScreen.path);
              } else if (state is TokenSuccess) {
                cacheHelper.cacheAccessToken(state.accessToken);

                context.read<AccountBloc>().add(GetUserEvent(
                    token: state.accessToken,
                    userId: cacheHelper.getTherapistId() ?? ""));
              }
            },
          ),

          BlocListener<AccountBloc, AccountState>(
            listener: (context, state) {
              if (state is AccountError) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content:
                    Text("You have been logged out\nPlease login again")));
                context.go(LoginScreen.path);
              } else if (state is AccountSuccess) {
                cacheHelper
                    .cacheTherapist(state.therapist as TherapistModel);

                context.go(HomeScreen.path);
              }
            },
          ),
        ],
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 40.w),
            child: Image.asset(AppMedia.splash),
          ),
        ),
      ),
    );
  }
}
