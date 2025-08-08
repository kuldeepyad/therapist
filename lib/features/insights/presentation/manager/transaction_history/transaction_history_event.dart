part of 'transaction_history_bloc.dart';

sealed class TransactionHistoryEvent extends Equatable {
  const TransactionHistoryEvent();

  @override
  List<Object?> get props => [];
}

class FetchTransactionHistoryEvent extends TransactionHistoryEvent {
  final String token;
  final String startDate;
  final String endDate;

  const FetchTransactionHistoryEvent({
    required this.token,
    required this.startDate,
    required this.endDate,
  });

  @override
  List<Object?> get props => [token, startDate, endDate];
}