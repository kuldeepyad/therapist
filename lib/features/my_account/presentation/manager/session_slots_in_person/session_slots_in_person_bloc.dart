import 'package:bloc/bloc.dart';
import 'package:therapist/features/my_account/presentation/manager/session_slots_in_person/session_slots_in_person_event.dart';
import 'package:therapist/features/my_account/presentation/manager/session_slots_in_person/session_slots_in_person_state.dart';

import '../../../../../core/utils/utils.dart';
import '../../../domain/use_cases/get_session_slots_in_person_usecase.dart';



class SessionSlotsInPersonBloc extends Bloc<SessionSlotsInPersonEvent, SessionSlotsInPersonState> {
  final GetSessionSlotsInPersonUsecase getConcernTherapistUsecase;

  SessionSlotsInPersonBloc({required this.getConcernTherapistUsecase})
      : super(SessionSlotsInPersonInitial()) {
    on<SessionSlotsInPersonEvent>((event, emit) {});

    on<GetSessionSlotsInPersonEvent>(_onGetSessionSlots);
  }

  Future<void> _onGetSessionSlots(GetSessionSlotsInPersonEvent event,
      Emitter<SessionSlotsInPersonState> emit) async {
    emit(SessionSlotsInPersonLoading());
    final failureOrSuccess = await getConcernTherapistUsecase(
        GetConcernTherapistParams(
            token: event.token, therapistId: event.therapistId, priceType: event.priceType));

    failureOrSuccess.fold(
          (failure) => emit(SessionSlotsInPersonError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
          (therapists) => emit(SessionSlotsInPersonSuccess(sessionSlots: therapists)),
    );
  }
}