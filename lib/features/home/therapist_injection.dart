
import 'package:get_it/get_it.dart';
import 'package:therapist/features/home/domain/use_cases/get_all_user_usecase.dart';
import 'package:therapist/features/home/presentation/manager/all_users/all_users_bloc.dart';
import 'package:therapist/features/home/presentation/manager/book_appointment/book_appointment_bloc.dart';
import 'package:therapist/features/home/presentation/manager/earnings_counts/earning_bloc.dart';
import 'package:therapist/features/home/presentation/manager/slots/slots_bloc.dart';

import 'data/data_sources/therapist_remote_data_source.dart';
import 'data/repositories/therapist_repository_impl.dart';
import 'domain/repositories/therapist_repository.dart';
import 'domain/use_cases/book_appointment_usecase.dart';
import 'domain/use_cases/get_earning_count_usecase.dart';
import 'domain/use_cases/get_preconsultation_slots_usecase.dart';
import 'domain/use_cases/get_session_slots_usecase.dart';

final sl = GetIt.instance;

void initTherapist() {
  /// Therapist Use Cases Injection

  sl.registerLazySingleton<GetPreconsultationSlotsUsecase>(
          () => GetPreconsultationSlotsUsecase(repository: sl.call()));

  sl.registerLazySingleton<GetSessionSlotsUsecase>(
          () => GetSessionSlotsUsecase(repository: sl.call()));

  sl.registerLazySingleton<BookAppointmentUsecase>(
          () => BookAppointmentUsecase(repository: sl.call()));

  sl.registerLazySingleton<GetAllUserUsecase>(() => GetAllUserUsecase(repository: sl.call()));

  sl.registerLazySingleton<GetEarningUsecase>(() => GetEarningUsecase(repository: sl.call()));

  /// Therapist Repository Injection
  sl.registerLazySingleton<TherapistRepository>(
      () => TherapistRepositoryImpl(remoteDataSource: sl.call()));

  /// Therapist Data sources Injection
  sl.registerLazySingleton<TherapistRemoteDataSource>(
      () => TherapistRemoteDataSourceImpl(client: sl.call()));

  /// Therapist  Bloc Injection

  sl.registerFactory(() => BookingSlotsBloc(
      getSessionSlotsUsecase: sl(), getPreconsultationSlotsUsecase: sl()));

  sl.registerFactory(() => BookAppointmentBloc(bookAppointmentUsecase: sl()));

  sl.registerFactory(() => AllUserBloc( getAllUserUseCase: sl()));

  sl.registerFactory(() => EarningBloc(getEarnigUsecase: sl()));


}
