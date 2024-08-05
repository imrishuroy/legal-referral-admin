import 'package:injectable/injectable.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';
import 'package:legal_referral_admin/src/core/network/network.dart';
import 'package:legal_referral_admin/src/features/license_verification/domain/domain.dart';

@singleton
class VerificationDataSource {
  VerificationDataSource({
    required APIClient apiClient,
  }) : _apiClient = apiClient;

  final APIClient _apiClient;

  Future<String> ping() async {
    return _apiClient.ping();
  }

  Future<List<LicenseVerificationUser?>> fetchLicenseVerifiedUsers({
    required int limit,
    required int offset,
  }) async {
    try {
      return await _apiClient.fetchLicenseVerifiedUsers(
        limit,
        offset,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<List<LicenseVerificationUser?>> fetchLicenseUnverifiedUsers({
    required int limit,
    required int offset,
  }) async {
    try {
      return await _apiClient.fetchLicenseUnverifiedUsers(
        limit,
        offset,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<ResponseMsg> approveLicense({
    required String userId,
  }) async {
    try {
      return await _apiClient.approveLicense(
        userId,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<ResponseMsg> rejectLicense({
    required String userId,
  }) async {
    try {
      return await _apiClient.rejectLicense(
        userId,
      );
    } catch (e) {
      rethrow;
    }
  }
}
