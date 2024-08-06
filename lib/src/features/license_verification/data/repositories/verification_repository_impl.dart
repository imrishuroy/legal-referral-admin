import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';
import 'package:legal_referral_admin/src/core/network/network.dart';
import 'package:legal_referral_admin/src/features/license_verification/data/data.dart';
import 'package:legal_referral_admin/src/features/license_verification/domain/domain.dart';

@LazySingleton(as: LicenseVerificationRepository)
class VerificationRepositoryImpl extends LicenseVerificationRepository {
  VerificationRepositoryImpl({
    required VerificationDataSource verificationDataSource,
  }) : _verificationDataSource = verificationDataSource;

  final VerificationDataSource _verificationDataSource;

  @override
  Future<Either<Failure, List<LicenseVerificationUser?>>>
      fetchLicenseVerifiedUsers({
    required int limit,
    required int offset,
  }) async {
    try {
      final res = await _verificationDataSource.fetchLicenseVerifiedUsers(
        limit: limit,
        offset: offset,
      );

      return Right(res);
    } on DioException catch (error) {
      final dioError = DioExceptions.fromDioError(error);
      return Left(
        Failure(
          statusCode: dioError.statusCode,
          message: dioError.message,
        ),
      );
    }
  }

  @override
  Future<Either<Failure, List<LicenseVerificationUser?>>>
      fetchLicenseUnverifiedUsers({
    required int limit,
    required int offset,
  }) async {
    try {
      final res = await _verificationDataSource.fetchLicenseUnverifiedUsers(
        limit: limit,
        offset: offset,
      );
      return Right(res);
    } on DioException catch (error) {
      final dioError = DioExceptions.fromDioError(error);
      return Left(
        Failure(
          statusCode: dioError.statusCode,
          message: dioError.message,
        ),
      );
    }
  }

  @override
  Future<Either<Failure, ResponseMsg>> approveLicense({
    required String userId,
  }) async {
    try {
      final res = await _verificationDataSource.approveLicense(
        userId: userId,
      );
      return Right(res);
    } on DioException catch (error) {
      final dioError = DioExceptions.fromDioError(error);
      return Left(
        Failure(
          statusCode: dioError.statusCode,
          message: dioError.message,
        ),
      );
    }
  }

  @override
  Future<Either<Failure, ResponseMsg>> rejectLicense({
    required String userId,
  }) async {
    try {
      final res = await _verificationDataSource.rejectLicense(
        userId: userId,
      );
      return Right(res);
    } on DioException catch (error) {
      final dioError = DioExceptions.fromDioError(error);
      return Left(
        Failure(
          statusCode: dioError.statusCode,
          message: dioError.message,
        ),
      );
    }
  }
}
