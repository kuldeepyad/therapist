import 'package:bloc/bloc.dart';

import 'package:equatable/equatable.dart';

import '../../../../../core/utils/utils.dart';
import '../../../domain/entities/user_entity.dart';
import '../../../domain/use_cases/get_user_usecase.dart';


part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  // final UpdateProfileUsecase updateProfileUseCase;
  final GetUserUsecase getUserUsecase;

  ProfileBloc({required this.getUserUsecase,/*required this.updateProfileUseCase*/}) : super(ProfileInitial()) {
    on<ProfileEvent>((event, emit) {});

    // on<UpdateProfileEvent>(_onUpdateProfile);
    on<GetUserEvent>(_onGetUser);
  }

  // Future<void> _onUpdateProfile(
  //     UpdateProfileEvent event, Emitter<ProfileState> emit) async {
  //   emit(ProfileLoading());
  //   final failureOrSuccess = await updateProfileUseCase(event.params);
  //
  //   failureOrSuccess.fold(
  //     (failure) => emit(ProfileError(
  //         message: mapFailureToMessage(failure),
  //         statusCode: failure.statusCode)),
  //     (user) => emit(ProfileSuccess(user: user)),
  //   );
  // }
  Future<void> _onGetUser(
      GetUserEvent event, Emitter<ProfileState> emit) async {
    emit(ProfileLoading());
    final failureOrSuccess = await getUserUsecase(GetUserParams(token: event.token, userId: event.userId));

    failureOrSuccess.fold(
      (failure) => emit(ProfileError(
          message: mapFailureToMessage(failure),
          statusCode: failure.statusCode)),
      (user) => emit(ProfileSuccess(user: user)),
    );
  }
}
