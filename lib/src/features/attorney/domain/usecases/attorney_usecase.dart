import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';
import 'package:legal_referral_admin/src/features/attorney/domain/domain.dart';

@lazySingleton
class AttorneyUsecase {
  AttorneyUsecase({
    required AttorneyRepository attorneyRepository,
  }) : _attorneyRepository = attorneyRepository;

  final AttorneyRepository _attorneyRepository;

  Future<Either<Failure, List<Attorney>>> fetchAttorneys({
    required int limit,
    required int offset,
  }) async {
    final attorneys = await _attorneyRepository.fetchAttorneys(
      limit: limit,
      offset: offset,
    );

    return attorneys;
  }
}
