
import 'package:dartz/dartz.dart';
import 'package:therapist/features/my_account/data/data_sources/account_remote_data_source.dart';
import 'package:therapist/features/my_account/domain/entities/session_entity.dart';

import '../../../../core/error/app_exceptions.dart';
import '../../../../core/error/app_failures.dart';
import '../../../auth/domain/entities/therapist_entity.dart';
import '../../domain/repositories/account_repository.dart';
import '../../domain/use_cases/update_therapist_usecase.dart';


class AccountRepositoryImpl implements AccountRepository {
  final AccountRemoteDataSource remoteDataSource;

  AccountRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, TherapistEntity>> updateTherapistProfile(UpdateTherapistParams params) async {
    try {
      final therapist = await remoteDataSource.updateTherapistProfile(params);
      return Right(therapist);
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
  Future<Either<Failure, TherapistEntity>> getTherapist(String token, String therapistId) async {
    try {
      final therapist = await remoteDataSource.getTherapist(token,therapistId);
      return Right(therapist);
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
  Future<Either<Failure, PricingEntity>> getConsultantPricing(String token, String id) async{
    try {
      final pricing = await remoteDataSource.getConsultationPricing(token,id);
      return Right(pricing);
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
  Future<Either<Failure, List<SessionSlotsEntity>>> getSessionSlots(String token,String therapistId,bool priceType) async{
    try {
      final therapist =
          await remoteDataSource.getSessionSlots(token, therapistId,priceType);
      return Right(therapist);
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
  Future<Either<Failure, void>> generateSessionSlots(String token, String therapistId,int day,String startTime, String endTime, bool affordable) async{
    try {
      final generateSession = await remoteDataSource.generateSessionSlots(token,therapistId,day,startTime,endTime,affordable );
      return Right(generateSession);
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
  Future<Either<Failure, void>> deleteSessionSlots(String token, String therapistId, int day, String startTime, String endTime) async{
    try {
      final generateSession = await remoteDataSource.deleteSessionSlots(token,therapistId,day,startTime,endTime);
      return Right(generateSession);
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
  Future<Either<Failure, void>> generateTherapistInPersonSlots(String token, String therapistId, int day, String startTime, String endTime, bool affordable) async {
    try {
      final generateSession = await remoteDataSource.generateTherapistInPersonSlots(token,therapistId,day,startTime,endTime,affordable);
      return Right(generateSession);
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
  Future<Either<Failure, void>> generateTherapistPreconsultationSlots(String token, String therapistId, int day, String startTime, String endTime, bool affordable) async {
    try {
      final generateSession = await remoteDataSource.generateTherapistPreconsultationSlots(token,therapistId,day,startTime,endTime,affordable);
      return Right(generateSession);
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
  Future<Either<Failure, List<SessionSlotsEntity>>> getSessionSlotsInPerson(String token, String therapistId, bool priceType) async {
    try {
      final generateSession = await remoteDataSource.getSessionSlotsInPerson(token,therapistId,priceType);
      return Right(generateSession);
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
  Future<Either<Failure, List<SessionSlotsEntity>>> getSessionSlotsPreConsultation(String token, String therapistId, bool priceType) async {
    try {
      final generateSession = await remoteDataSource.getSessionSlotsPreConsultation(token,therapistId,priceType);
      return Right(generateSession);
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
  Future<Either<Failure, void>> deleteInPersonSessionSlots(String token, String therapistId, int day, String startTime, String endTime) async {
    try {
      final generateSession = await remoteDataSource.deleteInPersonSessionSlots(token,therapistId,day,startTime,endTime);
      return Right(generateSession);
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
  Future<Either<Failure, void>> deletePreConsultationSessionSlots(String token, String therapistId, int day, String startTime, String endTime) async {
    try {
      final generateSession = await remoteDataSource.deletePreConsultationSessionSlots(token,therapistId,day,startTime,endTime);
      return Right(generateSession);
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
