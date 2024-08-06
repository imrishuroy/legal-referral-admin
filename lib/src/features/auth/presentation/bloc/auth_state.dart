part of 'auth_bloc.dart';

enum AuthStatus {
  initial,
  loading,
  success,
  signedIn,
  signedUp,
  failure,
}

class AuthState {
  AuthState({
    required this.status,
    this.user,
    this.failure,
  });

  factory AuthState.initial() => AuthState(
        status: AuthStatus.initial,
      );

  final AuthStatus status;
  final AppUser? user;
  final Failure? failure;

  AuthState copyWith({
    AuthStatus? status,
    AppUser? user,
    Failure? failure,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      failure: failure ?? this.failure,
    );
  }

  List<Object?> get props => [
        status,
        user,
        failure,
      ];
}
