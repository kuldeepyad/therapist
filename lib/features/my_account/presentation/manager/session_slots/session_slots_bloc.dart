
import 'package:bloc/bloc.dart';
import 'package:therapist/features/my_account/presentation/manager/session_slots/sessio_slots_event.dart';
import 'package:therapist/features/my_account/presentation/manager/session_slots/session_slots_state.dart';

import '../../../../../core/utils/utils.dart';
import '../../../domain/use_cases/get_session_slots_usecase.dart';

class SessionSlotsBloc
    extends Bloc<SessionSlotsEvent, SessionSlotsState> {
  final GetSessionSlotsUsecase getConcernTherapistUsecase;

  SessionSlotsBloc({required this.getConcernTherapistUsecase})
      : super(SessionSlotsInitial()) {
    on<SessionSlotsEvent>((event, emit) {});

    on<GetSessionSlotsEvent>(_onGetSessionSlots);
  }

  Future<void> _onGetSessionSlots(GetSessionSlotsEvent event,
      Emitter<SessionSlotsState> emit) async {
    emit(SessionSlotsLoading());
    final failureOrSuccess = await getConcernTherapistUsecase(
        GetConcernTherapistParams(
            token: event.token, therapistId: event.therapistId, priceType: event.priceType));

    failureOrSuccess.fold(
          (failure) => emit(SessionSlotsError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
          (therapists) => emit(SessionSlotsSuccess(sessionSlots: therapists)),
    );
  }
}