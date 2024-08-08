import 'package:injectable/injectable.dart';
import 'package:legal_referral_admin/src/core/network/network.dart';
import 'package:legal_referral_admin/src/features/attorney/domain/domain.dart';

@singleton
class AttorneyDatasource {
  AttorneyDatasource({
    required APIClient apiClient,
  }) : _apiClient = apiClient;

  final APIClient _apiClient;

  Future<List<Attorney>> fetchAttorneys({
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
}
