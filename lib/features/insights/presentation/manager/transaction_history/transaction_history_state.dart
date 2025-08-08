part of 'transaction_history_bloc.dart';

sealed class TransactionHistoryState extends Equatable {
  const TransactionHistoryState();

  @override
  List<Object?> get props => [];
}

final class TransactionHistoryInitial extends TransactionHistoryState {}

class TransactionHistoryLoading extends TransactionHistoryState {}

class TransactionHistoryLoaded extends TransactionHistoryState {
  final List<TransactionEntity> transactions;

  const TransactionHistoryLoaded({required this.transactions});

  @override
  List<Object?> get props => [transactions];
}

class TransactionHistoryError extends TransactionHistoryState {
  final int statusCode;
  final String message;

  const TransactionHistoryError({required this.statusCode, required this.message});

  @override
  List<Object?> get props => [statusCode, message];
}