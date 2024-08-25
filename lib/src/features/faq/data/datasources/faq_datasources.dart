import 'package:injectable/injectable.dart';
import 'package:legal_referral_admin/src/core/network/network.dart';
import 'package:legal_referral_admin/src/features/faq/domain/domain.dart';

@singleton
class FAQDatasources {
  FAQDatasources({
    required APIClient apiClient,
  }) : _apiClient = apiClient;

  final APIClient _apiClient;

  Future<FAQ> createFAQ({required FAQ faq}) async {
    try {
      final response = await _apiClient.createFAQ(faq);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<List<FAQ>> fetchFAQs() async {
    try {
      final faqs = await _apiClient.fetchFAQs();
      return faqs;
    } catch (e) {
      rethrow;
    }
  }
}
