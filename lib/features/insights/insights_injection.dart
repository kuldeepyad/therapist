
import 'package:get_it/get_it.dart';
import 'package:therapist/features/insights/data/data_sources/insights_remort_data_souce.dart';
import 'package:therapist/features/insights/domain/repositories/insights_repository.dart';
import 'package:therapist/features/insights/domain/use_cases/live_chat_graph_usecase.dart';
import 'package:therapist/features/insights/presentation/manager/appointment_graph/appointment_graph_bloc.dart';
import 'package:therapist/features/insights/presentation/manager/live_chat_graph/live_chat_graph_bloc.dart';
import 'package:therapist/features/insights/presentation/manager/transaction_history/transaction_history_bloc.dart';

import 'data/repositories/insights_repository_impl.dart';
import 'domain/use_cases/appointment_graph_usecase.dart';
import 'domain/use_cases/transaction_history_usecase.dart';

final sl = GetIt.instance;

void initInsights() {
  /// Insights Use Cases Injection

  sl.registerLazySingleton<GetAppointmentGraphUsecase>(() => GetAppointmentGraphUsecase(repository: sl.call()));

  sl.registerLazySingleton<GetLiveChatGraphUsecase>(() => GetLiveChatGraphUsecase(repository: sl.call()));
  sl.registerLazySingleton<TransactionHistoryUsecase>(() => TransactionHistoryUsecase(repository: sl.call()));

  /// Insights Repository Injection
  sl.registerLazySingleton<InsightsRepository>(() => AppointmentGraphRepositoryImpl(remoteDataSource: sl.call()));

  /// Insights Data sources Injection
  sl.registerLazySingleton<InsightsRemoteDataSource>(() => InsightsRemoteDataSourceImpl(client: sl.call()));

  /// Insights  Bloc Injection

  sl.registerFactory(() => AppointmentGraphBloc(getAppointmentGraphUsecase: sl()));

  sl.registerFactory(() => LiveChatGraphBloc(getLiveChatGraphUsecase: sl()));
  sl.registerFactory(() => TransactionHistoryBloc(transactionHistoryUsecase: sl()));

}
