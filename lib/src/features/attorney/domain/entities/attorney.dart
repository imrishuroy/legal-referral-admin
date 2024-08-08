import 'package:freezed_annotation/freezed_annotation.dart';

part 'attorney.freezed.dart';
part 'attorney.g.dart';

@freezed
class Attorney with _$Attorney {
  const factory Attorney({
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'contingency_price') String? contingencyPrice,
    @JsonKey(name: 'hybrid_price') String? hybridPrice,
    @JsonKey(name: 'total_connections') @Default(0) int totalConnections,
    @JsonKey(name: 'per_hearing_price') double? perHearingPrice,
    @JsonKey(name: 'per_hour_price') double? perHourPrice,
    @JsonKey(name: 'service_type') String? serviceType,
    @JsonKey(name: 'price_id') int? priceId,
    @JsonKey(name: 'practice_location') String? practiceLocation,
    @JsonKey(name: 'first_name') String? firstName,
    @JsonKey(name: 'last_name') String? lastName,
    @JsonKey(name: 'practice_area') String? practiceArea,
  }) = _Attorney;

  factory Attorney.fromJson(Map<String, dynamic> json) =>
      _$AttorneyFromJson(json);
}
