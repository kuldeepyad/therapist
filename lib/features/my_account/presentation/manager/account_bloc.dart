import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:therapist/features/auth/domain/entities/therapist_entity.dart';
import 'package:therapist/features/my_account/domain/use_cases/get_therapist_usecase.dart';
import 'package:therapist/features/my_account/domain/use_cases/update_therapist_usecase.dart';

import '../../../../core/utils/utils.dart';

part 'account_event.dart';
part 'account_state.dart';

class AccountBloc extends Bloc<AccountEvent, AccountState> {
  final UpdateTherapistUsecase updateTherapistUseCase;
  final GetTherapistUsecase getTherapistUsecase;

  AccountBloc(
      {required this.getTherapistUsecase, required this.updateTherapistUseCase})
      : super(AccountInitial()) {
    on<AccountEvent>((event, emit) {});

    on<UpdateTherapistEvent>(_onUpdateProfile);
    on<GetUserEvent>(_onGetUser);
  }

  Future<void> _onUpdateProfile(
      UpdateTherapistEvent event, Emitter<AccountState> emit) async {
    emit(AccountLoading());
    final failureOrSuccess = await updateTherapistUseCase(event.params);

    failureOrSuccess.fold(
      (failure) => emit(AccountError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
      (therapist) => emit(AccountSuccess(therapist: therapist)),
    );
  }

  Future<void> _onGetUser(
      GetUserEvent event, Emitter<AccountState> emit) async {
    emit(AccountLoading());
    final failureOrSuccess = await getTherapistUsecase(
        GetTherapistParams(token: event.token, userId: event.userId));

    failureOrSuccess.fold(
      (failure) => emit(AccountError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
      (therapist) => emit(AccountSuccess(therapist: therapist)),
    );
  }
}
