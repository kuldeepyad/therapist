import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

import '../../../../../core/utils/utils.dart';
import '../../../domain/use_cases/generate_session_slots_in_person_usecase.dart';

part 'generate_session_slots_in_person_event.dart';
part 'generate_session_slots_in_person_state.dart';

class GenerateSessionSlotsInPersonBloc extends Bloc<GenerateSessionSlotsInPersonEvent, GenerateSessionSlotsInPersonState> {
  final GetGenerateSessionSlotsInPersonUsecase getConcernTherapistUsecase;

  GenerateSessionSlotsInPersonBloc({required this.getConcernTherapistUsecase})
      : super(GenerateSessionSlotsInPersonInitial()) {
    on<GenerateSessionSlotsInPersonEvent>((event, emit) {});

    on<GetGenerateSessionSlotsInPersonEvent>(_onGetSessionSlots);
  }

  Future<void> _onGetSessionSlots(GetGenerateSessionSlotsInPersonEvent event,
      Emitter<GenerateSessionSlotsInPersonState> emit) async {
    emit(GenerateSessionSlotsInPersonLoading());
    final failureOrSuccess = await getConcernTherapistUsecase(
        GenerateSessionSlotsParams1(token: event.token, therapistId: event.therapistId, day: event.day, startTime: event.startTime, endTime: event.endTime, affordable: event.affordable));

    failureOrSuccess.fold(
          (failure) => emit(GenerateSessionSlotsInPersonError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
          (therapists) => emit(GenerateSessionSlotsInPersonSuccess()),
    );
  }
}