import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';
import 'package:legal_referral_admin/src/features/authentication/domain/repositories/auth_repository.dart';

@lazySingleton
class AuthUsecase {
  AuthUsecase({required AuthRepository authRepository})
      : _authRepository = authRepository;

  final AuthRepository _authRepository;
  Future<Either<Failure, User?>> createUser({
    required String email,
    required String password,
  }) {
    return _authRepository.createUser(email: email, password: password);
  }
}
