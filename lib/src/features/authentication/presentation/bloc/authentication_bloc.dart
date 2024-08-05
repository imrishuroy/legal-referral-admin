import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';
import 'package:legal_referral_admin/src/features/authentication/domain/usecases/auth_usecase.dart';

part 'authentication_event.dart';
part 'authentication_state.dart';
@lazySingleton
class AuthenticationBloc
    extends Bloc<AuthenticationEvent, AuthenticationState> {
  AuthenticationBloc({required AuthUsecase authUseCase})
      : _authUseCase = authUseCase,
        super(AuthenticationState.initial()) {
    on<AdminSignUp>(_createUser);
  }

  FutureOr<void> _createUser(event, emit) async {
    final authUser = await _authUseCase.createUser(
      email: event.email,
      password: event.password,
    );
    authUser.fold(
      (failure) => emit(
        state.copyWith(
          authenticationStatus: AuthenticationStatus.unauthenticated,
          failure: failure,
        ),
      ),
      (data) => emit(
        state.copyWith(
          authenticationStatus: AuthenticationStatus.authenticated,
          user: data,
        ),
      ),
    );
  }

  final AuthUsecase _authUseCase;
}
