import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

import '../../../../../core/utils/utils.dart';
import '../../../domain/use_cases/generate_session_slots_pre_consultation_usecase.dart';
import '../../../domain/use_cases/get_session_slots_pre_consultation_usecase.dart';

part 'generate_session_slots_pre_consultation_event.dart';
part 'generate_session_slots_pre_consultation_state.dart';


class GenerateSessionSlotsPreConsultationBloc extends Bloc<GenerateSessionSlotsPreConsultationEvent, GenerateSessionSlotsPreConsultationState> {
  final GetGenerateSessionSlotsPreConsultationUsecase getConcernTherapistUsecase;

  GenerateSessionSlotsPreConsultationBloc({required this.getConcernTherapistUsecase})
      : super(GenerateSessionSlotsPreConsultationInitial()) {
    on<GenerateSessionSlotsPreConsultationEvent>((event, emit) {});

    on<GetGenerateSessionSlotsPreConsultationEvent>(_onGetSessionSlots);
  }

  Future<void> _onGetSessionSlots(GetGenerateSessionSlotsPreConsultationEvent event,
      Emitter<GenerateSessionSlotsPreConsultationState> emit) async {
    emit(GenerateSessionSlotsPreConsultationLoading());
    final failureOrSuccess = await getConcernTherapistUsecase(
        GenerateSessionSlotsParams2(token: event.token, therapistId: event.therapistId, day: event.day, startTime: event.startTime, endTime: event.endTime, affordable: event.affordable));

    failureOrSuccess.fold(
          (failure) => emit(GenerateSessionSlotsPreConsultationError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
          (therapists) => emit(GenerateSessionSlotsPreConsultationSuccess()),
    );
  }
}