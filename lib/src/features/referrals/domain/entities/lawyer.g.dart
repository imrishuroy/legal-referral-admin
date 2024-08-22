// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lawyer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LawyerImpl _$$LawyerImplFromJson(Map<String, dynamic> json) => _$LawyerImpl(
      userId: json['user_id'] as String,
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      avatarUrl: json['avatar_url'] as String?,
      referralCount: (json['referral_count'] as num).toInt(),
    );

Map<String, dynamic> _$$LawyerImplToJson(_$LawyerImpl instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'avatar_url': instance.avatarUrl,
      'referral_count': instance.referralCount,
    };
