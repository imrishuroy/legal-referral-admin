import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';
import 'package:legal_referral_admin/src/features/faq/domain/domain.dart';

@lazySingleton
class FAQUsecase {
  FAQUsecase({
    required FAQRepository faqRepository,
  }) : _faqRepository = faqRepository;

  final FAQRepository _faqRepository;

  Future<Either<Failure, List<FAQ>>> fetchFAQs() async {
    try {
      final response = await _faqRepository.fetchFAQs();
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<Either<Failure, FAQ>> createFAQ({required FAQ faq}) async {
    try {
      final response = await _faqRepository.createFAQ(faq: faq);
      return response;
    } catch (e) {
      rethrow;
    }
  }
}
