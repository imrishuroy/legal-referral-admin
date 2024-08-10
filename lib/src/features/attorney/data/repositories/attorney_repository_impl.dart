import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:legal_referral_admin/src/core/config/failure.dart';
import 'package:legal_referral_admin/src/core/network/network.dart';
import 'package:legal_referral_admin/src/features/attorney/data/data.dart';
import 'package:legal_referral_admin/src/features/attorney/domain/domain.dart';

@LazySingleton(as: AttorneyRepository)
class AttorneyRepositoryImpl extends AttorneyRepository {
  AttorneyRepositoryImpl({
    required AttorneyDatasource attorneyDatasource,
  }) : _attorneyDatasource = attorneyDatasource;

  final AttorneyDatasource _attorneyDatasource;

  @override
  Future<Either<Failure, List<Attorney?>>> fetchAttorneys({
    required int limit,
    required int offset,
  }) async {
    try {
      final attorneys = await _attorneyDatasource.fetchAttorneys(
        limit: limit,
        offset: offset,
      );

      return Right(attorneys);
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
  Future<Either<Failure, AttorneyProfile?>> fetchAttorneyProfile({
    required String userId,
  }) async {
    try {
      final profile = await _attorneyDatasource.fetchAttorneyProfile(
        userId: userId,
      );

      return Right(profile);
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
  Future<Either<Failure, List<Education?>>> fetchEducations({
    required String userId,
  }) async {
    try {
      final educations = await _attorneyDatasource.fetchEducations(
        userId: userId,
      );

      return Right(educations);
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
  Future<Either<Failure, List<AttorneyExperience?>>> fetchExperiences({
    required String userId,
  }) async {
    try {
      final experiences = await _attorneyDatasource.fetchExperiences(
        userId: userId,
      );

      return Right(experiences);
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
  Future<Either<Failure, List<Social?>>> fetchSocials({
    required String userId,
  }) async {
    try {
      final socials = await _attorneyDatasource.fetchSocials(
        userId: userId,
      );

      return Right(socials);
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
