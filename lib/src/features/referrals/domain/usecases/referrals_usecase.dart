import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';
import 'package:legal_referral_admin/src/features/referrals/domain/domain.dart';

@lazySingleton
class ReferralsUsecase {
  ReferralsUsecase({required ReferralsRepository referralsRepository})
      : _referralsRepository = referralsRepository;

  final ReferralsRepository _referralsRepository;

  Future<Either<Failure, List<Lawyer>>> fetchLawyers() async {
    return _referralsRepository.fetchLawyers();
  }

  Future<Either<Failure, List<Project>>> fetchActiveReferrals({
    required String userId,
  }) async {
    return _referralsRepository.fetchActiveReferrals(userId: userId);
  }

  Future<Either<Failure, List<Project>>> fetchAllReferrals({
    required String userId,
  }) async {
    return _referralsRepository.fetchAllReferrals(
      userId: userId,
    );
  }

  Future<Either<Failure, List<Project>>> fetchCompletedReferrals({
    required String userId,
  }) async {
    return _referralsRepository.fetchCompletedReferrals(userId: userId);
  }
}
