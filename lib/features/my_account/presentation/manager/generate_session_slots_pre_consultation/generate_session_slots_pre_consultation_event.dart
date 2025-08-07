part of 'generate_session_slots_pre_consultation_bloc.dart';

sealed class GenerateSessionSlotsPreConsultationEvent extends Equatable {
  const GenerateSessionSlotsPreConsultationEvent();

  @override
  List<Object?> get props => [];
}

class GetGenerateSessionSlotsPreConsultationEvent extends GenerateSessionSlotsPreConsultationEvent {
  final String token;
  final String therapistId;
  final int day;
  final String startTime;
  final String endTime;
  final bool affordable;

  const GetGenerateSessionSlotsPreConsultationEvent({
    required this.token,
    required this.therapistId,
    required this.day,
    required this.startTime,
    required this.endTime,
    required this.affordable,
  });

  @override
  List<Object?> get props => [token, therapistId,day,startTime,endTime,affordable];
}