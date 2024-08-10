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

  Future<Either<Failure, List<Attorney?>>> fetchAttorneys({
    required int limit,
    required int offset,
  }) async {
    final attorneys = await _attorneyRepository.fetchAttorneys(
      limit: limit,
      offset: offset,
    );

    return attorneys;
  }

  Future<Either<Failure, AttorneyProfile?>> fetchAttorneyProfile({
    required String userId,
  }) async {
    final profile = await _attorneyRepository.fetchAttorneyProfile(
      userId: userId,
    );

    return profile;
  }

  Future<Either<Failure, List<Education?>>> fetchEducations({
    required String userId,
  }) async {
    final educations = await _attorneyRepository.fetchEducations(
      userId: userId,
    );

    return educations;
  }

  Future<Either<Failure, List<AttorneyExperience?>>> fetchExperiences({
    required String userId,
  }) async {
    final experiences = await _attorneyRepository.fetchExperiences(
      userId: userId,
    );

    return experiences;
  }

  Future<Either<Failure, List<Social?>>> fetchSocials({
    required String userId,
  }) async {
    final socials = await _attorneyRepository.fetchSocials(
      userId: userId,
    );

    return socials;
  }
}
