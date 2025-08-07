
import 'package:bloc/bloc.dart';
import 'package:therapist/features/sessions/domain/use_cases/get_refer_usecase.dart';
import 'package:therapist/features/sessions/presentation/manager/refer_list/refer_list_event.dart';
import 'package:therapist/features/sessions/presentation/manager/refer_list/refer_list_state.dart';

import '../../../../../core/utils/utils.dart';

class ReferListBloc extends Bloc<ReferListEvent, ReferListState> {
  final GetReferUseCase getReferUsecase;

  ReferListBloc({required this.getReferUsecase})
      : super(ReferListInitial()) {
    on<ReferListEvent>((event, emit) {});

    on<GetReferListEvent>(_onGetClientList);
  }

  Future<void> _onGetClientList(GetReferListEvent event,
      Emitter<ReferListState> emit) async {
    emit(ReferListLoading());
    final failureOrSuccess = await getReferUsecase(event.token);

    failureOrSuccess.fold(
          (failure) => emit(ReferListError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
          (refList) =>
          emit(ReferListSuccess(referList: refList)),
    );
  }
}