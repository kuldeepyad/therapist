part of 'live_chat_graph_bloc.dart';

sealed class LiveChatGraphEvent extends Equatable {
  const LiveChatGraphEvent();

  @override
  List<Object?> get props => [];
}

class GetLiveChatGraph extends LiveChatGraphEvent {
  final String token;

  const GetLiveChatGraph({
    required this.token,
  });

  @override
  List<Object?> get props => [token];
}
