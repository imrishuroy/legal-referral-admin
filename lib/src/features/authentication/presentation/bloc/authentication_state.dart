part of 'authentication_bloc.dart';

enum AuthenticationStatus { authenticated, unauthenticated, unknown }

class AuthenticationState {
  AuthenticationState({
    required this.authenticationStatus,
    this.user,
    this.failure,
  });
  factory AuthenticationState.initial() =>
      AuthenticationState(authenticationStatus: AuthenticationStatus.unknown);
  final AuthenticationStatus authenticationStatus;
  final User? user;
  final Failure? failure;

  AuthenticationState copyWith({
    AuthenticationStatus? authenticationStatus,
    User? user,
    Failure? failure,
  }) {
    return AuthenticationState(
      authenticationStatus: authenticationStatus ?? this.authenticationStatus,
      user: user ?? this.user,
      failure: failure ?? this.failure,
    );
  }

  List<Object?> get props => [
        authenticationStatus,
        user,
        failure,
      ];
}
