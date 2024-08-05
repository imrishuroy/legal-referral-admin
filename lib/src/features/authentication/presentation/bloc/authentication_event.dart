part of 'authentication_bloc.dart';

abstract class AuthenticationEvent extends Equatable {
  const AuthenticationEvent();

  @override
  List<Object> get props => [];
}

class AdminSignUp extends AuthenticationEvent {
  const AdminSignUp({
    required this.email,
    required this.password,
  });
  final String email;
  final String password;
}
