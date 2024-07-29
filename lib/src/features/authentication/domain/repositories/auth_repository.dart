import 'package:dartz/dartz.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';
import 'package:legal_referral_admin/src/features/authentication/domain/entities/app_user.dart';

abstract class AuthRepository {
  Future<Either<Failure, AppUser?>> createUser({
    required String email,
    required String password,
  });
}
