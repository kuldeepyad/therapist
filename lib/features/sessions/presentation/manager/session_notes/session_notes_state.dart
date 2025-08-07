import 'package:equatable/equatable.dart';
import 'package:therapist/features/sessions/domain/entities/session_notes_entity.dart';

sealed class SessionNotesState extends Equatable {
  const SessionNotesState();
  @override
  List<Object> get props => [];
}

class SessionNotesInitial extends SessionNotesState {}

class SessionNotesLoading extends SessionNotesState {}

class SessionNotesSuccess extends SessionNotesState {
  final List<SessionNotesEntity> sessionNotes;

  const SessionNotesSuccess({required this.sessionNotes});

  @override
  List<Object> get props => [sessionNotes];
}

class SessionNotesError extends SessionNotesState {
  final int statusCode;
  final String message;

  const SessionNotesError(
      {required this.statusCode, required this.message});

  @override
  List<Object> get props => [statusCode, message];
}