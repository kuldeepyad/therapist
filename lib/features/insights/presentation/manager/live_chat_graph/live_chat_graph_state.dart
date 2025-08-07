part of 'live_chat_graph_bloc.dart';

sealed class LiveChatGraphState extends Equatable {
  const LiveChatGraphState();

  @override
  List<Object> get props => [];
}

class LiveChatGraphInitial extends LiveChatGraphState {}

class LiveChatGraphLoading extends LiveChatGraphState {}

class LiveChatGraphSuccess extends LiveChatGraphState {
  final LiveChatGraphEntity liveChatGraph;

  const LiveChatGraphSuccess({required this.liveChatGraph});

  @override
  List<Object> get props => [liveChatGraph];
}

class LiveChatGraphError extends LiveChatGraphState {
  final int statusCode;
  final String message;

  const LiveChatGraphError({required this.statusCode, required this.message});

  @override
  List<Object> get props => [statusCode, message];
}
