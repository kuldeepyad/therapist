import 'package:equatable/equatable.dart';
import 'package:therapist/features/my_account/domain/entities/session_entity.dart';



sealed class SessionSlotsInPersonState extends Equatable {
  const SessionSlotsInPersonState();

  @override
  List<Object> get props => [];
}

class SessionSlotsInPersonInitial extends SessionSlotsInPersonState {}

class SessionSlotsInPersonLoading extends SessionSlotsInPersonState {}

class SessionSlotsInPersonSuccess extends SessionSlotsInPersonState {
  final List<SessionSlotsEntity> sessionSlots;

  const SessionSlotsInPersonSuccess({required this.sessionSlots});

  @override
  List<Object> get props => [sessionSlots];
}

class SessionSlotsInPersonError extends SessionSlotsInPersonState {
  final int statusCode;
  final String message;

  const SessionSlotsInPersonError(
      {required this.statusCode, required this.message});

  @override
  List<Object> get props => [statusCode, message];
}