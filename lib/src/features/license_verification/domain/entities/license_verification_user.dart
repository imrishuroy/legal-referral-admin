import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:legal_referral_admin/src/features/auth/domain/domain.dart';

part 'license_verification_user.freezed.dart';
part 'license_verification_user.g.dart';

@freezed
class LicenseVerificationUser with _$LicenseVerificationUser {
  const factory LicenseVerificationUser({
    @JsonKey(name: 'first_name') required String? firstName,
    @JsonKey(name: 'last_name') required String? lastName,
    @JsonKey(name: 'license_number') required String? licenseNumber,
    @JsonKey(name: 'license_name') required String? licenseName,
    @DateTimeConverter()
    @JsonKey(name: 'issue_date')
    required DateTime? issueDate,
    @JsonKey(name: 'issue_state') required String? issueState,
    @JsonKey(name: 'user_id', includeIfNull: false) required String userId,
    @JsonKey(name: 'practice_location') String? practiceLocation,
    @JsonKey(name: 'avatar_url', includeIfNull: false) String? avatarUrl,
    @JsonKey(name: 'license_id', includeToJson: false) int? licenseId,
    @DateTimeConverter()
    @JsonKey(name: 'join_date', includeToJson: false)
    DateTime? joinDate,
    @JsonKey(name: 'license_url', includeToJson: false) String? licenseUrl,
  }) = _LicenseVerificationUser;

  factory LicenseVerificationUser.fromJson(Map<String, dynamic> json) =>
      _$LicenseVerificationUserFromJson(json);
}
