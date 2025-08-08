import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:therapist/features/chats/domain/entities/chats_entity.dart';
import 'package:therapist/features/home/presentation/pages/book_appointment.dart';
import 'package:therapist/features/home/presentation/pages/home.dart';
import 'package:therapist/features/insights/presentation/pages/insights.dart';
import 'package:therapist/features/my_account/presentation/pages/calendar.dart';
import 'package:therapist/features/my_account/presentation/pages/profile.dart';
import 'package:therapist/features/navigation/presentation/pages/nav_view.dart';
import 'package:therapist/features/sessions/presentation/pages/session.dart';

import '../../../features/auth/auth_injection.dart';
import '../../../features/auth/presentation/bloc/sign_in/sign_in_bloc.dart';
import '../../../features/auth/presentation/bloc/verify_otp/verify_otp_bloc.dart';
import '../../../features/auth/presentation/pages/email_login_screen.dart';
import '../../../features/auth/presentation/pages/login_screen.dart';
import '../../../features/auth/presentation/pages/otp_verification_screen.dart';
import '../../../features/auth/presentation/pages/splash_screen.dart';
import '../../../features/auth/presentation/pages/welcome_screen.dart';
import '../../../features/chats/presentation/pages/chat_detail_screen.dart';
import '../../../features/chats/presentation/pages/chats_screen.dart';
import '../../../features/chats/presentation/pages/report_screen.dart';
import '../../../features/home/presentation/pages/appointment_details.dart';
import '../../../features/home/presentation/pages/location_screen.dart';
import '../../../features/home/presentation/pages/notifications.dart';
import '../../../features/my_account/presentation/pages/add_experience.dart';
import '../../../features/my_account/presentation/pages/consultation_pricing_page.dart';
import '../../../features/my_account/presentation/pages/edit_experience.dart';
import '../../../features/my_account/presentation/pages/my_account.dart';
import '../../../features/sessions/presentation/pages/session_client_detail.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();

const Duration transitionDuration = Duration(milliseconds: 600);
const Offset slideInFromRight = Offset(1.0, 0.0);
const Offset slideUpFromBottom = Offset(0.0, 1.0);
const Curve transitionCurve = Curves.easeInOut;

CustomTransitionPage buildTransitionPage(Widget child, Offset begin) {
  return CustomTransitionPage(
    child: child,
    transitionDuration: transitionDuration,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      var tween = Tween(begin: begin, end: Offset.zero)
          .chain(CurveTween(curve: transitionCurve));
      var offsetAnimation = animation.drive(tween);
      return SlideTransition(position: offsetAnimation, child: child);
    },
  );
}

final GoRouter router = GoRouter(
  initialLocation: '/',
  navigatorKey: rootNavigatorKey,
  routes: [
    GoRoute(
      path: '/',
      pageBuilder: (context, state) =>
      // The SplashScreenProvider from your previous request handles its own BLoCs.
      buildTransitionPage(const SplashScreenProvider(), slideInFromRight),
    ),
    GoRoute(
      path: WelcomeScreen.path,
      pageBuilder: (context, state) =>
          buildTransitionPage(const WelcomeScreen(), slideInFromRight),
    ),
    GoRoute(
      path: LoginScreen.path,
      pageBuilder: (context, state) => buildTransitionPage(
        // Provide SignInBloc for the LoginScreen
        BlocProvider(
          create: (context) => sl<SignInBloc>(),
          child: const LoginScreen(),
        ),
        slideInFromRight,
      ),
    ),
    GoRoute(
      path: EmailLoginScreen.path,
      pageBuilder: (context, state) => buildTransitionPage(
        // Provide SignInBloc for the EmailLoginScreen
        BlocProvider(
          create: (context) => sl<SignInBloc>(),
          child: const EmailLoginScreen(),
        ),
        slideInFromRight,
      ),
    ),
    GoRoute(
      path: OtpVerificationScreen.path,
      pageBuilder: (context, state) {
        final arguments = state.extra as Map<String, dynamic>;
        final mobile = arguments['mobile'] ?? "";
        final email = arguments['email'] ?? "";

        return buildTransitionPage(
          // Use MultiBlocProvider for screens needing multiple BLoCs
          MultiBlocProvider(
            providers: [
              // For resending OTP
              BlocProvider(create: (context) => sl<SignInBloc>()),
              // For verifying OTP
              BlocProvider(create: (context) => sl<VerifyOtpBloc>()),
            ],
            child: OtpVerificationScreen(
              mobile: mobile,
              email: email,
            ),
          ),
          slideInFromRight,
        );
      },
    ),



    GoRoute(
      path: ProfileScreen.path,
      pageBuilder: (context, state) {
        return buildTransitionPage(ProfileScreen(), slideInFromRight);
      },
    ),
    GoRoute(
      path: AddExperienceScreen.path,
      pageBuilder: (context, state) {
        return buildTransitionPage(AddExperienceScreen(), slideInFromRight);
      },
    ),
    GoRoute(
      path: EditExperienceScreen.path,
      pageBuilder: (context, state) {
        return buildTransitionPage(EditExperienceScreen(), slideInFromRight);
      },
    ),
    GoRoute(
      path: CalendarScreenProvider.path,
      pageBuilder: (context, state) {
        return buildTransitionPage(CalendarScreenProvider(), slideInFromRight);
      },
    ),
    GoRoute(
      path: ConsultationPricingScreen.path,
      pageBuilder: (context, state) {
        return buildTransitionPage(
            ConsultationPricingScreen(), slideInFromRight);
      },
    ),
    GoRoute(
      path: NotificationsScreen.path,
      pageBuilder: (context, state) {
        return buildTransitionPage(NotificationsScreen(), slideInFromRight);
      },
    ),
    GoRoute(
      path: AppointmentDetailsScreen.path,
      pageBuilder: (context, state) {
        String userId = state.extra as String;
        return buildTransitionPage(
            AppointmentDetailsScreen(appointmentId: userId), slideInFromRight);
      },
    ),
    GoRoute(
      path: BookAppointmentScreen.path,
      pageBuilder: (context, state) {
        return buildTransitionPage(BookAppointmentScreen(), slideInFromRight);
      },
    ),
    GoRoute(
      path: SessionClientDetail.path,
      pageBuilder: (context, state) {
        String clientId = state.extra as String;
        return buildTransitionPage(
            SessionClientDetail(
              clientId: clientId,
            ),
            slideInFromRight);
      },
    ),
    GoRoute(
      path: ChatsScreen.path,
      pageBuilder: (context, state) {
        return buildTransitionPage(ChatsScreen(), slideInFromRight);
      },
    ),
    GoRoute(
      path: ChatDetailScreen.path,
      pageBuilder: (context, state) {
        ChatsEntity chatData = state.extra as ChatsEntity;

        return buildTransitionPage(
            ChatDetailScreen(chatData: chatData), slideInFromRight);
      },
    ),
    GoRoute(
      path: LocationScreen.path,
      pageBuilder: (context, state) {
        return buildTransitionPage(LocationScreen(), slideInFromRight);
      },
    ),
    GoRoute(
      path: ReportScreen.path,
      pageBuilder: (context, state) {
        return buildTransitionPage(ReportScreen(), slideInFromRight);
      },
    ),

    /*  GoRoute(
      path: CreateProfileScreen.path,
      pageBuilder: (context, state) {
        final arguments = state.extra as Map<String, dynamic>;
        final userId = arguments['id'];
        final page = arguments['page'];
        return buildTransitionPage(
            CreateProfileScreen(userId: userId, page: page), slideInFromRight);
      },
    ),*/

    ShellRoute(
      navigatorKey: GlobalKey<NavigatorState>(),
      builder: (context, state, child) {
        return NaigationScreen(child: child);
      },
      routes: [
        GoRoute(
          path: HomeScreen.path,
          pageBuilder: (context, state) =>
              buildTransitionPage(const HomeScreen(), slideInFromRight),
        ),
        GoRoute(
          path: InsightsScreen.path,
          pageBuilder: (context, state) =>
              buildTransitionPage(const InsightsScreen(), slideInFromRight),
        ),
        GoRoute(
          path: SessionScreen.path,
          pageBuilder: (context, state) =>
              buildTransitionPage(const SessionScreen(), slideInFromRight),
        ),
        GoRoute(
          path: MyAccountScreen.path,
          pageBuilder: (context, state) =>
              buildTransitionPage(const MyAccountScreen(), slideInFromRight),
        ),
      ],
    ),

    /* GoRoute(
      path: ExploreDetailsScreen.path,
      pageBuilder: (context, state) {
        final arguments = state.extra as Map<String, dynamic>;
        final title = arguments['title'];
        final exploreId = arguments['exploreId'];
        final exploreType = arguments['exploreType'];

        return buildTransitionPage(
            ExploreDetailsScreen(
                title: title, exploreId: exploreId, exploreType: exploreType),
            slideUpFromBottom);
      },
    ),
    GoRoute(
      path: WebViewScreen.path,
      pageBuilder: (context, state) {
        final arguments = state.extra as Map<String, dynamic>;
        final title = arguments['title'];
        final url = arguments['url'];

        return buildTransitionPage(
            WebViewScreen(title: title, url: url), slideUpFromBottom);
      },
    ),
    GoRoute(
      path: ProfileDetailsScreen.path,
      pageBuilder: (context, state) {
        UserEntity profileData = state.extra as UserEntity;
        return buildTransitionPage(
            ProfileDetailsScreen(profile: profileData), slideUpFromBottom);
      },
    ),
    GoRoute(
      path: EditProfileScreen.path,
      pageBuilder: (context, state) =>
          buildTransitionPage(const EditProfileScreen(), slideUpFromBottom),
    ),
    GoRoute(
      path: DiscoverySettingScreen.path,
      pageBuilder: (context, state) => buildTransitionPage(
          const DiscoverySettingScreen(), slideUpFromBottom),
    ),
    GoRoute(
      path: SettingsScreen.path,
      pageBuilder: (context, state) =>
          buildTransitionPage(const SettingsScreen(), slideUpFromBottom),
    ),
    GoRoute(
      path: AllSubscriptionScreen.path,
      pageBuilder: (context, state) =>
          buildTransitionPage(const AllSubscriptionScreen(), slideUpFromBottom),
    ),
    GoRoute(
      path: MySubscriptionScreen.path,
      pageBuilder: (context, state) =>
          buildTransitionPage(const MySubscriptionScreen(), slideUpFromBottom),
    ),
    GoRoute(
      path: SubscriptionDetailsScreen.path,
      pageBuilder: (context, state) {
        SubscriptionEntity planDetails = state.extra as SubscriptionEntity;

        return buildTransitionPage(
            SubscriptionDetailsScreen(planDetails: planDetails),
            slideUpFromBottom);
      },
    ),
    GoRoute(
      path: AddonsDetailsScreen.path,
      pageBuilder: (context, state) {
        String addonType = state.extra as String;
        return buildTransitionPage(
            AddonsDetailsScreen(addonType: addonType), slideUpFromBottom);
      },
    ),
    GoRoute(
      path: NotificationsScreen.path,
      pageBuilder: (context, state) =>
          buildTransitionPage(const NotificationsScreen(), slideUpFromBottom),
    ),

    GoRoute(
      path: DeleteAccountScreen.path,
      pageBuilder: (context, state) =>
          buildTransitionPage(const DeleteAccountScreen(), slideUpFromBottom),
    ),

    GoRoute(
      path: ChatMessageScreen.path,
      pageBuilder: (context, state) {
        ChatsEntity chat = state.extra as ChatsEntity;

        return buildTransitionPage(
            ChatMessageScreen(chat: chat), slideUpFromBottom);
      },
    ),*/
  ],
);
