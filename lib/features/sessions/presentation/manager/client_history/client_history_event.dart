part of 'client_history_bloc.dart';

@immutable
sealed class ClientHistoryEvent extends Equatable{

  const ClientHistoryEvent();
  @override
  List<Object?> get props => [];
}

class GetClientHistoryEvent extends ClientHistoryEvent {
  final String token;
  final String clientId;

  const GetClientHistoryEvent({
    required this.token,
    required this.clientId,
  });

  @override
  List<Object?> get props => [token, clientId];
}
