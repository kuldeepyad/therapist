import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../../core/utils/utils.dart';
import '../../../domain/entities/expertise_entity.dart';
import '../../../domain/use_cases/get_expertise_usecase.dart';

part 'expertise_event.dart';
part 'expertise_state.dart';

class ExpertiseBloc extends Bloc<ExpertiseEvent, ExpertiseState> {

  final GetExpertiseUsecase getExpertiseUsecase;


  ExpertiseBloc({required this.getExpertiseUsecase}) : super(ExpertiseInitial()) {
    on<ExpertiseEvent>((event, emit) {});
    on<FetchExpertiseEvent>(_onFetchExpertiseEvent);
  }

  FutureOr<void> _onFetchExpertiseEvent(
      FetchExpertiseEvent event, Emitter<ExpertiseState> emit) async {
    emit(ExpertiseLoading());

    final failureOrBasics = await getExpertiseUsecase(event.token);

    failureOrBasics.fold(
      (failure) => emit(ExpertiseError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
      (expertises) => emit(ExpertiseLoaded(expertises: expertises)),
    );
  }
}
