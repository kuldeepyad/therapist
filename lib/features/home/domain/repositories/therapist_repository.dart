
import 'package:dartz/dartz.dart';

import '../../../../core/error/app_failures.dart';
import '../entities/all_user_entity.dart';
import '../entities/earning_enitity.dart';
import '../entities/session_slots_entity.dart';

abstract class TherapistRepository {

  Future<Either<Failure, String>> bookAppointment(
      String token,
      String userId,
      String bookingDate,
      int duration,
      List<Map<String, String>> bookingSlots,
      String bookingType,
      String therapistId,
      );

  Future<Either<Failure, SessionSlotsEntity>> getPreconsultationSlots(
      String token, String date);

  Future<Either<Failure, SessionSlotsEntity>> getSessionSlots(
      String token, String therapistId,String date);

  Future<Either<Failure, List<AllUserEntity>>> getAllUsers(String token);

  Future<Either<Failure, EarningEntity>> getEarningAndCounts(String token,String endDate,String startDate, String therapistId,);
}
