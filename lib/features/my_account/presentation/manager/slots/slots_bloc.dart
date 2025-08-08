import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:therapist/core/utils/utils.dart'; // For mapFailureToMessage
import 'package:therapist/features/my_account/domain/entities/all_slots_entity.dart';
import 'package:therapist/features/my_account/domain/use_cases/create_slots_usecase.dart';
import 'package:therapist/features/my_account/domain/use_cases/delete_slots_usecase.dart';
import 'package:therapist/features/my_account/domain/use_cases/get_slots_usecase.dart';

part 'slots_event.dart';
part 'slots_state.dart';

class SlotsBloc extends Bloc<SlotsEvent, SlotsState> {
  final GetSlotsUsecase _getSlotsUsecase;
  final CreateSlotsUsecase _createSlotsUsecase;
  final DeleteSlotsUsecase _deleteSlotsUsecase;

  SlotsBloc({
    required GetSlotsUsecase getSlotsUsecase,
    required CreateSlotsUsecase createSlotsUsecase,
    required DeleteSlotsUsecase deleteSlotsUsecase,
  })  : _getSlotsUsecase = getSlotsUsecase,
        _createSlotsUsecase = createSlotsUsecase,
        _deleteSlotsUsecase = deleteSlotsUsecase,
        super(SlotsInitial()) {
    on<FetchSlotsEvent>(_onFetchSlots);
    on<CreateSlotEvent>(_onCreateSlot);
    on<DeleteSlotEvent>(_onDeleteSlot);
  }

  FutureOr<void> _onFetchSlots(
      FetchSlotsEvent event, Emitter<SlotsState> emit) async {
    emit(SlotsLoading());
    final result = await _getSlotsUsecase(GetSlotsParams(
      token: event.token,
      therapistId: event.therapistId,
      sessionType: event.sessionType,
      appointmentType: event.appointmentType,
    ));
    result.fold(
          (failure) => emit(
          SlotsError(message: mapFailureToMessage(failure), statusCode: failure.statusCode)),
          (allSlots) => emit(SlotsLoaded(allSlots: allSlots)),
    );
  }

  FutureOr<void> _onCreateSlot(
      CreateSlotEvent event, Emitter<SlotsState> emit) async {
    emit(SlotActionLoading());
    final result = await _createSlotsUsecase(CreateSlotsParams(
      token: event.token,
      therapistId: event.therapistId,
      day: event.day,
      startTime: event.startTime,
      endTime: event.endTime,
      sessionType: event.sessionType,
      appointmentType: event.appointmentType,
    ));
    result.fold(
          (failure) => emit(SlotActionFailure(
          message: mapFailureToMessage(failure), statusCode: failure.statusCode)),
          (_) => emit(const SlotActionSuccess(message: 'Slot created successfully!')),
    );
  }

  FutureOr<void> _onDeleteSlot(
      DeleteSlotEvent event, Emitter<SlotsState> emit) async {
    emit(SlotActionLoading());
    final result = await _deleteSlotsUsecase(DeleteSlotsParams(
      token: event.token,
      therapistId: event.therapistId,
      day: event.day,
      startTime: event.startTime,
      endTime: event.endTime,
      sessionType: event.sessionType,
      appointmentType: event.appointmentType,
    ));
    result.fold(
          (failure) => emit(SlotActionFailure(
          message: mapFailureToMessage(failure), statusCode: failure.statusCode)),
          (_) => emit(const SlotActionSuccess(message: 'Slot deleted successfully!')),
    );
  }
}