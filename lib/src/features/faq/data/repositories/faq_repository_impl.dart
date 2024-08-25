import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:legal_referral_admin/src/core/config/failure.dart';
import 'package:legal_referral_admin/src/core/network/network.dart';
import 'package:legal_referral_admin/src/features/faq/data/data.dart';
import 'package:legal_referral_admin/src/features/faq/domain/domain.dart';

@LazySingleton(as: FAQRepository)
class FAQRepositoryImpl extends FAQRepository {
  FAQRepositoryImpl({
    required FAQDatasources faqDatasources,
  }) : _faqDatasources = faqDatasources;

  final FAQDatasources _faqDatasources;

  @override
  Future<Either<Failure, FAQ>> createFAQ({
    required FAQ faq,
  }) async {
    try {
      final response = await _faqDatasources.createFAQ(faq: faq);
      return Right(response);
    } on DioException catch (error) {
      final dioError = DioExceptions.fromDioError(error);
      return Left(
        Failure(
          statusCode: dioError.statusCode,
          message: dioError.message,
        ),
      );
    }
  }

  @override
  Future<Either<Failure, List<FAQ>>> fetchFAQs() async {
    try {
      final faqs = await _faqDatasources.fetchFAQs();
      return Right(faqs);
    } on DioException catch (error) {
      final dioError = DioExceptions.fromDioError(error);
      return Left(
        Failure(
          statusCode: dioError.statusCode,
          message: dioError.message,
        ),
      );
    }
  }
}
