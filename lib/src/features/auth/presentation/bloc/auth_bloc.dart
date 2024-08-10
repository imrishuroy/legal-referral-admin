import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';
import 'package:legal_referral_admin/src/features/auth/domain/domain.dart';

part 'auth_event.dart';
part 'auth_state.dart';

@lazySingleton
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc()
      : _firebaseAuth = FirebaseAuth.instance,
        super(AuthState.initial()) {
    on<AuthInitialized>(_onAuthInitialized);
    on<AuthSignedIn>(_onAuthSignedIn);
    on<AuthSignOutRequested>(_onAuthSignOutRequested);
  }

  final FirebaseAuth _firebaseAuth;

  Future<void> _onAuthInitialized(
    AuthInitialized event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthState.initial());
  }

  FutureOr<void> _onAuthSignedIn(event, emit) async {
    emit(
      state.copyWith(
        status: AuthStatus.loading,
      ),
    );

    try {
      final userCredential = await _firebaseAuth.signInWithEmailAndPassword(
        email: event.email,
        password: event.password,
      );

      if (userCredential.user == null || userCredential.user?.email == null) {
        emit(
          state.copyWith(
            status: AuthStatus.failure,
            failure: const Failure(
              message: 'Failed to sign in',
            ),
          ),
        );
        return;
      }

      final idToken = await userCredential.user?.getIdToken();
      if (idToken != null) {
        AppLogger.info('Sign In - Token: $idToken');
        await SharedPrefs.setToken(token: idToken);
      }

      emit(
        state.copyWith(
          status: AuthStatus.signedIn,
        ),
      );
    } on FirebaseAuthException catch (error) {
      emit(
        state.copyWith(
          status: AuthStatus.failure,
          failure: Failure(
            message: error.message ?? 'Failed to sign in',
          ),
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: AuthStatus.failure,
          failure: const Failure(
            message: 'Failed to sign in',
          ),
        ),
      );
    }
  }

  Future<void> _onAuthSignOutRequested(
    AuthSignOutRequested event,
    Emitter<AuthState> emit,
  ) async {
    await _firebaseAuth.signOut();
    emit(
      AuthState.initial(),
    );
  }
}
