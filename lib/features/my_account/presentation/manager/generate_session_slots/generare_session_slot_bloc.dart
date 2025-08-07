import 'package:bloc/bloc.dart';
import 'package:therapist/features/my_account/domain/use_cases/delete_session_slot_usecase.dart';
import 'package:therapist/features/my_account/domain/use_cases/generate_session_slots_usercase.dart';
import 'package:therapist/features/my_account/presentation/manager/generate_session_slots/generat_session_slot_state.dart';

import '../../../../../core/utils/utils.dart';
import '../../../domain/use_cases/generate_session_slots_in_person_usecase.dart';
import '../../../domain/use_cases/generate_session_slots_pre_consultation_usecase.dart';
import 'generat_session_slot_event.dart';

class GenerateSessionSlotsBloc
    extends Bloc<GenerateSessionSlotsEvent, GenerateSessionSlotsState> {
  final GetGenerateSessionSlotsUsecase getConcernTherapistUsecase;
  final GetDeleteSessionSlotsUsecase getDeleteSessionSlotsUsecase;


  GenerateSessionSlotsBloc(
      {required this.getConcernTherapistUsecase, required this.getDeleteSessionSlotsUsecase})
      : super(GenerateSessionSlotsInitial()) {
    on<GenerateSessionSlotsEvent>((event, emit) {});
    on<GetGenerateSessionSlotsEvent>(_onGenerateSessionSlots);
    on<GetDeleteSessionSlotsEvent>(_onDeleteSessionSlots);
  }

  Future<void> _onGenerateSessionSlots(GetGenerateSessionSlotsEvent event, Emitter<GenerateSessionSlotsState> emit) async {
    emit(GenerateSessionSlotsLoading());
    final failureOrSuccess = await getConcernTherapistUsecase(
        GenerateSessionSlotsParams(
            token: event.token,
            therapistId: event.therapistId,
            day: event.day,
            startTime: event.startTime,
            endTime: event.endTime,
            affordable: event.affordable));

    failureOrSuccess.fold(
      (failure) => emit(GenerateSessionSlotsError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
      (_) => emit(GenerateSessionSlotsSuccess()),
    );
  }







  Future<void> _onDeleteSessionSlots(GetDeleteSessionSlotsEvent event,
      Emitter<GenerateSessionSlotsState> emit) async {
    emit(GenerateSessionSlotsLoading());
    final failureOrSuccess = await getDeleteSessionSlotsUsecase(
        DeleteSessionSlotsParams(
            token: event.token,
            therapistId: event.therapistId,
            day: event.day,
            startTime: event.startTime,
            endTime: event.endTime));





    failureOrSuccess.fold(
      (failure) => emit(GenerateSessionSlotsError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
      (_) => emit(DeleteSessionSlotsSuccess()),
    );
  }
}
