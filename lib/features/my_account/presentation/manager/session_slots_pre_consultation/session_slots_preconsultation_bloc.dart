import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';
import 'package:therapist/features/my_account/presentation/manager/session_slots_pre_consultation/session_slots_preconsultation_event.dart';
import 'package:therapist/features/my_account/presentation/manager/session_slots_pre_consultation/session_slots_preconsultation_state.dart';

import '../../../../../core/utils/utils.dart';
import '../../../../home/domain/entities/session_slots_entity.dart';
import '../../../domain/use_cases/get_session_slots_pre_consultation_usecase.dart';

class SessionSlotsPreconsultationBloc extends Bloc<SessionSlotsPreconsultationEvent, SessionSlotsPreconsultationState> {
  final GetSessionSlotsPreConsultationUsecase getConcernTherapistUsecase;

  SessionSlotsPreconsultationBloc({required this.getConcernTherapistUsecase})
      : super(SessionSlotsPreconsultationInitial()) {
    on<SessionSlotsPreconsultationEvent>((event, emit) {});

    on<GetSessionSlotsPreconsultationEvent>(_onGetSessionSlots);
  }

  Future<void> _onGetSessionSlots(GetSessionSlotsPreconsultationEvent event,
      Emitter<SessionSlotsPreconsultationState> emit) async {
    emit(SessionSlotsPreconsultationLoading());
    final failureOrSuccess = await getConcernTherapistUsecase(
        GetGenerateSessionSlotsPreConsultParams(
            token: event.token, therapistId: event.therapistId, priceType: event.priceType));

    failureOrSuccess.fold(
          (failure) => emit(SessionSlotsPreconsultationError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
          (therapists) => emit(SessionSlotsPreconsultationSuccess(sessionSlots: therapists)),
    );
  }
}