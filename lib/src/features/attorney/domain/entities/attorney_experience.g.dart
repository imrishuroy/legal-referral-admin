// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attorney_experience.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AttorneyExperienceImpl _$$AttorneyExperienceImplFromJson(
        Map<String, dynamic> json) =>
    _$AttorneyExperienceImpl(
      experience: json['experience'] == null
          ? null
          : Experience.fromJson(json['experience'] as Map<String, dynamic>),
      firm: json['firm'] == null
          ? null
          : Firm.fromJson(json['firm'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$AttorneyExperienceImplToJson(
        _$AttorneyExperienceImpl instance) =>
    <String, dynamic>{
      'experience': instance.experience,
      'firm': instance.firm,
    };
