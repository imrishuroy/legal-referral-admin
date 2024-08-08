import 'package:dartz/dartz.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';
import 'package:legal_referral_admin/src/features/attorney/domain/domain.dart';

abstract class AttorneyRepository {
  Future<Either<Failure, List<Attorney>>> fetchAttorneys({
    required int limit,
    required int offset,
  });
}
