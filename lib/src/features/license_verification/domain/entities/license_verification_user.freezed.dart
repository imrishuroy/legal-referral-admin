// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'license_verification_user.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LicenseVerificationUser _$LicenseVerificationUserFromJson(
    Map<String, dynamic> json) {
  return _LicenseVerificationUser.fromJson(json);
}

/// @nodoc
mixin _$LicenseVerificationUser {
  @JsonKey(name: 'first_name')
  String? get firstName => throw _privateConstructorUsedError;
  @JsonKey(name: 'last_name')
  String? get lastName => throw _privateConstructorUsedError;
  @JsonKey(name: 'license_number')
  String? get licenseNumber => throw _privateConstructorUsedError;
  @JsonKey(name: 'license_name')
  String? get licenseName => throw _privateConstructorUsedError;
  @DateTimeConverter()
  @JsonKey(name: 'issue_date')
  DateTime? get issueDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'issue_state')
  String? get issueState => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id', includeIfNull: false)
  String get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'practice_location')
  String? get practiceLocation => throw _privateConstructorUsedError;
  @JsonKey(name: 'avatar_url', includeIfNull: false)
  String? get avatarUrl => throw _privateConstructorUsedError;
  @JsonKey(name: 'license_id', includeToJson: false)
  int? get licenseId => throw _privateConstructorUsedError;
  @DateTimeConverter()
  @JsonKey(name: 'join_date', includeToJson: false)
  DateTime? get joinDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'license_url', includeToJson: false)
  String? get licenseUrl => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LicenseVerificationUserCopyWith<LicenseVerificationUser> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LicenseVerificationUserCopyWith<$Res> {
  factory $LicenseVerificationUserCopyWith(LicenseVerificationUser value,
          $Res Function(LicenseVerificationUser) then) =
      _$LicenseVerificationUserCopyWithImpl<$Res, LicenseVerificationUser>;
  @useResult
  $Res call(
      {@JsonKey(name: 'first_name') String? firstName,
      @JsonKey(name: 'last_name') String? lastName,
      @JsonKey(name: 'license_number') String? licenseNumber,
      @JsonKey(name: 'license_name') String? licenseName,
      @DateTimeConverter() @JsonKey(name: 'issue_date') DateTime? issueDate,
      @JsonKey(name: 'issue_state') String? issueState,
      @JsonKey(name: 'user_id', includeIfNull: false) String userId,
      @JsonKey(name: 'practice_location') String? practiceLocation,
      @JsonKey(name: 'avatar_url', includeIfNull: false) String? avatarUrl,
      @JsonKey(name: 'license_id', includeToJson: false) int? licenseId,
      @DateTimeConverter()
      @JsonKey(name: 'join_date', includeToJson: false)
      DateTime? joinDate,
      @JsonKey(name: 'license_url', includeToJson: false) String? licenseUrl});
}

/// @nodoc
class _$LicenseVerificationUserCopyWithImpl<$Res,
        $Val extends LicenseVerificationUser>
    implements $LicenseVerificationUserCopyWith<$Res> {
  _$LicenseVerificationUserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? licenseNumber = freezed,
    Object? licenseName = freezed,
    Object? issueDate = freezed,
    Object? issueState = freezed,
    Object? userId = null,
    Object? practiceLocation = freezed,
    Object? avatarUrl = freezed,
    Object? licenseId = freezed,
    Object? joinDate = freezed,
    Object? licenseUrl = freezed,
  }) {
    return _then(_value.copyWith(
      firstName: freezed == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      licenseNumber: freezed == licenseNumber
          ? _value.licenseNumber
          : licenseNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      licenseName: freezed == licenseName
          ? _value.licenseName
          : licenseName // ignore: cast_nullable_to_non_nullable
              as String?,
      issueDate: freezed == issueDate
          ? _value.issueDate
          : issueDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      issueState: freezed == issueState
          ? _value.issueState
          : issueState // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      practiceLocation: freezed == practiceLocation
          ? _value.practiceLocation
          : practiceLocation // ignore: cast_nullable_to_non_nullable
              as String?,
      avatarUrl: freezed == avatarUrl
          ? _value.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      licenseId: freezed == licenseId
          ? _value.licenseId
          : licenseId // ignore: cast_nullable_to_non_nullable
              as int?,
      joinDate: freezed == joinDate
          ? _value.joinDate
          : joinDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      licenseUrl: freezed == licenseUrl
          ? _value.licenseUrl
          : licenseUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LicenseVerificationUserImplCopyWith<$Res>
    implements $LicenseVerificationUserCopyWith<$Res> {
  factory _$$LicenseVerificationUserImplCopyWith(
          _$LicenseVerificationUserImpl value,
          $Res Function(_$LicenseVerificationUserImpl) then) =
      __$$LicenseVerificationUserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'first_name') String? firstName,
      @JsonKey(name: 'last_name') String? lastName,
      @JsonKey(name: 'license_number') String? licenseNumber,
      @JsonKey(name: 'license_name') String? licenseName,
      @DateTimeConverter() @JsonKey(name: 'issue_date') DateTime? issueDate,
      @JsonKey(name: 'issue_state') String? issueState,
      @JsonKey(name: 'user_id', includeIfNull: false) String userId,
      @JsonKey(name: 'practice_location') String? practiceLocation,
      @JsonKey(name: 'avatar_url', includeIfNull: false) String? avatarUrl,
      @JsonKey(name: 'license_id', includeToJson: false) int? licenseId,
      @DateTimeConverter()
      @JsonKey(name: 'join_date', includeToJson: false)
      DateTime? joinDate,
      @JsonKey(name: 'license_url', includeToJson: false) String? licenseUrl});
}

/// @nodoc
class __$$LicenseVerificationUserImplCopyWithImpl<$Res>
    extends _$LicenseVerificationUserCopyWithImpl<$Res,
        _$LicenseVerificationUserImpl>
    implements _$$LicenseVerificationUserImplCopyWith<$Res> {
  __$$LicenseVerificationUserImplCopyWithImpl(
      _$LicenseVerificationUserImpl _value,
      $Res Function(_$LicenseVerificationUserImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? licenseNumber = freezed,
    Object? licenseName = freezed,
    Object? issueDate = freezed,
    Object? issueState = freezed,
    Object? userId = null,
    Object? practiceLocation = freezed,
    Object? avatarUrl = freezed,
    Object? licenseId = freezed,
    Object? joinDate = freezed,
    Object? licenseUrl = freezed,
  }) {
    return _then(_$LicenseVerificationUserImpl(
      firstName: freezed == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      licenseNumber: freezed == licenseNumber
          ? _value.licenseNumber
          : licenseNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      licenseName: freezed == licenseName
          ? _value.licenseName
          : licenseName // ignore: cast_nullable_to_non_nullable
              as String?,
      issueDate: freezed == issueDate
          ? _value.issueDate
          : issueDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      issueState: freezed == issueState
          ? _value.issueState
          : issueState // ignore: cast_nullable_to_non_nullable
              as String?,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      practiceLocation: freezed == practiceLocation
          ? _value.practiceLocation
          : practiceLocation // ignore: cast_nullable_to_non_nullable
              as String?,
      avatarUrl: freezed == avatarUrl
          ? _value.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      licenseId: freezed == licenseId
          ? _value.licenseId
          : licenseId // ignore: cast_nullable_to_non_nullable
              as int?,
      joinDate: freezed == joinDate
          ? _value.joinDate
          : joinDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      licenseUrl: freezed == licenseUrl
          ? _value.licenseUrl
          : licenseUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LicenseVerificationUserImpl implements _LicenseVerificationUser {
  const _$LicenseVerificationUserImpl(
      {@JsonKey(name: 'first_name') required this.firstName,
      @JsonKey(name: 'last_name') required this.lastName,
      @JsonKey(name: 'license_number') required this.licenseNumber,
      @JsonKey(name: 'license_name') required this.licenseName,
      @DateTimeConverter() @JsonKey(name: 'issue_date') required this.issueDate,
      @JsonKey(name: 'issue_state') required this.issueState,
      @JsonKey(name: 'user_id', includeIfNull: false) required this.userId,
      @JsonKey(name: 'practice_location') this.practiceLocation,
      @JsonKey(name: 'avatar_url', includeIfNull: false) this.avatarUrl,
      @JsonKey(name: 'license_id', includeToJson: false) this.licenseId,
      @DateTimeConverter()
      @JsonKey(name: 'join_date', includeToJson: false)
      this.joinDate,
      @JsonKey(name: 'license_url', includeToJson: false) this.licenseUrl});

  factory _$LicenseVerificationUserImpl.fromJson(Map<String, dynamic> json) =>
      _$$LicenseVerificationUserImplFromJson(json);

  @override
  @JsonKey(name: 'first_name')
  final String? firstName;
  @override
  @JsonKey(name: 'last_name')
  final String? lastName;
  @override
  @JsonKey(name: 'license_number')
  final String? licenseNumber;
  @override
  @JsonKey(name: 'license_name')
  final String? licenseName;
  @override
  @DateTimeConverter()
  @JsonKey(name: 'issue_date')
  final DateTime? issueDate;
  @override
  @JsonKey(name: 'issue_state')
  final String? issueState;
  @override
  @JsonKey(name: 'user_id', includeIfNull: false)
  final String userId;
  @override
  @JsonKey(name: 'practice_location')
  final String? practiceLocation;
  @override
  @JsonKey(name: 'avatar_url', includeIfNull: false)
  final String? avatarUrl;
  @override
  @JsonKey(name: 'license_id', includeToJson: false)
  final int? licenseId;
  @override
  @DateTimeConverter()
  @JsonKey(name: 'join_date', includeToJson: false)
  final DateTime? joinDate;
  @override
  @JsonKey(name: 'license_url', includeToJson: false)
  final String? licenseUrl;

  @override
  String toString() {
    return 'LicenseVerificationUser(firstName: $firstName, lastName: $lastName, licenseNumber: $licenseNumber, licenseName: $licenseName, issueDate: $issueDate, issueState: $issueState, userId: $userId, practiceLocation: $practiceLocation, avatarUrl: $avatarUrl, licenseId: $licenseId, joinDate: $joinDate, licenseUrl: $licenseUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LicenseVerificationUserImpl &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.licenseNumber, licenseNumber) ||
                other.licenseNumber == licenseNumber) &&
            (identical(other.licenseName, licenseName) ||
                other.licenseName == licenseName) &&
            (identical(other.issueDate, issueDate) ||
                other.issueDate == issueDate) &&
            (identical(other.issueState, issueState) ||
                other.issueState == issueState) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.practiceLocation, practiceLocation) ||
                other.practiceLocation == practiceLocation) &&
            (identical(other.avatarUrl, avatarUrl) ||
                other.avatarUrl == avatarUrl) &&
            (identical(other.licenseId, licenseId) ||
                other.licenseId == licenseId) &&
            (identical(other.joinDate, joinDate) ||
                other.joinDate == joinDate) &&
            (identical(other.licenseUrl, licenseUrl) ||
                other.licenseUrl == licenseUrl));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      firstName,
      lastName,
      licenseNumber,
      licenseName,
      issueDate,
      issueState,
      userId,
      practiceLocation,
      avatarUrl,
      licenseId,
      joinDate,
      licenseUrl);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LicenseVerificationUserImplCopyWith<_$LicenseVerificationUserImpl>
      get copyWith => __$$LicenseVerificationUserImplCopyWithImpl<
          _$LicenseVerificationUserImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LicenseVerificationUserImplToJson(
      this,
    );
  }
}

abstract class _LicenseVerificationUser implements LicenseVerificationUser {
  const factory _LicenseVerificationUser(
      {@JsonKey(name: 'first_name') required final String? firstName,
      @JsonKey(name: 'last_name') required final String? lastName,
      @JsonKey(name: 'license_number') required final String? licenseNumber,
      @JsonKey(name: 'license_name') required final String? licenseName,
      @DateTimeConverter()
      @JsonKey(name: 'issue_date')
      required final DateTime? issueDate,
      @JsonKey(name: 'issue_state') required final String? issueState,
      @JsonKey(name: 'user_id', includeIfNull: false)
      required final String userId,
      @JsonKey(name: 'practice_location') final String? practiceLocation,
      @JsonKey(name: 'avatar_url', includeIfNull: false)
      final String? avatarUrl,
      @JsonKey(name: 'license_id', includeToJson: false) final int? licenseId,
      @DateTimeConverter()
      @JsonKey(name: 'join_date', includeToJson: false)
      final DateTime? joinDate,
      @JsonKey(name: 'license_url', includeToJson: false)
      final String? licenseUrl}) = _$LicenseVerificationUserImpl;

  factory _LicenseVerificationUser.fromJson(Map<String, dynamic> json) =
      _$LicenseVerificationUserImpl.fromJson;

  @override
  @JsonKey(name: 'first_name')
  String? get firstName;
  @override
  @JsonKey(name: 'last_name')
  String? get lastName;
  @override
  @JsonKey(name: 'license_number')
  String? get licenseNumber;
  @override
  @JsonKey(name: 'license_name')
  String? get licenseName;
  @override
  @DateTimeConverter()
  @JsonKey(name: 'issue_date')
  DateTime? get issueDate;
  @override
  @JsonKey(name: 'issue_state')
  String? get issueState;
  @override
  @JsonKey(name: 'user_id', includeIfNull: false)
  String get userId;
  @override
  @JsonKey(name: 'practice_location')
  String? get practiceLocation;
  @override
  @JsonKey(name: 'avatar_url', includeIfNull: false)
  String? get avatarUrl;
  @override
  @JsonKey(name: 'license_id', includeToJson: false)
  int? get licenseId;
  @override
  @DateTimeConverter()
  @JsonKey(name: 'join_date', includeToJson: false)
  DateTime? get joinDate;
  @override
  @JsonKey(name: 'license_url', includeToJson: false)
  String? get licenseUrl;
  @override
  @JsonKey(ignore: true)
  _$$LicenseVerificationUserImplCopyWith<_$LicenseVerificationUserImpl>
      get copyWith => throw _privateConstructorUsedError;
}
