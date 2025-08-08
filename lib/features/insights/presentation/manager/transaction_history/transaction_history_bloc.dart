import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../../core/utils/utils.dart';
import '../../../domain/entities/transaction_entity.dart';
import '../../../domain/use_cases/transaction_history_usecase.dart';

part 'transaction_history_event.dart';
part 'transaction_history_state.dart';

class TransactionHistoryBloc
    extends Bloc<TransactionHistoryEvent, TransactionHistoryState> {
  final TransactionHistoryUsecase transactionHistoryUsecase;

  TransactionHistoryBloc({required this.transactionHistoryUsecase})
      : super(TransactionHistoryInitial()) {
    on<FetchTransactionHistoryEvent>(_onFetchTransactionHistoryEvent);
  }

  FutureOr<void> _onFetchTransactionHistoryEvent(
      FetchTransactionHistoryEvent event,
      Emitter<TransactionHistoryState> emit) async {
    emit(TransactionHistoryLoading());

    final failureOrTransactions = await transactionHistoryUsecase(
      TransactionHistoryParams(
        token: event.token,
        startDate: event.startDate,
        endDate: event.endDate,
      ),
    );

    failureOrTransactions.fold(
      (failure) => emit(TransactionHistoryError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
      (transactions) =>
          emit(TransactionHistoryLoaded(transactions: transactions)),
    );
  }
}
