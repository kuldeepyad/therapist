import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../../core/utils/utils.dart';
import '../../../domain/use_cases/email_sign_in_usecase.dart';
import '../../../domain/use_cases/mobile_sign_in_usecase.dart';

part 'sign_in_event.dart';
part 'sign_in_state.dart';

class SignInBloc extends Bloc<SignInEvent, SignInState> {
  final MobileSignInUsecase mobileSignInUsecase;
  final EmailSignInUsecase emailSignInUsecase;

  SignInBloc({
    required this.mobileSignInUsecase,
    required this.emailSignInUsecase,
  }) : super(SignInInitial()) {
    on<SignInEvent>((event, emit) {});
    on<MobileSignInEvent>((event, emit) async {
      emit(SignInLoading());

      final failureOrBasics = await mobileSignInUsecase(event.mobile);

      failureOrBasics.fold(
        (failure) => emit(SignInError(
            message: mapFailureToMessage(failure),
            statusCode: failure.statusCode)),
        (message) => emit(SignInSuccess(message: message)),
      );
    });
    on<EmailSignInEvent>((event, emit) async {
      emit(SignInLoading());

      final failureOrBasics = await emailSignInUsecase(event.email);

      failureOrBasics.fold(
        (failure) => emit(SignInError(
            message: mapFailureToMessage(failure),
            statusCode: failure.statusCode)),
        (message) => emit(SignInSuccess(message: message)),
      );
    });
  }
}
