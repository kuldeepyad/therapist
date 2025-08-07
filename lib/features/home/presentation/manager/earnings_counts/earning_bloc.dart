import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:therapist/features/home/domain/use_cases/get_earning_count_usecase.dart';

import '../../../../../core/utils/utils.dart';
import '../../../domain/entities/earning_enitity.dart';

part 'earning_event.dart';
part 'earning_state.dart';

class EarningBloc extends Bloc<EarningEvent, EarningState> {
  final GetEarningUsecase getEarnigUsecase;

  EarningBloc({
    required this.getEarnigUsecase,
  }) : super(EarningInitial()) {
    on<EarningEvent>((event, emit) {});
    on<GetEarningEvent>(_onGetEarningsCounts);
  }

  Future<void> _onGetEarningsCounts(
      GetEarningEvent event, Emitter<EarningState> emit) async {
    emit(EarningLoading());
    final failureOrSuccess = await getEarnigUsecase(GetEarningParams(
        token: event.token,
        therapistId: event.therapistId,
        startDate: event.startDate,
        endDate: event.endDate));

    failureOrSuccess.fold(
      (failure) => emit(EarningError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
      (earnings) => emit(EarningSuccess(earning: earnings)),
    );
  }
}
