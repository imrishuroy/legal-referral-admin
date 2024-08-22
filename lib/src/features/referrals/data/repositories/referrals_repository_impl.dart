import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:legal_referral_admin/src/core/config/failure.dart';
import 'package:legal_referral_admin/src/core/network/network.dart';
import 'package:legal_referral_admin/src/features/referrals/data/data.dart';
import 'package:legal_referral_admin/src/features/referrals/domain/domain.dart';

@LazySingleton(as: ReferralsRepository)
class ReferralsRepositoryImpl extends ReferralsRepository {
  ReferralsRepositoryImpl({required ReferralsDatasource referralsDatasource})
      : _referralsDatasource = referralsDatasource;

  final ReferralsDatasource _referralsDatasource;

  @override
  Future<Either<Failure, List<Lawyer>>> fetchLawyers() async {
    try {
      final lawyers = await _referralsDatasource.fetchLawyers();
      return Right(lawyers);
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
  Future<Either<Failure, List<Project>>> fetchActiveReferrals({
    required String userId,
  }) async {
    try {
      final activeReferrals = await _referralsDatasource.fetchActiveReferrals(
        userId: userId,
      );
      return Right(activeReferrals);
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
  Future<Either<Failure, List<Project>>> fetchAllReferrals({
    required String userId,
  }) async {
    try {
      final allReferrals = await _referralsDatasource.fetchAllReferrals(
        userId: userId,
      );
      return Right(allReferrals);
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
  Future<Either<Failure, List<Project>>> fetchCompletedReferrals({
    required String userId,
  }) async {
    try {
      final completedReferrals =
          await _referralsDatasource.fetchCompletedReferrals(
        userId: userId,
      );
      return Right(completedReferrals);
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
