import 'package:bloc/bloc.dart';

import '../../../../../core/utils/utils.dart';
import '../../../domain/use_cases/get_consultation_pricing_usecase.dart';
import 'consultant_pricing_event.dart';
import 'consultant_pricing_state.dart';

class ConsultantPricingBloc
    extends Bloc<ConsultantPricingEvent, ConsultantPricingState> {
  final GetConsultationPricingUsecase consultantPricingUseCase;

  ConsultantPricingBloc({required this.consultantPricingUseCase,
  }) : super(ConsultantPricingInitial()) {
    on<ConsultantPricingEvent>((event, emit) {});
    on<PricingEvent>(_onGetConsultantPricing);
  }

  Future<void> _onGetConsultantPricing(PricingEvent event,
      Emitter<ConsultantPricingState> emit) async {
    emit(ConsultantPricingLoading());

    final result = await consultantPricingUseCase(GetConsultantPricingParams( token: event.token, id: event.id));

    result.fold(
      (failure) => emit(ConsultantPricingError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
      (pricing) => emit(ConsultantPricingSuccess(pricingEntity: pricing)),
    );
  }
}
