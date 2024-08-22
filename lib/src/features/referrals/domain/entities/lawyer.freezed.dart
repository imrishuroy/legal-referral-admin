// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lawyer.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Lawyer _$LawyerFromJson(Map<String, dynamic> json) {
  return _Lawyer.fromJson(json);
}

/// @nodoc
mixin _$Lawyer {
  @JsonKey(name: 'user_id')
  String get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'first_name')
  String? get firstName => throw _privateConstructorUsedError;
  @JsonKey(name: 'last_name')
  String? get lastName => throw _privateConstructorUsedError;
  @JsonKey(name: 'avatar_url')
  String? get avatarUrl => throw _privateConstructorUsedError;
  @JsonKey(name: 'referral_count')
  int get referralCount => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LawyerCopyWith<Lawyer> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LawyerCopyWith<$Res> {
  factory $LawyerCopyWith(Lawyer value, $Res Function(Lawyer) then) =
      _$LawyerCopyWithImpl<$Res, Lawyer>;
  @useResult
  $Res call(
      {@JsonKey(name: 'user_id') String userId,
      @JsonKey(name: 'first_name') String? firstName,
      @JsonKey(name: 'last_name') String? lastName,
      @JsonKey(name: 'avatar_url') String? avatarUrl,
      @JsonKey(name: 'referral_count') int referralCount});
}

/// @nodoc
class _$LawyerCopyWithImpl<$Res, $Val extends Lawyer>
    implements $LawyerCopyWith<$Res> {
  _$LawyerCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? avatarUrl = freezed,
    Object? referralCount = null,
  }) {
    return _then(_value.copyWith(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      firstName: freezed == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      avatarUrl: freezed == avatarUrl
          ? _value.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      referralCount: null == referralCount
          ? _value.referralCount
          : referralCount // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LawyerImplCopyWith<$Res> implements $LawyerCopyWith<$Res> {
  factory _$$LawyerImplCopyWith(
          _$LawyerImpl value, $Res Function(_$LawyerImpl) then) =
      __$$LawyerImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'user_id') String userId,
      @JsonKey(name: 'first_name') String? firstName,
      @JsonKey(name: 'last_name') String? lastName,
      @JsonKey(name: 'avatar_url') String? avatarUrl,
      @JsonKey(name: 'referral_count') int referralCount});
}

/// @nodoc
class __$$LawyerImplCopyWithImpl<$Res>
    extends _$LawyerCopyWithImpl<$Res, _$LawyerImpl>
    implements _$$LawyerImplCopyWith<$Res> {
  __$$LawyerImplCopyWithImpl(
      _$LawyerImpl _value, $Res Function(_$LawyerImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? avatarUrl = freezed,
    Object? referralCount = null,
  }) {
    return _then(_$LawyerImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      firstName: freezed == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      avatarUrl: freezed == avatarUrl
          ? _value.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      referralCount: null == referralCount
          ? _value.referralCount
          : referralCount // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LawyerImpl implements _Lawyer {
  const _$LawyerImpl(
      {@JsonKey(name: 'user_id') required this.userId,
      @JsonKey(name: 'first_name') required this.firstName,
      @JsonKey(name: 'last_name') required this.lastName,
      @JsonKey(name: 'avatar_url') required this.avatarUrl,
      @JsonKey(name: 'referral_count') required this.referralCount});

  factory _$LawyerImpl.fromJson(Map<String, dynamic> json) =>
      _$$LawyerImplFromJson(json);

  @override
  @JsonKey(name: 'user_id')
  final String userId;
  @override
  @JsonKey(name: 'first_name')
  final String? firstName;
  @override
  @JsonKey(name: 'last_name')
  final String? lastName;
  @override
  @JsonKey(name: 'avatar_url')
  final String? avatarUrl;
  @override
  @JsonKey(name: 'referral_count')
  final int referralCount;

  @override
  String toString() {
    return 'Lawyer(userId: $userId, firstName: $firstName, lastName: $lastName, avatarUrl: $avatarUrl, referralCount: $referralCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LawyerImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.avatarUrl, avatarUrl) ||
                other.avatarUrl == avatarUrl) &&
            (identical(other.referralCount, referralCount) ||
                other.referralCount == referralCount));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, userId, firstName, lastName, avatarUrl, referralCount);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LawyerImplCopyWith<_$LawyerImpl> get copyWith =>
      __$$LawyerImplCopyWithImpl<_$LawyerImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LawyerImplToJson(
      this,
    );
  }
}

abstract class _Lawyer implements Lawyer {
  const factory _Lawyer(
          {@JsonKey(name: 'user_id') required final String userId,
          @JsonKey(name: 'first_name') required final String? firstName,
          @JsonKey(name: 'last_name') required final String? lastName,
          @JsonKey(name: 'avatar_url') required final String? avatarUrl,
          @JsonKey(name: 'referral_count') required final int referralCount}) =
      _$LawyerImpl;

  factory _Lawyer.fromJson(Map<String, dynamic> json) = _$LawyerImpl.fromJson;

  @override
  @JsonKey(name: 'user_id')
  String get userId;
  @override
  @JsonKey(name: 'first_name')
  String? get firstName;
  @override
  @JsonKey(name: 'last_name')
  String? get lastName;
  @override
  @JsonKey(name: 'avatar_url')
  String? get avatarUrl;
  @override
  @JsonKey(name: 'referral_count')
  int get referralCount;
  @override
  @JsonKey(ignore: true)
  _$$LawyerImplCopyWith<_$LawyerImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
