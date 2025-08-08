part of 'slots_bloc.dart';

sealed class SlotsEvent extends Equatable {
  const SlotsEvent();

  @override
  List<Object> get props => [];
}

/// Event to fetch the list of all slots.
class FetchSlotsEvent extends SlotsEvent {
  final String token;
  final String therapistId;
  final String sessionType;
  final String appointmentType;

  const FetchSlotsEvent({
    required this.token,
    required this.therapistId,
    required this.sessionType,
    required this.appointmentType,
  });

  @override
  List<Object> get props => [token, therapistId, sessionType, appointmentType];
}

/// Event to create a new slot.
class CreateSlotEvent extends SlotsEvent {
  final String token;
  final String therapistId;
  final int day;
  final String startTime;
  final String endTime;
  final String sessionType;
  final String appointmentType;

  const CreateSlotEvent({
    required this.token,
    required this.therapistId,
    required this.day,
    required this.startTime,
    required this.endTime,
    required this.sessionType,
    required this.appointmentType,
  });

  @override
  List<Object> get props => [token, therapistId, day, startTime, endTime, sessionType, appointmentType];
}

/// Event to delete an existing slot.
class DeleteSlotEvent extends SlotsEvent {
  final String token;
  final String therapistId;
  final int day;
  final String startTime;
  final String endTime;
  final String sessionType;
  final String appointmentType;

  const DeleteSlotEvent({
    required this.token,
    required this.therapistId,
    required this.day,
    required this.startTime,
    required this.endTime,
    required this.sessionType,
    required this.appointmentType,
  });

  @override
  List<Object> get props => [token, therapistId, day, startTime, endTime, sessionType, appointmentType];
}