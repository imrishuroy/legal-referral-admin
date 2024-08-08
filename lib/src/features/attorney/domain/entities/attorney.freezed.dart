// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attorney.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Attorney _$AttorneyFromJson(Map<String, dynamic> json) {
  return _Attorney.fromJson(json);
}

/// @nodoc
mixin _$Attorney {
  @JsonKey(name: 'user_id')
  String get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'contingency_price')
  String? get contingencyPrice => throw _privateConstructorUsedError;
  @JsonKey(name: 'hybrid_price')
  String? get hybridPrice => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_connections')
  int get totalConnections => throw _privateConstructorUsedError;
  @JsonKey(name: 'per_hearing_price')
  double? get perHearingPrice => throw _privateConstructorUsedError;
  @JsonKey(name: 'per_hour_price')
  double? get perHourPrice => throw _privateConstructorUsedError;
  @JsonKey(name: 'service_type')
  String? get serviceType => throw _privateConstructorUsedError;
  @JsonKey(name: 'price_id')
  int? get priceId => throw _privateConstructorUsedError;
  @JsonKey(name: 'practice_location')
  String? get practiceLocation => throw _privateConstructorUsedError;
  @JsonKey(name: 'first_name')
  String? get firstName => throw _privateConstructorUsedError;
  @JsonKey(name: 'last_name')
  String? get lastName => throw _privateConstructorUsedError;
  @JsonKey(name: 'practice_area')
  String? get practiceArea => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AttorneyCopyWith<Attorney> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AttorneyCopyWith<$Res> {
  factory $AttorneyCopyWith(Attorney value, $Res Function(Attorney) then) =
      _$AttorneyCopyWithImpl<$Res, Attorney>;
  @useResult
  $Res call(
      {@JsonKey(name: 'user_id') String userId,
      @JsonKey(name: 'contingency_price') String? contingencyPrice,
      @JsonKey(name: 'hybrid_price') String? hybridPrice,
      @JsonKey(name: 'total_connections') int totalConnections,
      @JsonKey(name: 'per_hearing_price') double? perHearingPrice,
      @JsonKey(name: 'per_hour_price') double? perHourPrice,
      @JsonKey(name: 'service_type') String? serviceType,
      @JsonKey(name: 'price_id') int? priceId,
      @JsonKey(name: 'practice_location') String? practiceLocation,
      @JsonKey(name: 'first_name') String? firstName,
      @JsonKey(name: 'last_name') String? lastName,
      @JsonKey(name: 'practice_area') String? practiceArea});
}

/// @nodoc
class _$AttorneyCopyWithImpl<$Res, $Val extends Attorney>
    implements $AttorneyCopyWith<$Res> {
  _$AttorneyCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? contingencyPrice = freezed,
    Object? hybridPrice = freezed,
    Object? totalConnections = null,
    Object? perHearingPrice = freezed,
    Object? perHourPrice = freezed,
    Object? serviceType = freezed,
    Object? priceId = freezed,
    Object? practiceLocation = freezed,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? practiceArea = freezed,
  }) {
    return _then(_value.copyWith(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      contingencyPrice: freezed == contingencyPrice
          ? _value.contingencyPrice
          : contingencyPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      hybridPrice: freezed == hybridPrice
          ? _value.hybridPrice
          : hybridPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      totalConnections: null == totalConnections
          ? _value.totalConnections
          : totalConnections // ignore: cast_nullable_to_non_nullable
              as int,
      perHearingPrice: freezed == perHearingPrice
          ? _value.perHearingPrice
          : perHearingPrice // ignore: cast_nullable_to_non_nullable
              as double?,
      perHourPrice: freezed == perHourPrice
          ? _value.perHourPrice
          : perHourPrice // ignore: cast_nullable_to_non_nullable
              as double?,
      serviceType: freezed == serviceType
          ? _value.serviceType
          : serviceType // ignore: cast_nullable_to_non_nullable
              as String?,
      priceId: freezed == priceId
          ? _value.priceId
          : priceId // ignore: cast_nullable_to_non_nullable
              as int?,
      practiceLocation: freezed == practiceLocation
          ? _value.practiceLocation
          : practiceLocation // ignore: cast_nullable_to_non_nullable
              as String?,
      firstName: freezed == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      practiceArea: freezed == practiceArea
          ? _value.practiceArea
          : practiceArea // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AttorneyImplCopyWith<$Res>
    implements $AttorneyCopyWith<$Res> {
  factory _$$AttorneyImplCopyWith(
          _$AttorneyImpl value, $Res Function(_$AttorneyImpl) then) =
      __$$AttorneyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'user_id') String userId,
      @JsonKey(name: 'contingency_price') String? contingencyPrice,
      @JsonKey(name: 'hybrid_price') String? hybridPrice,
      @JsonKey(name: 'total_connections') int totalConnections,
      @JsonKey(name: 'per_hearing_price') double? perHearingPrice,
      @JsonKey(name: 'per_hour_price') double? perHourPrice,
      @JsonKey(name: 'service_type') String? serviceType,
      @JsonKey(name: 'price_id') int? priceId,
      @JsonKey(name: 'practice_location') String? practiceLocation,
      @JsonKey(name: 'first_name') String? firstName,
      @JsonKey(name: 'last_name') String? lastName,
      @JsonKey(name: 'practice_area') String? practiceArea});
}

/// @nodoc
class __$$AttorneyImplCopyWithImpl<$Res>
    extends _$AttorneyCopyWithImpl<$Res, _$AttorneyImpl>
    implements _$$AttorneyImplCopyWith<$Res> {
  __$$AttorneyImplCopyWithImpl(
      _$AttorneyImpl _value, $Res Function(_$AttorneyImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? contingencyPrice = freezed,
    Object? hybridPrice = freezed,
    Object? totalConnections = null,
    Object? perHearingPrice = freezed,
    Object? perHourPrice = freezed,
    Object? serviceType = freezed,
    Object? priceId = freezed,
    Object? practiceLocation = freezed,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? practiceArea = freezed,
  }) {
    return _then(_$AttorneyImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      contingencyPrice: freezed == contingencyPrice
          ? _value.contingencyPrice
          : contingencyPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      hybridPrice: freezed == hybridPrice
          ? _value.hybridPrice
          : hybridPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      totalConnections: null == totalConnections
          ? _value.totalConnections
          : totalConnections // ignore: cast_nullable_to_non_nullable
              as int,
      perHearingPrice: freezed == perHearingPrice
          ? _value.perHearingPrice
          : perHearingPrice // ignore: cast_nullable_to_non_nullable
              as double?,
      perHourPrice: freezed == perHourPrice
          ? _value.perHourPrice
          : perHourPrice // ignore: cast_nullable_to_non_nullable
              as double?,
      serviceType: freezed == serviceType
          ? _value.serviceType
          : serviceType // ignore: cast_nullable_to_non_nullable
              as String?,
      priceId: freezed == priceId
          ? _value.priceId
          : priceId // ignore: cast_nullable_to_non_nullable
              as int?,
      practiceLocation: freezed == practiceLocation
          ? _value.practiceLocation
          : practiceLocation // ignore: cast_nullable_to_non_nullable
              as String?,
      firstName: freezed == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      practiceArea: freezed == practiceArea
          ? _value.practiceArea
          : practiceArea // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AttorneyImpl implements _Attorney {
  const _$AttorneyImpl(
      {@JsonKey(name: 'user_id') required this.userId,
      @JsonKey(name: 'contingency_price') this.contingencyPrice,
      @JsonKey(name: 'hybrid_price') this.hybridPrice,
      @JsonKey(name: 'total_connections') this.totalConnections = 0,
      @JsonKey(name: 'per_hearing_price') this.perHearingPrice,
      @JsonKey(name: 'per_hour_price') this.perHourPrice,
      @JsonKey(name: 'service_type') this.serviceType,
      @JsonKey(name: 'price_id') this.priceId,
      @JsonKey(name: 'practice_location') this.practiceLocation,
      @JsonKey(name: 'first_name') this.firstName,
      @JsonKey(name: 'last_name') this.lastName,
      @JsonKey(name: 'practice_area') this.practiceArea});

  factory _$AttorneyImpl.fromJson(Map<String, dynamic> json) =>
      _$$AttorneyImplFromJson(json);

  @override
  @JsonKey(name: 'user_id')
  final String userId;
  @override
  @JsonKey(name: 'contingency_price')
  final String? contingencyPrice;
  @override
  @JsonKey(name: 'hybrid_price')
  final String? hybridPrice;
  @override
  @JsonKey(name: 'total_connections')
  final int totalConnections;
  @override
  @JsonKey(name: 'per_hearing_price')
  final double? perHearingPrice;
  @override
  @JsonKey(name: 'per_hour_price')
  final double? perHourPrice;
  @override
  @JsonKey(name: 'service_type')
  final String? serviceType;
  @override
  @JsonKey(name: 'price_id')
  final int? priceId;
  @override
  @JsonKey(name: 'practice_location')
  final String? practiceLocation;
  @override
  @JsonKey(name: 'first_name')
  final String? firstName;
  @override
  @JsonKey(name: 'last_name')
  final String? lastName;
  @override
  @JsonKey(name: 'practice_area')
  final String? practiceArea;

  @override
  String toString() {
    return 'Attorney(userId: $userId, contingencyPrice: $contingencyPrice, hybridPrice: $hybridPrice, totalConnections: $totalConnections, perHearingPrice: $perHearingPrice, perHourPrice: $perHourPrice, serviceType: $serviceType, priceId: $priceId, practiceLocation: $practiceLocation, firstName: $firstName, lastName: $lastName, practiceArea: $practiceArea)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AttorneyImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.contingencyPrice, contingencyPrice) ||
                other.contingencyPrice == contingencyPrice) &&
            (identical(other.hybridPrice, hybridPrice) ||
                other.hybridPrice == hybridPrice) &&
            (identical(other.totalConnections, totalConnections) ||
                other.totalConnections == totalConnections) &&
            (identical(other.perHearingPrice, perHearingPrice) ||
                other.perHearingPrice == perHearingPrice) &&
            (identical(other.perHourPrice, perHourPrice) ||
                other.perHourPrice == perHourPrice) &&
            (identical(other.serviceType, serviceType) ||
                other.serviceType == serviceType) &&
            (identical(other.priceId, priceId) || other.priceId == priceId) &&
            (identical(other.practiceLocation, practiceLocation) ||
                other.practiceLocation == practiceLocation) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.practiceArea, practiceArea) ||
                other.practiceArea == practiceArea));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      userId,
      contingencyPrice,
      hybridPrice,
      totalConnections,
      perHearingPrice,
      perHourPrice,
      serviceType,
      priceId,
      practiceLocation,
      firstName,
      lastName,
      practiceArea);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AttorneyImplCopyWith<_$AttorneyImpl> get copyWith =>
      __$$AttorneyImplCopyWithImpl<_$AttorneyImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AttorneyImplToJson(
      this,
    );
  }
}

abstract class _Attorney implements Attorney {
  const factory _Attorney(
          {@JsonKey(name: 'user_id') required final String userId,
          @JsonKey(name: 'contingency_price') final String? contingencyPrice,
          @JsonKey(name: 'hybrid_price') final String? hybridPrice,
          @JsonKey(name: 'total_connections') final int totalConnections,
          @JsonKey(name: 'per_hearing_price') final double? perHearingPrice,
          @JsonKey(name: 'per_hour_price') final double? perHourPrice,
          @JsonKey(name: 'service_type') final String? serviceType,
          @JsonKey(name: 'price_id') final int? priceId,
          @JsonKey(name: 'practice_location') final String? practiceLocation,
          @JsonKey(name: 'first_name') final String? firstName,
          @JsonKey(name: 'last_name') final String? lastName,
          @JsonKey(name: 'practice_area') final String? practiceArea}) =
      _$AttorneyImpl;

  factory _Attorney.fromJson(Map<String, dynamic> json) =
      _$AttorneyImpl.fromJson;

  @override
  @JsonKey(name: 'user_id')
  String get userId;
  @override
  @JsonKey(name: 'contingency_price')
  String? get contingencyPrice;
  @override
  @JsonKey(name: 'hybrid_price')
  String? get hybridPrice;
  @override
  @JsonKey(name: 'total_connections')
  int get totalConnections;
  @override
  @JsonKey(name: 'per_hearing_price')
  double? get perHearingPrice;
  @override
  @JsonKey(name: 'per_hour_price')
  double? get perHourPrice;
  @override
  @JsonKey(name: 'service_type')
  String? get serviceType;
  @override
  @JsonKey(name: 'price_id')
  int? get priceId;
  @override
  @JsonKey(name: 'practice_location')
  String? get practiceLocation;
  @override
  @JsonKey(name: 'first_name')
  String? get firstName;
  @override
  @JsonKey(name: 'last_name')
  String? get lastName;
  @override
  @JsonKey(name: 'practice_area')
  String? get practiceArea;
  @override
  @JsonKey(ignore: true)
  _$$AttorneyImplCopyWith<_$AttorneyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
