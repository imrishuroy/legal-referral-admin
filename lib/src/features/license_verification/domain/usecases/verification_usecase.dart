import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';
import 'package:legal_referral_admin/src/features/license_verification/domain/domain.dart';

@lazySingleton
class VerificationUsecase {
  VerificationUsecase({
    required LicenseVerificationRepository verificationRepository,
  }) : _verificationRepository = verificationRepository;

  final LicenseVerificationRepository _verificationRepository;

  Future<Either<Failure, List<LicenseVerificationUser?>>> fetchVerifiedUsers({
    required int limit,
    required int offset,
  }) async {
    try {
      return await _verificationRepository.fetchLicenseVerifiedUsers(
        limit: limit,
        offset: offset,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<Either<Failure, List<LicenseVerificationUser?>>> fetchUnverifiedUsers({
    required int limit,
    required int offset,
  }) async {
    try {
      return await _verificationRepository.fetchLicenseUnverifiedUsers(
        limit: limit,
        offset: offset,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<Either<Failure, ResponseMsg>> approveLicense({
    required String userId,
  }) async {
    try {
      return await _verificationRepository.approveLicense(
        userId: userId,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<Either<Failure, ResponseMsg>> rejectLicense({
    required String userId,
  }) async {
    try {
      return await _verificationRepository.rejectLicense(
        userId: userId,
      );
    } catch (e) {
      rethrow;
    }
  }
}
