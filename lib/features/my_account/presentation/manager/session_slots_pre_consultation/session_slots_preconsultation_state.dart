

import 'package:equatable/equatable.dart';

import 'package:therapist/features/my_account/domain/entities/session_entity.dart';

sealed class SessionSlotsPreconsultationState extends Equatable {
  const SessionSlotsPreconsultationState();

  @override
  List<Object> get props => [];
}

class SessionSlotsPreconsultationInitial extends SessionSlotsPreconsultationState {}

class SessionSlotsPreconsultationLoading extends SessionSlotsPreconsultationState {}

class SessionSlotsPreconsultationSuccess extends SessionSlotsPreconsultationState {
  final List<SessionSlotsEntity> sessionSlots;

  const SessionSlotsPreconsultationSuccess({required this.sessionSlots});

  @override
  List<Object> get props => [sessionSlots];
}

class SessionSlotsPreconsultationError extends SessionSlotsPreconsultationState {
  final int statusCode;
  final String message;

  const SessionSlotsPreconsultationError(
      {required this.statusCode, required this.message});

  @override
  List<Object> get props => [statusCode, message];
}