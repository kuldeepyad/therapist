import 'package:dartz/dartz.dart';
import 'package:therapist/features/sessions/domain/entities/refer_entity.dart';

import '../../../../core/error/app_failures.dart';
import '../../data/models/client_history_modle.dart';
import '../entities/appointment_entity.dart';
import '../entities/booking_history_entity.dart';
import '../entities/session_notes_entity.dart';
import '../entities/user_entity.dart';

abstract class AppointmentRepository {
  Future<Either<Failure, List<AppointmentEntity>>> getUpcomingAppointments(
      String token, String therapistId);
  Future<Either<Failure, List<AppointmentEntity>>> getCompletedAppointments(
      String token, String therapistId);
  Future<Either<Failure, List<AppointmentEntity>>> getCancelledAppointments(
      String token, String therapistId);
  Future<Either<Failure, AppointmentEntity>> getAppointmentDetail(String token, String appointmentId);

  Future<Either<Failure, List<UserEntity>>> getClientLis(String token,String therapistId);

  Future<Either<Failure, List<ReferEntity>>> getReferLis(String token);

  Future<Either<Failure, List<BookingHistoryEntity>>> getBookingHistoryList(
      String token, String clientId);

  Future<Either<Failure, List<SessionNotesEntity>>> getSessionNotes(
      String token, String clientId, String therapistId);

  Future<Either<Failure, List<SessionNotesEntity>>>
      getSessionNotesByAppointment(String token, String appointmentId);

  Future<Either<Failure, ClientHistoryModel>> getClientHistory(
      String token, String clientId);

  Future<Either<Failure, UserEntity>> getUser(String token, String userId);
}
