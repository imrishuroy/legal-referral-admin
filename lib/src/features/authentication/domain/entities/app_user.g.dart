// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserImpl _$$UserImplFromJson(Map<String, dynamic> json) => _$UserImpl(
      userId: json['uid'] as String,
      name: json['displayName'] as String,
      email: json['email'] as String,
      profileUrl: json['photoURL'] as String,
    );

Map<String, dynamic> _$$UserImplToJson(_$UserImpl instance) =>
    <String, dynamic>{
      'uid': instance.userId,
      'displayName': instance.name,
      'email': instance.email,
      'photoURL': instance.profileUrl,
    };
