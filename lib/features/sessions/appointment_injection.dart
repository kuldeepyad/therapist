import 'package:get_it/get_it.dart';
import 'package:therapist/features/sessions/domain/use_cases/get_booking_history_usecase.dart';
import 'package:therapist/features/sessions/domain/use_cases/get_client_history_usecase.dart';
import 'package:therapist/features/sessions/domain/use_cases/get_client_usecase.dart';
import 'package:therapist/features/sessions/domain/use_cases/get_session_notes_usecase.dart';
import 'package:therapist/features/sessions/domain/use_cases/get_user_usecase.dart';
import 'package:therapist/features/sessions/presentation/manager/appointment_details/appointment_details_bloc.dart';
import 'package:therapist/features/sessions/presentation/manager/appointment_history/appointment_history_bloc.dart';
import 'package:therapist/features/sessions/presentation/manager/cancelled_appointment/cancelled_appointment_bloc.dart';
import 'package:therapist/features/sessions/presentation/manager/client_history/client_history_bloc.dart';
import 'package:therapist/features/sessions/presentation/manager/client_list/client_list_bloc.dart';
import 'package:therapist/features/sessions/presentation/manager/completed_appointment/completed_appointment_bloc.dart';
import 'package:therapist/features/sessions/presentation/manager/get_client_details/profile_bloc.dart';
import 'package:therapist/features/sessions/presentation/manager/refer_list/refer_list_bloc.dart';
import 'package:therapist/features/sessions/presentation/manager/session_notes/session_notes_bloc.dart';
import 'package:therapist/features/sessions/presentation/manager/upcoming_appointment/upcoming_appointment_bloc.dart';

import 'data/data_sources/appointment_remote_data_source.dart';
import 'data/repositories/appointment_repository_impl.dart';
import 'domain/repositories/appointmet_repository.dart';
import 'domain/use_cases/get_appointment_details_usecase.dart';
import 'domain/use_cases/get_appointment_usecase.dart';
import 'domain/use_cases/get_refer_usecase.dart';
import 'domain/use_cases/get_session_notes_appointment_usecase.dart';

final sl = GetIt.instance;

void initAppointment() {
  /// Appointment Use Cases Injection
  // sl.registerLazySingleton<BookAppointmentUsecase>(
  //     () => BookAppointmentUsecase(repository: sl.call()));



  sl.registerLazySingleton<GetUpcomingAppointmentUsecase>(
          () => GetUpcomingAppointmentUsecase(repository: sl.call()));

  sl.registerLazySingleton<GetCompletedAppointmentUsecase>(
          () => GetCompletedAppointmentUsecase(repository: sl.call()));

  sl.registerLazySingleton<GetCancelledAppointmentUsecase>(
          () => GetCancelledAppointmentUsecase(repository: sl.call()));

  sl.registerLazySingleton<GetAppointmentDetailsUsecase>(
      () => GetAppointmentDetailsUsecase(repository: sl.call()));

  sl.registerLazySingleton<GetClientUseCase>(
      () => GetClientUseCase(repository: sl.call()));

  sl.registerLazySingleton<GetReferUseCase>(
      () => GetReferUseCase(repository: sl.call()));

  sl.registerLazySingleton<GetBookingHistoryUsecase>(
      () => GetBookingHistoryUsecase(repository: sl.call()));

  sl.registerLazySingleton<GetSessionNoteUsecase>(
      () => GetSessionNoteUsecase(repository: sl.call()));
  sl.registerLazySingleton<GetSessionNotesAppointmentUsecase>(
      () => GetSessionNotesAppointmentUsecase(repository: sl.call()));

  sl.registerLazySingleton<GetClientHistoryUsecase>(
      () => GetClientHistoryUsecase(repository: sl.call()));

  sl.registerLazySingleton<GetUserUsecase>(
      () => GetUserUsecase(repository: sl.call()));

  /// Appointment Repository Injection
  sl.registerLazySingleton<AppointmentRepository>(
      () => AppointmentRepositoryImpl(remoteDataSource: sl.call()));

  /// Appointment Data sources Injection
  sl.registerLazySingleton<AppointmentRemoteDataSource>(
      () => AppointmentRemoteDataSourceImpl(client: sl.call()));

  /// Appointment  Bloc Injection
  // sl.registerFactory(() => BookAppointmentBloc(bookAppointmentUsecase: sl()));

  sl.registerFactory(
      () => CancelledAppointmentBloc(getAppointmentsUsecase: sl()));
  sl.registerFactory(
      () => CompletedAppointmentBloc(getAppointmentsUsecase: sl()));
  sl.registerFactory(
      () => UpcomingAppointmentBloc(getAppointmentsUsecase: sl()));

  sl.registerFactory(
      () => AppointmentDetailsBloc(getAppointmentDetailsUsecase: sl()));

  sl.registerFactory(() => ClientListBloc(getClientUsecase: sl()));

  sl.registerFactory(() => ReferListBloc(getReferUsecase: sl()));

  sl.registerFactory(
      () => AppointmentHistoryBloc(getBookingHistoryUseCase: sl()));

  sl.registerFactory(() => SessionNotesBloc(
      sessionNotesUsecase: sl(), getSessionNotesAppointmentUsecase: sl()));

  sl.registerFactory(() => ClientHistoryBloc(getClientHistoryUsecase: sl()));

  sl.registerFactory(() => ProfileBloc(getUserUsecase: sl()));
}
