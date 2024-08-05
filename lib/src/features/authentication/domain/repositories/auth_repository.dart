import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';

abstract class AuthRepository {
  Future<Either<Failure, User?>> createUser({
    required String email,
    required String password,
  });
}
