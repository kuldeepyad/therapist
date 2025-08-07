part of 'delete_pre_consultation_session_bloc.dart';

sealed class DeletePreConsultationSessionEvent extends Equatable {
  const DeletePreConsultationSessionEvent();

  @override
  List<Object?> get props => [];
}

class GetDeletePreConsultationSessionEvent extends DeletePreConsultationSessionEvent {
  final String token;
  final String therapistId;
  final int day;
  final String startTime;
  final String endTime;

  const GetDeletePreConsultationSessionEvent({
    required this.token,
    required this.therapistId,
    required this.day,
    required this.startTime,
    required this.endTime,
  });

  @override
  List<Object?> get props => [token, therapistId,day,startTime,endTime];
}