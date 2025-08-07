
import 'package:dartz/dartz.dart';
import 'package:therapist/features/sessions/domain/entities/booking_history_entity.dart';

import '../../../../core/common/usecases/usecase.dart';
import '../../../../core/error/app_failures.dart';
import '../repositories/appointmet_repository.dart';

class GetBookingHistoryUsecase implements UseCase<List<BookingHistoryEntity>, GetAppointmentsParams> {
  final AppointmentRepository repository;

  GetBookingHistoryUsecase({required this.repository});

  @override
  Future<Either<Failure, List<BookingHistoryEntity>>> call(GetAppointmentsParams params) async {
    return await repository.getBookingHistoryList(params.token, params.clientId,);
  }
}

class GetAppointmentsParams {
  final String token;
  final String clientId;
  

  GetAppointmentsParams({
    required this.token,
    required this.clientId,
  });
}

