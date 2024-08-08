// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attorney.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AttorneyImpl _$$AttorneyImplFromJson(Map<String, dynamic> json) =>
    _$AttorneyImpl(
      userId: json['user_id'] as String,
      contingencyPrice: json['contingency_price'] as String?,
      hybridPrice: json['hybrid_price'] as String?,
      totalConnections: (json['total_connections'] as num?)?.toInt() ?? 0,
      perHearingPrice: (json['per_hearing_price'] as num?)?.toDouble(),
      perHourPrice: (json['per_hour_price'] as num?)?.toDouble(),
      serviceType: json['service_type'] as String?,
      priceId: (json['price_id'] as num?)?.toInt(),
      practiceLocation: json['practice_location'] as String?,
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      practiceArea: json['practice_area'] as String?,
    );

Map<String, dynamic> _$$AttorneyImplToJson(_$AttorneyImpl instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'contingency_price': instance.contingencyPrice,
      'hybrid_price': instance.hybridPrice,
      'total_connections': instance.totalConnections,
      'per_hearing_price': instance.perHearingPrice,
      'per_hour_price': instance.perHourPrice,
      'service_type': instance.serviceType,
      'price_id': instance.priceId,
      'practice_location': instance.practiceLocation,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'practice_area': instance.practiceArea,
    };
