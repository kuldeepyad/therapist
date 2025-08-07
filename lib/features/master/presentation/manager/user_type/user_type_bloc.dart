import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:therapist/features/master/domain/use_cases/get_user_type_usecase.dart';
import 'package:equatable/equatable.dart';

import '../../../../../core/utils/utils.dart';
import '../../../domain/entities/user_type_entity.dart';

part 'user_type_event.dart';
part 'user_type_state.dart';

class UserTypeBloc extends Bloc<UserTypeEvent, UserTypeState> {
  final GetUserTypeUsecase getUserTypeUsecase;

  UserTypeBloc({required this.getUserTypeUsecase}) : super(UserTypeInitial()) {
    on<UserTypeEvent>((event, emit) {});
    on<FetchUserTypeEvent>(_onFetchUserTypeEvent);
  }

  FutureOr<void> _onFetchUserTypeEvent(
      FetchUserTypeEvent event, Emitter<UserTypeState> emit) async {
    emit(UserTypeLoading());

    final failureOrBasics = await getUserTypeUsecase(event.token);

    failureOrBasics.fold(
      (failure) => emit(UserTypeError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
      (userTypes) => emit(UserTypeLoaded(userTypes: userTypes)),
    );
  }
}
