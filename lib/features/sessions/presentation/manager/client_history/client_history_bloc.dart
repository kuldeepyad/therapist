import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:therapist/features/sessions/domain/entities/client_history_entity.dart';
import 'package:therapist/features/sessions/domain/use_cases/get_client_history_usecase.dart';

import '../../../../../core/utils/utils.dart';

part 'client_history_event.dart';
part 'client_history_state.dart';

class ClientHistoryBloc extends Bloc<ClientHistoryEvent, ClientHistoryState> {

  final GetClientHistoryUsecase getClientHistoryUsecase;

  ClientHistoryBloc({required this.getClientHistoryUsecase}) : super(ClientHistoryInitial()) {
    on<ClientHistoryEvent>((event, emit) {
    });
    on<GetClientHistoryEvent>(_onGetClientHistory);
  }
  Future<void> _onGetClientHistory(GetClientHistoryEvent event, Emitter<ClientHistoryState> emit) async {
    emit(ClientHistoryLoading());
    final failureOrSuccess = await getClientHistoryUsecase(
        ClientHistoryParams(token: event.token, clientId: event.clientId));

    failureOrSuccess.fold(
          (failure) => emit(ClientHistoryError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
          (clientHistory) => emit(ClientHistorySuccess( clientHistory: clientHistory)),
    );
  }
}
