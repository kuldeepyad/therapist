part of 'chat_session_bloc.dart';

sealed class ChatSessionState extends Equatable {
  const ChatSessionState();

  @override
  List<Object> get props => [];
}

class ChatSessionInitial extends ChatSessionState {}

class ChatSessionLoading extends ChatSessionState {}

class ChatSessionStarted extends ChatSessionState {
  final String sessionId;

  const ChatSessionStarted({required this.sessionId});

  @override
  List<Object> get props => [sessionId];
}

class ChatSessionEnded extends ChatSessionState {}

class ChatSessionError extends ChatSessionState {
  final int statusCode;
  final String message;

  const ChatSessionError({required this.statusCode, required this.message});

  @override
  List<Object> get props => [statusCode, message];
}
