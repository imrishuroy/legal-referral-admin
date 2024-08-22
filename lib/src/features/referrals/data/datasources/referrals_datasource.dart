import 'package:injectable/injectable.dart';
import 'package:legal_referral_admin/src/core/network/api_client.dart';
import 'package:legal_referral_admin/src/features/referrals/domain/domain.dart';

@singleton
class ReferralsDatasource {
  ReferralsDatasource({required APIClient apiClient}) : _apiClient = apiClient;

  final APIClient _apiClient;

  Future<List<Lawyer>> fetchLawyers() async {
    try {
      return await _apiClient.fetchLawyers();
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Project>> fetchAllReferrals({
    required String userId,
  }) async {
    try {
      return await _apiClient.fetchAllReferrals(userId);
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Project>> fetchCompletedReferrals({
    required String userId,
  }) async {
    try {
      return await _apiClient.fetchCompletedReferrals(userId);
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Project>> fetchActiveReferrals({required String userId}) async {
    try {
      return await _apiClient.fetchActiveReferrals(userId);
    } catch (e) {
      rethrow;
    }
  }
}
