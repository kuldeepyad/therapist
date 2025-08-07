import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../../core/utils/utils.dart';
import '../../../domain/use_cases/book_appointment_usecase.dart';

part 'book_appointment_event.dart';
part 'book_appointment_state.dart';

class BookAppointmentBloc
    extends Bloc<BookAppointmentEvent, BookAppointmentState> {
  final BookAppointmentUsecase bookAppointmentUsecase;

  BookAppointmentBloc({required this.bookAppointmentUsecase})
      : super(BookAppointmentInitial()) {
    on<BookAppointmentEvent>((event, emit) {});

    on<BookSessionEvent>((event, emit) async {
      emit(BookAppointmentLoading());

      final failureOrBasics = await bookAppointmentUsecase(
          BookAppointmentParams(
              token: event.token,
              userId: event.userId,
              bookingDate: event.bookingDate,
              duration: event.duration,
              bookingSlots: event.bookingSlots,
              bookingType: event.bookingType,
            therapistId: event.therapistId,
            ));

      failureOrBasics.fold(
        (failure) => emit(BookAppointmentError(
            message: mapFailureToMessage(failure),
            statusCode: failure.statusCode)),
        (bookingId) => emit(BookAppointmentSuccess(bookingId: bookingId)),
      );
    });
  }
}
