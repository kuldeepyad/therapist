import 'package:dartz/dartz.dart';
import 'package:therapist/core/error/app_failures.dart';
import 'package:therapist/features/sessions/data/models/client_history_modle.dart';
import 'package:therapist/features/sessions/domain/entities/appointment_entity.dart';
import 'package:therapist/features/sessions/domain/entities/booking_history_entity.dart';
import 'package:therapist/features/sessions/domain/entities/refer_entity.dart';
import 'package:therapist/features/sessions/domain/entities/session_notes_entity.dart';
import 'package:therapist/features/sessions/domain/entities/user_entity.dart';

import '../../../../core/error/app_exceptions.dart';
import '../../domain/repositories/appointmet_repository.dart';
import '../data_sources/appointment_remote_data_source.dart';

class AppointmentRepositoryImpl implements AppointmentRepository {
  final AppointmentRemoteDataSource remoteDataSource;

  AppointmentRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<UserEntity>>> getClientLis(String token,String therapistId) async {
    try {
      final clientList = await remoteDataSource.getClientList(token,therapistId);
      return Right(clientList);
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
  Future<Either<Failure, List<ReferEntity>>> getReferLis(String token) async {
    try {
      final referList = await remoteDataSource.getReferList(token);
      return Right(referList);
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
  Future<Either<Failure, List<BookingHistoryEntity>>> getBookingHistoryList(
      String token, String clientId) async {
    try {
      final bookingHistoryList =
          await remoteDataSource.getBookingHistoryList(token, clientId);
      return Right(bookingHistoryList);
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
  Future<Either<Failure, List<SessionNotesEntity>>> getSessionNotes(
      String token, String clientId, String therapistId) async {
    try {
      final sessionNotesList =
          await remoteDataSource.getSessionNotes(token, clientId, therapistId);
      return Right(sessionNotesList);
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
  Future<Either<Failure, ClientHistoryModel>> getClientHistory(
      String token, String clientId) async {
    try {
      final clientHist =
          await remoteDataSource.getClientHistory(token, clientId);
      return Right(clientHist);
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
  Future<Either<Failure, UserEntity>> getUser(
      String token, String userId) async {
    try {
      final user = await remoteDataSource.getUser(token, userId);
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
  Future<Either<Failure, List<SessionNotesEntity>>>
      getSessionNotesByAppointment(String token, String appointmentId) async {
    try {
      final user = await remoteDataSource.getSessionNotesByAppointment(
          token, appointmentId);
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
  Future<Either<Failure, AppointmentEntity>> getAppointmentDetail(
      String token, String appointmentId) async {
    try {
      final data =
          await remoteDataSource.getAppointmentDetail(token, appointmentId);
      return Right(data);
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
  Future<Either<Failure, List<AppointmentEntity>>> getCancelledAppointments(
      String token, String therapistId) async {
    try {
      final data =
          await remoteDataSource.getCancelledAppointments(token, therapistId);
      return Right(data);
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
  Future<Either<Failure, List<AppointmentEntity>>> getCompletedAppointments(
      String token, String therapistId) async {
    try {
      final data =
          await remoteDataSource.getCompletedAppointments(token, therapistId);
      return Right(data);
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
  Future<Either<Failure, List<AppointmentEntity>>> getUpcomingAppointments(
      String token, String therapistId) async {
    try {
      final data =
          await remoteDataSource.getUpcomingAppointments(token, therapistId);
      return Right(data);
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
