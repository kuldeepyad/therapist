import 'package:equatable/equatable.dart';

sealed class GenerateSessionSlotsEvent extends Equatable {
  const GenerateSessionSlotsEvent();

  @override
  List<Object?> get props => [];
}

class GetGenerateSessionSlotsEvent extends GenerateSessionSlotsEvent {
  final String token;
  final String therapistId;
  final int day;
  final String startTime;
  final String endTime;
  final bool affordable;

  const GetGenerateSessionSlotsEvent({
    required this.day,
    required this.startTime,
    required this.endTime,
    required this.token,
    required this.therapistId,
    required this.affordable,
  });

  @override
  List<Object?> get props => [token,therapistId,day,startTime,endTime];
}

class GetDeleteSessionSlotsEvent extends GenerateSessionSlotsEvent {
  final String token;
  final String therapistId;
  final int day;
  final String startTime;
  final String endTime;

  const GetDeleteSessionSlotsEvent({
    required this.day,
    required this.startTime,
    required this.endTime,
    required this.token,
    required this.therapistId,
  });

  @override
  List<Object?> get props => [token,therapistId,day,startTime,endTime];
}
