import 'package:dartz/dartz.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';
import 'package:legal_referral_admin/src/features/referrals/domain/domain.dart';

abstract class ReferralsRepository {
  Future<Either<Failure, List<Lawyer>>> fetchLawyers();

  Future<Either<Failure, List<Project>>> fetchAllReferrals({
    required String userId,
  });

  Future<Either<Failure, List<Project>>> fetchCompletedReferrals({
    required String userId,
  });

  Future<Either<Failure, List<Project>>> fetchActiveReferrals({
    required String userId,
  });
}
