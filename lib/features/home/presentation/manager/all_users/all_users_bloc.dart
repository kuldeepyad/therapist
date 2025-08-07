import 'package:bloc/bloc.dart';
import 'package:therapist/features/home/presentation/manager/all_users/all_users_event.dart';
import 'package:therapist/features/home/presentation/manager/all_users/all_users_state.dart';

import '../../../../../core/utils/utils.dart';
import '../../../domain/use_cases/get_all_user_usecase.dart';

class AllUserBloc extends Bloc<AllUsersEvent, AllUsersState> {
  final GetAllUserUsecase getAllUserUseCase;

  AllUserBloc({
    required this.getAllUserUseCase,
  }) : super(AllUsersInitial()) {
    on<AllUsersEvent>((event, emit) {});
    on<GetAllUsersEvent>(_onGetSessionSlots);
  }

  Future<void> _onGetSessionSlots(
      GetAllUsersEvent event, Emitter<AllUsersState> emit) async {
    emit(AllUsersLoading());
    final failureOrSuccess = await getAllUserUseCase(event.token);

    failureOrSuccess.fold(
      (failure) => emit(AllUsersError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
      (allUsers) => emit(AllUsersSuccess(allUsers:allUsers)),
    );
  }
}
