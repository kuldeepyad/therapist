import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../../core/utils/utils.dart';
import '../../../domain/use_cases/send_email_otp_usecase.dart';
import '../../../domain/use_cases/send_mobile_otp_usecase.dart';

part 'send_otp_event.dart';
part 'send_otp_state.dart';

class SendOtpBloc extends Bloc<SendOtpEvent, SendOtpState> {
  final SendEmailOtpUsecase sendEmailOtpUsecase;
  final SendMobileOtpUsecase sendMobileOtpUsecase;

  SendOtpBloc({
    required this.sendEmailOtpUsecase,
    required this.sendMobileOtpUsecase,
  }) : super(SendOtpInitial()) {
    on<SendOtpEvent>((event, emit) {});
    on<MobileSendOtpEvent>((event, emit) async {
      emit(SendOtpLoading());

      final failureOrBasics = await sendMobileOtpUsecase(SendMobileOtpParams(
          countryCode: event.countryCode, mobile: event.mobile));

      failureOrBasics.fold(
        (failure) => emit(SendOtpError(
            message: mapFailureToMessage(failure),
            statusCode: failure.statusCode)),
        (_) => emit(SendOtpSuccess()),
      );
    });
    on<EmailSendOtpEvent>((event, emit) async {
      emit(SendOtpLoading());

      final failureOrBasics = await sendEmailOtpUsecase(event.email);

      failureOrBasics.fold(
        (failure) => emit(SendOtpError(
            message: mapFailureToMessage(failure),
            statusCode: failure.statusCode)),
        (_) => emit(SendOtpSuccess()),
      );
    });
  }
}
