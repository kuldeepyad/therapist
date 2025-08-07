
import 'package:equatable/equatable.dart';
import 'package:therapist/features/my_account/domain/entities/session_entity.dart';

sealed class SessionSlotsState extends Equatable {
  const SessionSlotsState();

  @override
  List<Object> get props => [];
}

class SessionSlotsInitial extends SessionSlotsState {}

class SessionSlotsLoading extends SessionSlotsState {}

class SessionSlotsSuccess extends SessionSlotsState {
  final List<SessionSlotsEntity> sessionSlots;

  const SessionSlotsSuccess({required this.sessionSlots});

  @override
  List<Object> get props => [sessionSlots];
}

class SessionSlotsError extends SessionSlotsState {
  final int statusCode;
  final String message;

  const SessionSlotsError(
      {required this.statusCode, required this.message});

  @override
  List<Object> get props => [statusCode, message];
}