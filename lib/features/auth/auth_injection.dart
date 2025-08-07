import 'package:therapist/features/auth/domain/use_cases/email_sign_in_usecase.dart';
import 'package:therapist/features/auth/domain/use_cases/refresh_token_usecase.dart';
import 'package:therapist/features/auth/domain/use_cases/send_email_otp_usecase.dart';
import 'package:therapist/features/auth/domain/use_cases/verify_email_otp_usecase.dart';
import 'package:therapist/features/auth/presentation/bloc/send_otp/send_otp_bloc.dart';
import 'package:therapist/features/auth/presentation/bloc/sign_in/sign_in_bloc.dart';
import 'package:therapist/features/auth/presentation/bloc/token/token_bloc.dart';
import 'package:therapist/features/auth/presentation/bloc/verify_otp/verify_otp_bloc.dart';
import 'package:get_it/get_it.dart';

import 'data/data_sources/auth_remote_data_source.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'domain/repositories/auth_repository.dart';
import 'domain/use_cases/mobile_sign_in_usecase.dart';
import 'domain/use_cases/send_mobile_otp_usecase.dart';
import 'domain/use_cases/verify_mobile_otp_usecase.dart';

final sl = GetIt.instance;

void initAuth() {
  /// Auth Use Cases Injection

  sl.registerLazySingleton<RefreshTokenUsecase>(
          () => RefreshTokenUsecase(repository: sl.call()));

  sl.registerLazySingleton<EmailSignInUsecase>(
          () => EmailSignInUsecase(repository: sl.call()));
  sl.registerLazySingleton<MobileSignInUsecase>(
          () => MobileSignInUsecase(repository: sl.call()));

  sl.registerLazySingleton<SendEmailOtpUsecase>(
          () => SendEmailOtpUsecase(repository: sl.call()));
  sl.registerLazySingleton<SendMobileOtpUsecase>(
          () => SendMobileOtpUsecase(repository: sl.call()));

  sl.registerLazySingleton<VerifyEmailOtpUsecase>(
          () => VerifyEmailOtpUsecase(repository: sl.call()));
  sl.registerLazySingleton<VerifyMobileOtpUsecase>(
          () => VerifyMobileOtpUsecase(repository: sl.call()));

  /// Auth Repository Injection
  sl.registerLazySingleton<AuthRepository>(
          () => AuthRepositoryImpl(remoteDataSource: sl.call()));

  /// Auth Data sources Injection
  sl.registerLazySingleton<AuthRemoteDataSource>(
          () => AuthRemoteDataSourceImpl(client: sl.call()));

  /// Auth  Bloc Injection

  sl.registerFactory(() => TokenBloc(refreshTokenUsecase: sl()));
  sl.registerFactory(
          () => SignInBloc(mobileSignInUsecase: sl(), emailSignInUsecase: sl()));
  sl.registerFactory(
          () => SendOtpBloc(sendEmailOtpUsecase: sl(), sendMobileOtpUsecase: sl()));
  sl.registerFactory(() =>
      VerifyOtpBloc(verifyEmailOtpUsecase: sl(), verifyMobileOtpUsecase: sl()));
}
