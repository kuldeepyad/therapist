import 'package:therapist/features/master/domain/entities/concern_entity.dart';
import 'package:therapist/features/master/domain/entities/expertise_entity.dart';
import 'package:therapist/features/master/domain/entities/speciality_entity.dart';
import 'package:therapist/features/master/domain/entities/state_entity.dart';
import 'package:therapist/features/master/domain/entities/user_type_entity.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/error/app_failures.dart';

abstract class MasterRepository {
  Future<Either<Failure, List<UserTypeEntity>>> getUserTypes(String token);

  Future<Either<Failure, List<ExpertiseEntity>>> getExpertise(String token);

  Future<Either<Failure, List<StateEntity>>> getStates(String token);

  Future<Either<Failure, List<SpecialityEntity>>> getSpeciality(String token);

  Future<Either<Failure, List<ConcernEntity>>> getConcerns(
      String userType, String token);
}
