part of 'client_history_bloc.dart';

@immutable
sealed class ClientHistoryState extends Equatable{
  const ClientHistoryState();

  @override
  List<Object> get props => [];
}

final class ClientHistoryInitial extends ClientHistoryState {}

class ClientHistoryLoading extends ClientHistoryState {}

class ClientHistorySuccess extends ClientHistoryState {
  final ClientHistoryEntity clientHistory;

  const ClientHistorySuccess({required this.clientHistory});

  @override
  List<Object> get props => [clientHistory];
}

class ClientHistoryError extends ClientHistoryState {
  final int statusCode;
  final String message;

  const ClientHistoryError(
      {required this.statusCode, required this.message});

  @override
  List<Object> get props => [statusCode, message];
}

