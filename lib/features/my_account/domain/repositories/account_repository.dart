
import 'package:dartz/dartz.dart';
import 'package:therapist/features/my_account/domain/entities/all_slots_entity.dart';

import '../../../../core/error/app_failures.dart';
import '../../../auth/domain/entities/therapist_entity.dart';
import '../entities/session_entity.dart';
import '../use_cases/create_slots_usecase.dart';
import '../use_cases/delete_slots_usecase.dart';
import '../use_cases/get_slots_usecase.dart';
import '../use_cases/update_therapist_usecase.dart';

abstract class AccountRepository {
  Future<Either<Failure, TherapistEntity>> updateTherapistProfile(UpdateTherapistParams params);
  Future<Either<Failure, TherapistEntity>> getTherapist(String token,String therapistId);


  Future<Either<Failure, AllSlotsEntity>> getSlots(GetSlotsParams params);
  Future<Either<Failure, void>> deleteSlots(DeleteSlotsParams params);
  Future<Either<Failure, void>> createSlots(CreateSlotsParams params);





  Future<Either<Failure, SessionPricingEntity>> getConsultantPricing(String token,String id);




}
