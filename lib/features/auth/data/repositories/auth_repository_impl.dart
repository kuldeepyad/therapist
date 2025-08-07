import 'package:therapist/core/error/app_failures.dart';

import 'package:dartz/dartz.dart';
import 'package:therapist/features/auth/domain/entities/therapist_entity.dart';

import '../../../../core/error/app_exceptions.dart';
import '../../domain/repositories/auth_repository.dart';
import '../data_sources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, String>> mobileSignIn(
      String mobile, String countryCode) async {
    try {
      final user = await remoteDataSource.mobileSignIn(mobile, countryCode);
      return Right(user);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message, statusCode: e.statusCode));
    } catch (e) {
      return const Left(UnexpectedFailure(
          message: 'Unexpected error occurred', statusCode: 500));
    }
  }

  @override
  Future<Either<Failure, String>> emailSignIn(String email) async {
    try {
      final user = await remoteDataSource.emailSignIn(email);
      return Right(user);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message, statusCode: e.statusCode));
    } catch (e) {
      return const Left(UnexpectedFailure(
          message: 'Unexpected error occurred', statusCode: 500));
    }
  }

  @override
  Future<Either<Failure, void>> sendMobileOTP(
      String mobile, String countryCode) async {
    try {
      final user = await remoteDataSource.sendMobileOTP(mobile, countryCode);
      return Right(user);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message, statusCode: e.statusCode));
    } catch (e) {
      return const Left(UnexpectedFailure(
          message: 'Unexpected error occurred', statusCode: 500));
    }
  }

  @override
  Future<Either<Failure, void>> sendEmailOTP(String email) async {
    try {
      final user = await remoteDataSource.sendEmailOTP(email);
      return Right(user);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message, statusCode: e.statusCode));
    } catch (e) {
      return const Left(UnexpectedFailure(
          message: 'Unexpected error occurred', statusCode: 500));
    }
  }

  @override
  Future<Either<Failure, TherapistEntity>> verifyEmailOTP(
      String email, String otp) async {
    try {
      final user = await remoteDataSource.verifyEmailOTP(email, otp);
      return Right(user);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message, statusCode: e.statusCode));
    } catch (e) {
      return const Left(UnexpectedFailure(
          message: 'Unexpected error occurred', statusCode: 500));
    }
  }

  @override
  Future<Either<Failure, TherapistEntity>> verifyMobileOTP(
      String mobile, String otp) async {
    try {
      final user = await remoteDataSource.verifyMobileOTP(mobile, otp);
      return Right(user);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message, statusCode: e.statusCode));
    } catch (e) {
      return const Left(UnexpectedFailure(
          message: 'Unexpected error occurred', statusCode: 500));
    }
  }

  @override
  Future<Either<Failure, String>> refreshToken(String refreshToken) async {
    try {
      final user = await remoteDataSource.refreshToken(refreshToken);
      return Right(user);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message, statusCode: e.statusCode));
    } catch (e) {
      return const Left(UnexpectedFailure(
          message: 'Unexpected error occurred', statusCode: 500));
    }
  }


}
