import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

import '../../../../../core/utils/utils.dart';
import '../../../domain/use_cases/delete_in_person_session_slot_usecase.dart';

part 'delete_in_person_session_event.dart';
part 'delete_in_person_session_state.dart';

class DeleteInPersonSessionBloc extends Bloc<DeleteInPersonSessionEvent, DeleteInPersonSessionState> {
  final DeleteInPersonSessionSlotsUsecase getConcernTherapistUsecase;

  DeleteInPersonSessionBloc({required this.getConcernTherapistUsecase})
      : super(DeleteSessionSlotsInPersonInitial()) {
    on<DeleteInPersonSessionEvent>((event, emit) {});

    on<GetDeleteInPersonSessionEvent>(_onGetSessionSlots);
  }

  Future<void> _onGetSessionSlots(GetDeleteInPersonSessionEvent event,
      Emitter<DeleteInPersonSessionState> emit) async {
    emit(DeleteSessionSlotsInPersonLoading());
    final failureOrSuccess = await getConcernTherapistUsecase(
        DeleteInPersonSessionSlotsParams(token: event.token, therapistId: event.therapistId, day: event.day, startTime: event.startTime, endTime: event.endTime));

    failureOrSuccess.fold(
          (failure) => emit(DeleteSessionSlotsInPersonError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
          (therapists) => emit(DeleteSessionSlotsInPersonSuccess()),
    );
  }
}