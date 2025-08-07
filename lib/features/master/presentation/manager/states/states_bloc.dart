import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:therapist/features/master/domain/use_cases/get_state_usecase.dart';
import 'package:equatable/equatable.dart';

import '../../../../../core/utils/utils.dart';
import '../../../domain/entities/state_entity.dart';

part 'states_event.dart';
part 'states_state.dart';

class StatesBloc extends Bloc<StatesEvent, StatesState> {
  final GetStateUsecase getStateUsecase;

  StatesBloc({required this.getStateUsecase}) : super(StatesInitial()) {
    on<StatesEvent>((event, emit) {});
    on<FetchStatesEvent>(_onFetchStatesEvent);

  }

  FutureOr<void> _onFetchStatesEvent(
      FetchStatesEvent event, Emitter<StatesState> emit) async {
    emit(StatesLoading());

    final failureOrBasics = await getStateUsecase(event.token);

    failureOrBasics.fold(
          (failure) => emit(StatesError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
          (states) => emit(StatesLoaded(states: states)),
    );
  }
}
