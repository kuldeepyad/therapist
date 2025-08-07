import 'package:bloc/bloc.dart';

import 'package:equatable/equatable.dart';

import '../../../../../core/utils/utils.dart';
import '../../../domain/use_cases/refresh_token_usecase.dart';

part 'token_event.dart';
part 'token_state.dart';

class TokenBloc extends Bloc<TokenEvent, TokenState> {
  final RefreshTokenUsecase refreshTokenUsecase;

  TokenBloc({required this.refreshTokenUsecase}) : super(TokenInitial()) {
    on<TokenEvent>((event, emit) {});
    on<RefreshTokenEvent>((event, emit) async {
      emit(TokenLoading());

      final failureOrBasics = await refreshTokenUsecase(event.refreshToken);

      failureOrBasics.fold(
        (failure) => emit(TokenError(
            message: mapFailureToMessage(failure),
            statusCode: failure.statusCode)),
        (accessToken) => emit(TokenSuccess(accessToken: accessToken)),
      );
    });
  }
}
