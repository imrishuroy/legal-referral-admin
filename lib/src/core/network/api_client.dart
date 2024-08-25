import 'package:dio/dio.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';
import 'package:legal_referral_admin/src/features/attorney/domain/domain.dart';
import 'package:legal_referral_admin/src/features/faq/domain/domain.dart';
import 'package:legal_referral_admin/src/features/license_verification/domain/domain.dart';
import 'package:legal_referral_admin/src/features/referrals/domain/domain.dart';
import 'package:retrofit/retrofit.dart';

part 'api_client.g.dart';

@RestApi()
abstract class APIClient {
  factory APIClient(
    Dio dio, {
    String? baseUrl,
  }) = _APIClient;

  @GET('/')
  Future<String> ping();

  @GET('/users/license-verified')
  Future<List<LicenseVerificationUser?>> fetchLicenseVerifiedUsers(
    @Query('limit') int limit,
    @Query('offset') int offset,
  );

  @GET('/users/license-unverified')
  Future<List<LicenseVerificationUser?>> fetchLicenseUnverifiedUsers(
    @Query('limit') int limit,
    @Query('offset') int offset,
  );

  @PUT('/users/{userid}/approve-license')
  Future<ResponseMsg> approveLicense(
    @Path('userid') String userId,
  );

  @PUT('/users/{userid}/reject-license')
  Future<ResponseMsg> rejectLicense(
    @Path('userid') String userId,
  );

  @GET('/attorneys')
  Future<List<Attorney>> fetchAttorneys(
    @Query('limit') int limit,
    @Query('offset') int offset,
  );

  @GET('/users/{userId}/profile')
  Future<AttorneyProfile?> fetchAttorneyProfile(
    @Path('userId') String userId,
  );

  @GET('/users/{userId}/educations')
  Future<List<Education>> fetchEducations(
    @Path('userId') String userId,
  );

  @GET('/users/{userId}/experiences')
  Future<List<AttorneyExperience>> fetchExperiences(
    @Path('userId') String userId,
  );

  @GET('/socials/{entityType}/{entityId}')
  Future<List<Social?>> fetchSocials(
    @Path('entityType') EntityType entityType,
    @Path('entityId') String entityId,
  );

  @GET('/lawyers')
  Future<List<Lawyer>> fetchLawyers();

  // referrals
  @GET('/referrals/{userId}')
  Future<List<Project>> fetchAllReferrals(
    @Path('userId') String userId,
  );

  @GET('/referrals/completed/{userId}')
  Future<List<Project>> fetchCompletedReferrals(
    @Path('userId') String userId,
  );

  @GET('/referrals/active/{userId}')
  Future<List<Project>> fetchActiveReferrals(
    @Path('userId') String userId,
  );

  @POST('/faqs')
  Future<FAQ> createFAQ(
    @Body() FAQ faq,
  );

  @GET('/faqs')
  Future<List<FAQ>> fetchFAQs();
}
