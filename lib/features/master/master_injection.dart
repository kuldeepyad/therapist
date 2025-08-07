import 'package:therapist/features/master/data/data_sources/master_remote_data_source.dart';
import 'package:therapist/features/master/data/repositories/master_repository_impl.dart';
import 'package:therapist/features/master/domain/repositories/master_repository.dart';
import 'package:therapist/features/master/presentation/manager/concern/concern_bloc.dart';
import 'package:therapist/features/master/presentation/manager/expertise/expertise_bloc.dart';
import 'package:therapist/features/master/presentation/manager/speciality/speciality_bloc.dart';
import 'package:therapist/features/master/presentation/manager/states/states_bloc.dart';
import 'package:therapist/features/master/presentation/manager/user_type/user_type_bloc.dart';
import 'package:get_it/get_it.dart';

import 'domain/use_cases/get_concern_usecase.dart';
import 'domain/use_cases/get_expertise_usecase.dart';
import 'domain/use_cases/get_speciality_usecase.dart';
import 'domain/use_cases/get_state_usecase.dart';
import 'domain/use_cases/get_user_type_usecase.dart';


final sl = GetIt.instance;

void initMaster() {
  /// Settings Use Cases Injection

  sl.registerLazySingleton<GetConcernUsecase>(
      () => GetConcernUsecase(repository: sl.call()));

  sl.registerLazySingleton<GetExpertiseUsecase>(
      () => GetExpertiseUsecase(repository: sl.call()));

  sl.registerLazySingleton<GetSpecialityUsecase>(
      () => GetSpecialityUsecase(repository: sl.call()));

  sl.registerLazySingleton<GetStateUsecase>(
      () => GetStateUsecase(repository: sl.call()));

  sl.registerLazySingleton<GetUserTypeUsecase>(
      () => GetUserTypeUsecase(repository: sl.call()));



  /// Settings Repository Injection
  sl.registerLazySingleton<MasterRepository>(
      () => MasterRepositoryImpl(remoteDataSource: sl.call()));

  /// Settings Data sources Injection
  sl.registerLazySingleton<MasterRemoteDataSource>(
      () => MasterRemoteDataSourceImpl(client: sl.call()));

  /// Settings  Bloc Injection


  sl.registerFactory(() => ConcernBloc(getConcernUsecase: sl()));

  sl.registerFactory(() => ExpertiseBloc(getExpertiseUsecase: sl()));

  sl.registerFactory(() => SpecialityBloc(getSpecialityUsecase: sl()));

  sl.registerFactory(() => StatesBloc(getStateUsecase: sl()));

  sl.registerFactory(() => UserTypeBloc(getUserTypeUsecase: sl()));
}
