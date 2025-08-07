part of 'generate_session_slots_in_person_bloc.dart';

sealed class GenerateSessionSlotsInPersonEvent extends Equatable {
  const GenerateSessionSlotsInPersonEvent();

  @override
  List<Object?> get props => [];
}

class GetGenerateSessionSlotsInPersonEvent extends GenerateSessionSlotsInPersonEvent {
  final String token;
  final String therapistId;
  final int day;
  final String startTime;
  final String endTime;
  final bool affordable;

  const GetGenerateSessionSlotsInPersonEvent({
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