import 'package:dartz/dartz.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../repositories/therapist_repository.dart';

class BookAppointmentUsecase implements UseCase<String, BookAppointmentParams> {
  final TherapistRepository repository;

  BookAppointmentUsecase({required this.repository});

  @override
  Future<Either<Failure, String>> call(BookAppointmentParams params) async {
    return await repository.bookAppointment(
        params.token,
        params.userId,
        params.bookingDate,
        params.duration,
        params.bookingSlots,
        params.bookingType,
        params.therapistId,
    );
  }
}

class BookAppointmentParams {
  final String token;
  final String userId;
  final String bookingDate;
  final int duration;
  final List<Map<String, String>> bookingSlots;
  final String bookingType;
  final String therapistId;


  BookAppointmentParams({
    required this.token,
    required this.userId,
    required this.bookingDate,
    required this.duration,
    required this.bookingSlots,
    required this.bookingType,
    required this.therapistId,
  });
}
