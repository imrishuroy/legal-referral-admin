import 'package:injectable/injectable.dart';
import 'package:legal_referral_admin/src/core/network/network.dart';
import 'package:legal_referral_admin/src/features/attorney/domain/domain.dart';

@singleton
class AttorneyDatasource {
  AttorneyDatasource({
    required APIClient apiClient,
  }) : _apiClient = apiClient;

  final APIClient _apiClient;

  Future<List<Attorney?>> fetchAttorneys({
    required int limit,
    required int offset,
  }) async {
    try {
      final attorneys = await _apiClient.fetchAttorneys(
        limit,
        offset,
      );

      return attorneys;
    } catch (e) {
      rethrow;
    }
  }

  Future<AttorneyProfile?> fetchAttorneyProfile({
    required String userId,
  }) async {
    try {
      final profile = await _apiClient.fetchAttorneyProfile(
        userId,
      );

      return profile;
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Education?>> fetchEducations({
    required String userId,
  }) async {
    try {
      final educations = await _apiClient.fetchEducations(
        userId,
      );

      return educations;
    } catch (e) {
      rethrow;
    }
  }

  Future<List<AttorneyExperience?>> fetchExperiences({
    required String userId,
  }) async {
    try {
      final experiences = await _apiClient.fetchExperiences(
        userId,
      );

      return experiences;
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Social?>> fetchSocials({
    required String userId,
  }) async {
    try {
      final socials = await _apiClient.fetchSocials(
        EntityType.user,
        userId,
      );

      return socials;
    } catch (e) {
      rethrow;
    }
  }
}
