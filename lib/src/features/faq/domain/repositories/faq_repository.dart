import 'package:dartz/dartz.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';
import 'package:legal_referral_admin/src/features/faq/domain/domain.dart';

abstract class FAQRepository {
  Future<Either<Failure, FAQ>> createFAQ({required FAQ faq});

  Future<Either<Failure, List<FAQ>>> fetchFAQs();
}
