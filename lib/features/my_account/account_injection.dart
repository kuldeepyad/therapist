import 'package:get_it/get_it.dart';
import 'package:therapist/features/my_account/domain/use_cases/get_consultation_pricing_usecase.dart';
import 'package:therapist/features/my_account/domain/use_cases/get_session_slots_usecase.dart';
import 'package:therapist/features/my_account/domain/use_cases/get_therapist_usecase.dart';
import 'package:therapist/features/my_account/domain/use_cases/update_therapist_usecase.dart';
import 'package:therapist/features/my_account/presentation/manager/account_bloc.dart';
import 'package:therapist/features/my_account/presentation/manager/consultancy_bloc/consultant_pricing_bloc.dart';
import 'package:therapist/features/my_account/presentation/manager/delete_in_person_session_slots/delete_in_person_session_bloc.dart';
import 'package:therapist/features/my_account/presentation/manager/delete_pre_consultation_session_slots/delete_pre_consultation_session_bloc.dart';
import 'package:therapist/features/my_account/presentation/manager/generate_session_slots/generare_session_slot_bloc.dart';
import 'package:therapist/features/my_account/presentation/manager/generate_session_slots_in_person/generate_session_slots_in_person_bloc.dart';
import 'package:therapist/features/my_account/presentation/manager/generate_session_slots_pre_consultation/generate_session_slots_pre_consultation_bloc.dart';
import 'package:therapist/features/my_account/presentation/manager/session_slots/session_slots_bloc.dart';
import 'package:therapist/features/my_account/presentation/manager/session_slots_in_person/session_slots_in_person_bloc.dart';
import 'package:therapist/features/my_account/presentation/manager/session_slots_pre_consultation/session_slots_preconsultation_bloc.dart';

import 'data/data_sources/account_remote_data_source.dart';
import 'data/repositories/account_repository_impl.dart';
import 'domain/repositories/account_repository.dart';
import 'domain/use_cases/delete_in_person_session_slot_usecase.dart';
import 'domain/use_cases/delete_pre_consultation_session_slot_usecase.dart';
import 'domain/use_cases/delete_session_slot_usecase.dart';
import 'domain/use_cases/generate_session_slots_in_person_usecase.dart';
import 'domain/use_cases/generate_session_slots_pre_consultation_usecase.dart';
import 'domain/use_cases/generate_session_slots_usercase.dart';
import 'domain/use_cases/get_session_slots_in_person_usecase.dart';
import 'domain/use_cases/get_session_slots_pre_consultation_usecase.dart';

final sl = GetIt.instance;

void initAccount() {
  /// Account Use Cases Injection

  sl.registerLazySingleton<GetTherapistUsecase>(() => GetTherapistUsecase(repository: sl.call()));

  sl.registerLazySingleton<UpdateTherapistUsecase>(() => UpdateTherapistUsecase(repository: sl.call()));

  sl.registerLazySingleton<GetConsultationPricingUsecase>(() => GetConsultationPricingUsecase(repository: sl.call()));

  sl.registerLazySingleton<GetSessionSlotsUsecase>(() => GetSessionSlotsUsecase(repository: sl.call()));

  sl.registerLazySingleton<GetGenerateSessionSlotsPreConsultationUsecase>(() => GetGenerateSessionSlotsPreConsultationUsecase(repository: sl.call()));

  sl.registerLazySingleton<GetGenerateSessionSlotsInPersonUsecase>(() => GetGenerateSessionSlotsInPersonUsecase(repository: sl.call()));

  sl.registerLazySingleton<GetGenerateSessionSlotsUsecase>(() => GetGenerateSessionSlotsUsecase(repository: sl.call()));

  sl.registerLazySingleton<GetDeleteSessionSlotsUsecase>(() => GetDeleteSessionSlotsUsecase(repository: sl.call()));

  sl.registerLazySingleton<GetSessionSlotsInPersonUsecase>(() => GetSessionSlotsInPersonUsecase(repository: sl.call()));

  sl.registerLazySingleton<GetSessionSlotsPreConsultationUsecase>(() => GetSessionSlotsPreConsultationUsecase(repository: sl.call()));

  sl.registerLazySingleton<DeletePreConsultationSessionSlotsUsecase>(() => DeletePreConsultationSessionSlotsUsecase(repository: sl.call()));

  sl.registerLazySingleton<DeleteInPersonSessionSlotsUsecase>(() => DeleteInPersonSessionSlotsUsecase(repository: sl.call()));


  /// Account Repository Injection
  sl.registerLazySingleton<AccountRepository>(
      () => AccountRepositoryImpl(remoteDataSource: sl.call()));

  /// Account Data sources Injection
  sl.registerLazySingleton<AccountRemoteDataSource>(() => AccountRemoteDataSourceImpl(client: sl.call()));

  /// Account  Bloc Injection
  sl.registerFactory(() => AccountBloc(updateTherapistUseCase: sl(), getTherapistUsecase: sl()));

  sl.registerFactory(() => ConsultantPricingBloc(consultantPricingUseCase: sl()));

  sl.registerFactory(() => SessionSlotsBloc(getConcernTherapistUsecase: sl()));

  sl.registerFactory(() => GenerateSessionSlotsBloc(getConcernTherapistUsecase: sl(), getDeleteSessionSlotsUsecase: sl()));

  sl.registerFactory(() => SessionSlotsPreconsultationBloc(getConcernTherapistUsecase: sl()));

  sl.registerFactory(() => SessionSlotsInPersonBloc(getConcernTherapistUsecase: sl()));

  sl.registerFactory(() => GenerateSessionSlotsPreConsultationBloc(getConcernTherapistUsecase: sl()));

  sl.registerFactory(() => GenerateSessionSlotsInPersonBloc(getConcernTherapistUsecase: sl()));

  sl.registerFactory(() => DeletePreConsultationSessionBloc(getConcernTherapistUsecase: sl()));

  sl.registerFactory(() => DeleteInPersonSessionBloc(getConcernTherapistUsecase: sl()));

}
