import 'package:dartz/dartz.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';
import 'package:legal_referral_admin/src/features/attorney/domain/domain.dart';

abstract class AttorneyRepository {
  Future<Either<Failure, List<Attorney?>>> fetchAttorneys({
    required int limit,
    required int offset,
  });

  Future<Either<Failure, AttorneyProfile?>> fetchAttorneyProfile({
    required String userId,
  });

  Future<Either<Failure, List<Education?>>> fetchEducations({
    required String userId,
  });

  Future<Either<Failure, List<AttorneyExperience?>>> fetchExperiences({
    required String userId,
  });

  Future<Either<Failure, List<Social?>>> fetchSocials({
    required String userId,
  });
}
