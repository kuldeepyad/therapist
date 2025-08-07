import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

import '../../../../../core/utils/utils.dart';
import '../../../domain/use_cases/delete_pre_consultation_session_slot_usecase.dart';

part 'delete_pre_consultation_session_event.dart';
part 'delete_pre_consultation_session_state.dart';

class DeletePreConsultationSessionBloc extends Bloc<DeletePreConsultationSessionEvent, DeletePreConsultationSessionState> {
  final DeletePreConsultationSessionSlotsUsecase getConcernTherapistUsecase;

  DeletePreConsultationSessionBloc({required this.getConcernTherapistUsecase})
      : super(DeleteSessionSlotsPreConsultationInitial()) {
    on<DeletePreConsultationSessionEvent>((event, emit) {});

    on<GetDeletePreConsultationSessionEvent>(_onGetSessionSlots);
  }

  Future<void> _onGetSessionSlots(GetDeletePreConsultationSessionEvent event,
      Emitter<DeletePreConsultationSessionState> emit) async {
    emit(DeleteSessionSlotsPreConsultationLoading());
    final failureOrSuccess = await getConcernTherapistUsecase(
        DeletePreConsultationSlotsParams(token: event.token, therapistId: event.therapistId, day: event.day, startTime: event.startTime, endTime: event.endTime));

    failureOrSuccess.fold(
          (failure) => emit(DeleteSessionSlotsPreConsultationError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
          (therapists) => emit(DeleteSessionSlotsPreConsultationSuccess()),
    );
  }
}