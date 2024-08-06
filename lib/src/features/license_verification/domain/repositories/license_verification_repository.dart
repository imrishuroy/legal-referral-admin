import 'package:dartz/dartz.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';
import 'package:legal_referral_admin/src/features/license_verification/domain/domain.dart';

abstract class LicenseVerificationRepository {
  Future<Either<Failure, List<LicenseVerificationUser?>>>
      fetchLicenseVerifiedUsers({
    required int limit,
    required int offset,
  });

  Future<Either<Failure, List<LicenseVerificationUser?>>>
      fetchLicenseUnverifiedUsers({
    required int limit,
    required int offset,
  });

  Future<Either<Failure, ResponseMsg>> approveLicense({
    required String userId,
  });

  Future<Either<Failure, ResponseMsg>> rejectLicense({
    required String userId,
  });
}
