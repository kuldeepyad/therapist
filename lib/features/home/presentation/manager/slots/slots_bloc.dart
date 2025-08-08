import 'package:bloc/bloc.dart';

import 'package:equatable/equatable.dart';

import '../../../../../core/utils/utils.dart';
import '../../../domain/entities/session_slots_entity.dart';
import '../../../domain/use_cases/get_preconsultation_slots_usecase.dart';
import '../../../domain/use_cases/get_session_slots_usecase.dart';

part 'slots_event.dart';
part 'slots_state.dart';

class BookingSlotsBloc extends Bloc<SlotsEvent, SlotsState> {
  final GetSessionSlotsUsecase getSessionSlotsUsecase;
  final GetPreconsultationSlotsUsecase getPreconsultationSlotsUsecase;

  BookingSlotsBloc(
      {required this.getSessionSlotsUsecase,
      required this.getPreconsultationSlotsUsecase})
      : super(SlotsInitial()) {
    on<SlotsEvent>((event, emit) {});
    on<GetSessionSlotsEvent>(_onGetSessionSlots);
    on<GetPreconsultationSlotsEvent>(_onGetPreconsultationSlots);
  }

  Future<void> _onGetSessionSlots(
      GetSessionSlotsEvent event, Emitter<SlotsState> emit) async {
    emit(SlotsLoading());
    final failureOrSuccess = await getSessionSlotsUsecase(GetSessionSlotParams(
        token: event.token, therapistId: event.therapistId, date: event.date));

    failureOrSuccess.fold(
      (failure) => emit(SlotsError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
      (slots) => emit(SlotsSuccess(slots: slots)),
    );
  }

  Future<void> _onGetPreconsultationSlots(
      GetPreconsultationSlotsEvent event, Emitter<SlotsState> emit) async {
    emit(SlotsLoading());
    final failureOrSuccess = await getPreconsultationSlotsUsecase(
        GetPreconsultationSlotParams(token: event.token, date: event.date));

    failureOrSuccess.fold(
      (failure) => emit(SlotsError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
      (slots) => emit(SlotsSuccess(slots: slots)),
    );
  }
}
