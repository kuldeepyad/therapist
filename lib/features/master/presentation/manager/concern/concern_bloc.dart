import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:therapist/features/master/domain/use_cases/get_concern_usecase.dart';
import 'package:equatable/equatable.dart';

import '../../../../../core/utils/utils.dart';
import '../../../domain/entities/concern_entity.dart';

part 'concern_event.dart';
part 'concern_state.dart';

class ConcernBloc extends Bloc<ConcernEvent, ConcernState> {
  final GetConcernUsecase getConcernUsecase;

  ConcernBloc({required this.getConcernUsecase}) : super(ConcernInitial()) {
    on<ConcernEvent>((event, emit) {});
    on<FetchConcernEvent>(_onFetchConcernEvent);
  }

  FutureOr<void> _onFetchConcernEvent(
      FetchConcernEvent event, Emitter<ConcernState> emit) async {
    emit(ConcernLoading());

    final failureOrBasics = await getConcernUsecase(
        GetConcernParams(userType: event.userType, token: event.token));

    failureOrBasics.fold(
      (failure) => emit(ConcernError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
      (concerns) => emit(ConcernLoaded(concerns: concerns)),
    );
  }
}
