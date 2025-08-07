
import 'package:dartz/dartz.dart';

import '../../../../core/error/app_failures.dart';
import '../../../auth/domain/entities/therapist_entity.dart';
import '../entities/session_entity.dart';
import '../use_cases/update_therapist_usecase.dart';

abstract class AccountRepository {
  Future<Either<Failure, TherapistEntity>> updateTherapistProfile(UpdateTherapistParams params);
  Future<Either<Failure, TherapistEntity>> getTherapist(String token,String therapistId);

  Future<Either<Failure, PricingEntity>> getConsultantPricing(String token,String id);

  Future<Either<Failure, void>> generateSessionSlots(String token, String therapistId,int day,String startTime, String endTime,bool affordable);
  Future<Either<Failure, void>> generateTherapistInPersonSlots(String token, String therapistId,int day,String startTime, String endTime,bool affordable);
  Future<Either<Failure, void>> generateTherapistPreconsultationSlots(String token, String therapistId,int day,String startTime, String endTime,bool affordable);

  Future<Either<Failure, void>> deleteSessionSlots(String token, String therapistId,int day,String startTime, String endTime);
  Future<Either<Failure, void>> deleteInPersonSessionSlots(String token, String therapistId,int day,String startTime, String endTime);
  Future<Either<Failure, void>> deletePreConsultationSessionSlots(String token, String therapistId,int day,String startTime, String endTime);

  Future<Either<Failure, List<SessionSlotsEntity>>> getSessionSlots(String token,String therapistId,bool priceType);
  Future<Either<Failure, List<SessionSlotsEntity>>> getSessionSlotsInPerson(String token,String therapistId,bool priceType);
  Future<Either<Failure, List<SessionSlotsEntity>>> getSessionSlotsPreConsultation(String token,String therapistId,bool priceType);


}
