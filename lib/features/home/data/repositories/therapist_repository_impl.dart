
import 'package:dartz/dartz.dart';
import 'package:therapist/features/home/domain/entities/earning_enitity.dart';

import '../../../../core/error/app_exceptions.dart';
import '../../../../core/error/app_failures.dart';
import '../../domain/entities/all_user_entity.dart';
import '../../domain/entities/session_slots_entity.dart';
import '../../domain/repositories/therapist_repository.dart';
import '../data_sources/therapist_remote_data_source.dart';

class TherapistRepositoryImpl implements TherapistRepository {
  final TherapistRemoteDataSource remoteDataSource;

  TherapistRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, SessionSlotsEntity>> getSessionSlots(
      String token, String therapistId, String date) async {
    try {
      final therapist = await remoteDataSource.getSessionSlots(token, therapistId, date);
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
  Future<Either<Failure, SessionSlotsEntity>> getPreconsultationSlots(String token, String date) async {
    try {
      final therapist =
          await remoteDataSource.getPreconsultationSlots(token, date);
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
  Future<Either<Failure, String>> bookAppointment(String token, String userId,  String bookingDate, int duration, List<Map<String, String>> bookingSlots, String bookingType,String therapistId) async {
    try {
      final therapist = await remoteDataSource.bookAppointment(
        token,
        userId,
        bookingDate,
        duration,
        bookingSlots,
        bookingType,
        therapistId,
      );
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
  Future<Either<Failure, List<AllUserEntity>>> getAllUsers(String token) async{
    try {
      final therapist = await remoteDataSource.getAllUsers(token);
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
  Future<Either<Failure, EarningEntity>> getEarningAndCounts(String token, String endDate, String startDate, String therapistId) async {
    try {
      final earningsCount = await remoteDataSource.getEarningAndCounts(token,endDate,startDate,therapistId);
      return Right(earningsCount);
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
