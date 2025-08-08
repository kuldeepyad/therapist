import 'package:dartz/dartz.dart';

import 'package:therapist/core/error/app_failures.dart';

import 'package:therapist/features/insights/domain/entities/appointment_graph_entity.dart';
import 'package:therapist/features/insights/domain/entities/live_chat_graph_entity.dart';
import 'package:therapist/features/insights/domain/entities/transaction_entity.dart';

import '../../../../core/error/app_exceptions.dart';
import '../../domain/repositories/insights_repository.dart';
import '../data_sources/insights_remort_data_souce.dart';

class AppointmentGraphRepositoryImpl implements InsightsRepository {
  final InsightsRemoteDataSource remoteDataSource;

  AppointmentGraphRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, AppointmentGraphEntity>> getGraphAppointmentData(String token) async{
    try {
      final appointmentGraphData = await remoteDataSource.getAppointmentGraph(token);
      return Right(appointmentGraphData);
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
  Future<Either<Failure, LiveChatGraphEntity>> getGraphLiveData(String token) async {
    try {
      final liveChatGraph = await remoteDataSource.getLiveChatGraph(token);
      return Right(liveChatGraph);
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
  Future<Either<Failure, List<TransactionEntity>>> getTransactionHistoryForTherapist(String token, String startDate, String endDate)async {
    try {
      final data = await remoteDataSource.getTransactionHistoryForTherapist(token,startDate,endDate);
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