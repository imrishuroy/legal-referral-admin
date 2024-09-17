// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'license_verification_user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LicenseVerificationUserImpl _$$LicenseVerificationUserImplFromJson(
        Map<String, dynamic> json) =>
    _$LicenseVerificationUserImpl(
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      licenseNumber: json['license_number'] as String?,
      licenseName: json['license_name'] as String?,
      issueDate: _$JsonConverterFromJson<String, DateTime?>(
          json['issue_date'], const DateTimeConverter().fromJson),
      issueState: json['issue_state'] as String?,
      userId: json['user_id'] as String,
      practiceLocation: json['practice_location'] as String?,
      avatarUrl: json['avatar_url'] as String?,
      licenseId: (json['license_id'] as num?)?.toInt(),
      joinDate: _$JsonConverterFromJson<String, DateTime?>(
          json['join_date'], const DateTimeConverter().fromJson),
      licenseUrl: json['license_url'] as String?,
    );

Map<String, dynamic> _$$LicenseVerificationUserImplToJson(
    _$LicenseVerificationUserImpl instance) {
  final val = <String, dynamic>{
    'first_name': instance.firstName,
    'last_name': instance.lastName,
    'license_number': instance.licenseNumber,
    'license_name': instance.licenseName,
    'issue_date': const DateTimeConverter().toJson(instance.issueDate),
    'issue_state': instance.issueState,
    'user_id': instance.userId,
    'practice_location': instance.practiceLocation,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('avatar_url', instance.avatarUrl);
  return val;
}

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) =>
    json == null ? null : fromJson(json as Json);
