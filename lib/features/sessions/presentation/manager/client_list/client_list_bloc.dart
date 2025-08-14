
import 'package:bloc/bloc.dart';
import 'package:therapist/features/sessions/domain/use_cases/get_client_usecase.dart';
import 'package:therapist/features/sessions/presentation/manager/client_list/client_list_event.dart';
import 'package:therapist/features/sessions/presentation/manager/client_list/client_list_state.dart';

import '../../../../../core/utils/utils.dart';

class ClientListBloc extends Bloc<ClientListEvent, ClientListState> {
  final GetClientUseCase getClientUsecase;

  ClientListBloc({required this.getClientUsecase})
      : super(ClientListInitial()) {
    on<ClientListEvent>((event, emit) {});

    on<GetClientListEvent>(_onGetClientList);
  }

  Future<void> _onGetClientList(GetClientListEvent event,
      Emitter<ClientListState> emit) async {
    emit(ClientListLoading());
    final failureOrSuccess = await getClientUsecase(GetClientParams(token: event.token, therapistId: event.therapistId));

    failureOrSuccess.fold(
          (failure) => emit(ClientListError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
          (cliList) =>
          emit(ClientListSuccess(clientList: cliList)),
    );
  }
}