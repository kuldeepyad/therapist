import 'package:therapist/core/error/app_failures.dart';
import 'package:therapist/features/master/data/data_sources/master_remote_data_source.dart';
import 'package:therapist/features/master/domain/entities/concern_entity.dart';
import 'package:therapist/features/master/domain/entities/expertise_entity.dart';
import 'package:therapist/features/master/domain/entities/speciality_entity.dart';
import 'package:therapist/features/master/domain/entities/state_entity.dart';
import 'package:therapist/features/master/domain/entities/user_type_entity.dart';
import 'package:therapist/features/master/domain/repositories/master_repository.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/error/app_exceptions.dart';

class MasterRepositoryImpl implements MasterRepository {
  final MasterRemoteDataSource remoteDataSource;

  MasterRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<ConcernEntity>>> getConcerns(
      String userType, String token) async {
    try {
      final data = await remoteDataSource.getConcerns(userType, token);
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
  Future<Either<Failure, List<UserTypeEntity>>> getUserTypes(
      String token) async {
    try {
      final data = await remoteDataSource.getUserTypes(token);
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
  Future<Either<Failure, List<ExpertiseEntity>>> getExpertise(
      String token) async {
    try {
      final data = await remoteDataSource.getExpertise(token);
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
  Future<Either<Failure, List<SpecialityEntity>>> getSpeciality(
      String token) async {
    try {
      final data = await remoteDataSource.getSpeciality(token);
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
  Future<Either<Failure, List<StateEntity>>> getStates(String token) async {
    try {
      final data = await remoteDataSource.getStates(token);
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
