
import 'package:dartz/dartz.dart';
import 'package:therapist/features/my_account/data/data_sources/account_remote_data_source.dart';
import 'package:therapist/features/my_account/domain/entities/all_slots_entity.dart';
import 'package:therapist/features/my_account/domain/entities/session_entity.dart';
import 'package:therapist/features/my_account/domain/use_cases/create_slots_usecase.dart';
import 'package:therapist/features/my_account/domain/use_cases/delete_slots_usecase.dart';
import 'package:therapist/features/my_account/domain/use_cases/get_slots_usecase.dart';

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
  Future<Either<Failure, void>> createSlots(CreateSlotsParams params) async {
    try {
      final therapist = await remoteDataSource.createSlots(params);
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
  Future<Either<Failure, void>> deleteSlots(DeleteSlotsParams params) async {
    try {
      final therapist = await remoteDataSource.deleteSlots(params);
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
  Future<Either<Failure, AllSlotsEntity>> getSlots(GetSlotsParams params) async {
    try {
      final therapist = await remoteDataSource.getSlots(params);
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
  Future<Either<Failure, SessionPricingEntity>> getConsultantPricing(String token, String id) async{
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



}
