import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:therapist/features/master/domain/use_cases/get_speciality_usecase.dart';
import 'package:equatable/equatable.dart';

import '../../../../../core/utils/utils.dart';
import '../../../domain/entities/speciality_entity.dart';

part 'speciality_event.dart';
part 'speciality_state.dart';

class SpecialityBloc extends Bloc<SpecialityEvent, SpecialityState> {

  final GetSpecialityUsecase getSpecialityUsecase;


  SpecialityBloc({required this.getSpecialityUsecase}) : super(SpecialityInitial()) {
    on<SpecialityEvent>((event, emit) {});
    on<FetchSpecialityEvent>(_onFetchSpecialityEvent);
  }

  FutureOr<void> _onFetchSpecialityEvent(
      FetchSpecialityEvent event, Emitter<SpecialityState> emit) async {
    emit(SpecialityLoading());

    final failureOrBasics = await getSpecialityUsecase(event.token);

    failureOrBasics.fold(
      (failure) => emit(SpecialityError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
      (specialities) => emit(SpecialityLoaded(specialities: specialities)),
    );
  }
}
