import 'package:get_it/get_it.dart';
import 'package:therapist/features/my_account/domain/use_cases/get_consultation_pricing_usecase.dart';
import 'package:therapist/features/my_account/domain/use_cases/get_therapist_usecase.dart';
import 'package:therapist/features/my_account/domain/use_cases/update_therapist_usecase.dart';
import 'package:therapist/features/my_account/presentation/manager/account_bloc.dart';
import 'package:therapist/features/my_account/presentation/manager/consultancy_bloc/consultant_pricing_bloc.dart';

import 'package:therapist/features/my_account/presentation/manager/slots/slots_bloc.dart';

import 'data/data_sources/account_remote_data_source.dart';
import 'data/repositories/account_repository_impl.dart';
import 'domain/repositories/account_repository.dart';
import 'domain/use_cases/create_slots_usecase.dart';
import 'domain/use_cases/delete_slots_usecase.dart';
import 'domain/use_cases/get_slots_usecase.dart';

final sl = GetIt.instance;

void initAccount() {
  /// Account Use Cases Injection

  sl.registerLazySingleton<GetTherapistUsecase>(
      () => GetTherapistUsecase(repository: sl.call()));

  sl.registerLazySingleton<UpdateTherapistUsecase>(
      () => UpdateTherapistUsecase(repository: sl.call()));

  sl.registerLazySingleton<GetSlotsUsecase>(
      () => GetSlotsUsecase(repository: sl.call()));

  sl.registerLazySingleton<CreateSlotsUsecase>(
      () => CreateSlotsUsecase(repository: sl.call()));

  sl.registerLazySingleton<DeleteSlotsUsecase>(
      () => DeleteSlotsUsecase(repository: sl.call()));

  sl.registerLazySingleton<GetConsultationPricingUsecase>(
      () => GetConsultationPricingUsecase(repository: sl.call()));

  /// Account Repository Injection
  sl.registerLazySingleton<AccountRepository>(
      () => AccountRepositoryImpl(remoteDataSource: sl.call()));

  /// Account Data sources Injection
  sl.registerLazySingleton<AccountRemoteDataSource>(
      () => AccountRemoteDataSourceImpl(client: sl.call()));

  /// Account  Bloc Injection
  sl.registerFactory(() =>
      AccountBloc(updateTherapistUseCase: sl(), getTherapistUsecase: sl()));

  sl.registerFactory(
      () => ConsultantPricingBloc(consultantPricingUseCase: sl()));


  sl.registerFactory(
          () => SlotsBloc(getSlotsUsecase: sl(), createSlotsUsecase: sl(), deleteSlotsUsecase: sl()));
}
