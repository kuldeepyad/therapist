import 'package:bloc/bloc.dart';
import 'package:therapist/features/auth/domain/entities/therapist_entity.dart';
import 'package:therapist/features/auth/domain/use_cases/verify_email_otp_usecase.dart';
import 'package:therapist/features/auth/domain/use_cases/verify_mobile_otp_usecase.dart';
import 'package:equatable/equatable.dart';

import '../../../../../core/utils/utils.dart';

part 'verify_otp_event.dart';
part 'verify_otp_state.dart';

class VerifyOtpBloc extends Bloc<VerifyOtpEvent, VerifyOtpState> {
  final VerifyEmailOtpUsecase verifyEmailOtpUsecase;
  final VerifyMobileOtpUsecase verifyMobileOtpUsecase;

  VerifyOtpBloc({
    required this.verifyEmailOtpUsecase,
    required this.verifyMobileOtpUsecase,
  }) : super(VerifyOtpInitial()) {
    on<VerifyOtpEvent>((event, emit) {});
    on<MobileVerifyOtpEvent>((event, emit) async {
      emit(VerifyOtpLoading());

      final failureOrBasics = await verifyMobileOtpUsecase(
          VerifyMobileOtpParams(otp: event.otp, mobile: event.mobile));

      failureOrBasics.fold(
        (failure) => emit(VerifyOtpError(
            message: mapFailureToMessage(failure),
            statusCode: failure.statusCode)),
        (user) => emit(VerifyOtpSuccess(user: user)),
      );
    });
    on<EmailVerifyOtpEvent>((event, emit) async {
      emit(VerifyOtpLoading());

      final failureOrBasics = await verifyEmailOtpUsecase(
          VerifyEmailOtpParams(otp: event.otp, email: event.email));

      failureOrBasics.fold(
        (failure) => emit(VerifyOtpError(
            message: mapFailureToMessage(failure),
            statusCode: failure.statusCode)),
        (user) => emit(VerifyOtpSuccess(user: user)),
      );
    });
  }
}
