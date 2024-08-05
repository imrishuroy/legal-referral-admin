import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:legal_referral_admin/src/core/config/failure.dart';
import 'package:legal_referral_admin/src/features/authentication/data/datasources/auth_datasource.dart';
import 'package:legal_referral_admin/src/features/authentication/domain/repositories/auth_repository.dart';

@LazySingleton(as: AuthRepository)
class AuthRepoImpl extends AuthRepository {
  AuthRepoImpl({required AuthDatasource authDataSource})
      : _authDatasource = authDataSource;
  final AuthDatasource _authDatasource;
  @override
  Future<Either<Failure, User?>> createUser({
    required String email,
    required String password,
  }) async {
    try {
      final user = await _authDatasource.createAdmin(
        email: email,
        password: password,
      );
      return Right(user);
    } on FirebaseAuthException catch (error) {
      return Left(
        Failure(
          message: error.toString(),
          statusCode: error.hashCode,
        ),
      );
    }
  }
}
