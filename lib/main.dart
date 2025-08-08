import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:therapist/core/services/localization/locale_cubit.dart';
import 'package:therapist/features/chats/presentation/bloc/chat_details/chat_details_bloc.dart';
import 'package:therapist/features/chats/presentation/bloc/chat_session/chat_session_bloc.dart';
import 'package:therapist/features/chats/presentation/bloc/chats/chats_bloc.dart';
import 'package:therapist/features/chats/presentation/bloc/messages/messages_bloc.dart';
import 'package:therapist/features/chats/presentation/bloc/read_message/read_message_bloc.dart';
import 'package:therapist/features/chats/presentation/bloc/send_message/send_message_bloc.dart';
import 'package:therapist/features/home/presentation/manager/all_users/all_users_bloc.dart';
import 'package:therapist/features/home/presentation/manager/earnings_counts/earning_bloc.dart';
import 'package:therapist/features/insights/presentation/manager/appointment_graph/appointment_graph_bloc.dart';
import 'package:therapist/features/insights/presentation/manager/live_chat_graph/live_chat_graph_bloc.dart';
import 'package:therapist/features/my_account/presentation/manager/account_bloc.dart';
import 'package:therapist/features/my_account/presentation/manager/consultancy_bloc/consultant_pricing_bloc.dart';
import 'package:therapist/features/my_account/presentation/manager/session_slots/session_slots_bloc.dart';
import 'package:therapist/features/sessions/presentation/manager/appointment_details/appointment_details_bloc.dart';
import 'package:therapist/features/sessions/presentation/manager/appointment_history/appointment_history_bloc.dart';
import 'package:therapist/features/sessions/presentation/manager/client_history/client_history_bloc.dart';
import 'package:therapist/features/sessions/presentation/manager/client_list/client_list_bloc.dart';
import 'package:therapist/features/sessions/presentation/manager/get_client_details/profile_bloc.dart';
import 'package:therapist/features/sessions/presentation/manager/refer_list/refer_list_bloc.dart';
import 'package:therapist/features/sessions/presentation/manager/session_notes/session_notes_bloc.dart';
import 'package:therapist/firebase_options.dart';
import 'package:therapist/src/generated/i18n/app_localizations.dart';

import 'core/services/injection/injectiontion_container.dart';
import 'core/services/routes/app_router.dart';
import 'core/styles/app_colors.dart';
import 'features/auth/presentation/bloc/send_otp/send_otp_bloc.dart';
import 'features/auth/presentation/bloc/sign_in/sign_in_bloc.dart';
import 'features/auth/presentation/bloc/token/token_bloc.dart';
import 'features/auth/presentation/bloc/verify_otp/verify_otp_bloc.dart';
import 'features/chats/presentation/bloc/toggle_live_status/toggle_live_status_bloc.dart';
import 'features/home/presentation/manager/book_appointment/book_appointment_bloc.dart';
import 'features/home/presentation/manager/slots/slots_bloc.dart';
import 'features/insights/presentation/manager/transaction_history/transaction_history_bloc.dart';
import 'features/master/presentation/manager/concern/concern_bloc.dart';
import 'features/master/presentation/manager/expertise/expertise_bloc.dart';
import 'features/master/presentation/manager/speciality/speciality_bloc.dart';
import 'features/master/presentation/manager/states/states_bloc.dart';
import 'features/master/presentation/manager/user_type/user_type_bloc.dart';
import 'features/my_account/presentation/manager/delete_in_person_session_slots/delete_in_person_session_bloc.dart';
import 'features/my_account/presentation/manager/delete_pre_consultation_session_slots/delete_pre_consultation_session_bloc.dart';
import 'features/my_account/presentation/manager/generate_session_slots/generare_session_slot_bloc.dart';
import 'features/my_account/presentation/manager/generate_session_slots_in_person/generate_session_slots_in_person_bloc.dart';
import 'features/my_account/presentation/manager/generate_session_slots_pre_consultation/generate_session_slots_pre_consultation_bloc.dart';
import 'features/my_account/presentation/manager/session_slots_in_person/session_slots_in_person_bloc.dart';
import 'features/my_account/presentation/manager/session_slots_pre_consultation/session_slots_preconsultation_bloc.dart';
import 'features/sessions/presentation/manager/cancelled_appointment/cancelled_appointment_bloc.dart';
import 'features/sessions/presentation/manager/completed_appointment/completed_appointment_bloc.dart';
import 'features/sessions/presentation/manager/upcoming_appointment/upcoming_appointment_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // await dotenv.load(fileName: ".env");
  await init();

  // final pushNotificationService = sl<PushNotificationService>();
  // final localNotificationService = sl<LocalNotificationService>();
  // pushNotificationService.initialize();
  // pushNotificationService.getToken();
  // localNotificationService.initialize();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LocaleCubit(),
      child: ScreenUtilInit(
          designSize: const Size(360, 800),
          builder: (context, child) {
            return BlocBuilder<LocaleCubit, Locale>(
              builder: (context, locale) {
                return MultiBlocProvider(
                  providers: [
                    BlocProvider<TokenBloc>(
                      create: (context) => sl<TokenBloc>(),
                    ),
                    BlocProvider<SignInBloc>(
                      create: (context) => sl<SignInBloc>(),
                    ),
                    BlocProvider<SendOtpBloc>(
                      create: (context) => sl<SendOtpBloc>(),
                    ),
                    BlocProvider<VerifyOtpBloc>(
                      create: (context) => sl<VerifyOtpBloc>(),
                    ),
                    BlocProvider<AccountBloc>(
                      create: (context) => sl<AccountBloc>(),
                    ),
                    BlocProvider<UserTypeBloc>(
                      create: (context) => sl<UserTypeBloc>(),
                    ),
                    BlocProvider<ConcernBloc>(
                      create: (context) => sl<ConcernBloc>(),
                    ),
                    BlocProvider<ExpertiseBloc>(
                      create: (context) => sl<ExpertiseBloc>(),
                    ),
                    BlocProvider<SpecialityBloc>(
                      create: (context) => sl<SpecialityBloc>(),
                    ),
                    BlocProvider<StatesBloc>(
                      create: (context) => sl<StatesBloc>(),
                    ),
                    BlocProvider<ConsultantPricingBloc>(
                      create: (context) => sl<ConsultantPricingBloc>(),
                    ),
                    BlocProvider<SessionSlotsBloc>(
                      create: (context) => sl<SessionSlotsBloc>(),
                    ),
                    BlocProvider<GenerateSessionSlotsBloc>(
                      create: (context) => sl<GenerateSessionSlotsBloc>(),
                    ),
                    BlocProvider<CancelledAppointmentBloc>(
                      create: (context) => sl<CancelledAppointmentBloc>(),
                    ),
                    BlocProvider<CompletedAppointmentBloc>(
                      create: (context) => sl<CompletedAppointmentBloc>(),
                    ),
                    BlocProvider<UpcomingAppointmentBloc>(
                      create: (context) => sl<UpcomingAppointmentBloc>(),
                    ),
                    BlocProvider<AppointmentDetailsBloc>(
                      create: (context) => sl<AppointmentDetailsBloc>(),
                    ),
                    BlocProvider<SlotsBloc>(
                      create: (context) => sl<SlotsBloc>(),
                    ),
                    BlocProvider<AllUserBloc>(
                      create: (context) => sl<AllUserBloc>(),
                    ),
                    BlocProvider<BookAppointmentBloc>(
                      create: (context) => sl<BookAppointmentBloc>(),
                    ),
                    BlocProvider<ClientListBloc>(
                      create: (context) => sl<ClientListBloc>(),
                    ),
                    BlocProvider<ReferListBloc>(
                      create: (context) => sl<ReferListBloc>(),
                    ),
                    BlocProvider<AppointmentHistoryBloc>(
                      create: (context) => sl<AppointmentHistoryBloc>(),
                    ),
                    BlocProvider<SessionNotesBloc>(
                      create: (context) => sl<SessionNotesBloc>(),
                    ),
                    BlocProvider<ClientHistoryBloc>(
                      create: (context) => sl<ClientHistoryBloc>(),
                    ),
                    BlocProvider<ProfileBloc>(
                      create: (context) => sl<ProfileBloc>(),
                    ),
                    BlocProvider<EarningBloc>(
                      create: (context) => sl<EarningBloc>(),
                    ),
                    BlocProvider<AppointmentGraphBloc>(
                      create: (context) => sl<AppointmentGraphBloc>(),
                    ),
                    BlocProvider<LiveChatGraphBloc>(
                      create: (context) => sl<LiveChatGraphBloc>(),
                    ),
                    BlocProvider<TransactionHistoryBloc>(
                      create: (context) => sl<TransactionHistoryBloc>(),
                    ),
                    BlocProvider<ToggleLiveStatusBloc>(
                      create: (context) => sl<ToggleLiveStatusBloc>(),
                    ),
                    BlocProvider<ChatSessionBloc>(
                      create: (context) => sl<ChatSessionBloc>(),
                    ),
                    BlocProvider<ChatsBloc>(
                      create: (context) => sl<ChatsBloc>(),
                    ),
                    BlocProvider<ChatDetailsBloc>(
                      create: (context) => sl<ChatDetailsBloc>(),
                    ),
                    BlocProvider<MessagesBloc>(
                      create: (context) => sl<MessagesBloc>(),
                    ),
                    BlocProvider<SendMessageBloc>(
                      create: (context) => sl<SendMessageBloc>(),
                    ),
                    BlocProvider<ReadMessageBloc>(
                      create: (context) => sl<ReadMessageBloc>(),
                    ),
                    BlocProvider<SessionSlotsInPersonBloc>(
                      create: (context) => sl<SessionSlotsInPersonBloc>(),
                    ),
                    BlocProvider<SessionSlotsPreconsultationBloc>(
                      create: (context) =>
                          sl<SessionSlotsPreconsultationBloc>(),
                    ),
                    BlocProvider<GenerateSessionSlotsInPersonBloc>(
                      create: (context) =>
                          sl<GenerateSessionSlotsInPersonBloc>(),
                    ),
                    BlocProvider<GenerateSessionSlotsPreConsultationBloc>(
                      create: (context) =>
                          sl<GenerateSessionSlotsPreConsultationBloc>(),
                    ),
                    BlocProvider<DeleteInPersonSessionBloc>(
                      create: (context) => sl<DeleteInPersonSessionBloc>(),
                    ),
                    BlocProvider<DeletePreConsultationSessionBloc>(
                      create: (context) =>
                          sl<DeletePreConsultationSessionBloc>(),
                    ),
                  ],
                  child: MaterialApp.router(
                    title: 'Therapist',
                    theme: ThemeData(
                      scaffoldBackgroundColor: AppColors.whiteLightColour,
                      fontFamily: 'Nunito Sans',
                      colorScheme: ColorScheme.fromSeed(
                          seedColor: AppColors.primary6Colour),
                      useMaterial3: true,
                    ),
                    locale: locale,
                    localizationsDelegates: const [
                      AppLocalizations.delegate,
                      GlobalMaterialLocalizations.delegate,
                      GlobalWidgetsLocalizations.delegate,
                      GlobalCupertinoLocalizations.delegate,
                    ],
                    supportedLocales: const [
                      Locale('en', ''),
                      Locale('hi', ''),
                    ],
                    routerConfig: router,
                    builder: (context, widget) {


                      // 2. Apply the clamped text scale factor
                      return SafeArea(
                        top: true,    // Apply safe area to the top
                        bottom: true,
                        right: false,
                        left: false,// Apply safe area to the bottom
                        child: widget!,
                      );
                    },

                  ),
                );
              },
            );
          }),
    );
  }
}
