// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attorney_experience.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AttorneyExperience _$AttorneyExperienceFromJson(Map<String, dynamic> json) {
  return _AttorneyExperience.fromJson(json);
}

/// @nodoc
mixin _$AttorneyExperience {
  @JsonKey(name: 'experience')
  Experience? get experience => throw _privateConstructorUsedError;
  @JsonKey(name: 'firm')
  Firm? get firm => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AttorneyExperienceCopyWith<AttorneyExperience> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AttorneyExperienceCopyWith<$Res> {
  factory $AttorneyExperienceCopyWith(
          AttorneyExperience value, $Res Function(AttorneyExperience) then) =
      _$AttorneyExperienceCopyWithImpl<$Res, AttorneyExperience>;
  @useResult
  $Res call(
      {@JsonKey(name: 'experience') Experience? experience,
      @JsonKey(name: 'firm') Firm? firm});

  $ExperienceCopyWith<$Res>? get experience;
  $FirmCopyWith<$Res>? get firm;
}

/// @nodoc
class _$AttorneyExperienceCopyWithImpl<$Res, $Val extends AttorneyExperience>
    implements $AttorneyExperienceCopyWith<$Res> {
  _$AttorneyExperienceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? experience = freezed,
    Object? firm = freezed,
  }) {
    return _then(_value.copyWith(
      experience: freezed == experience
          ? _value.experience
          : experience // ignore: cast_nullable_to_non_nullable
              as Experience?,
      firm: freezed == firm
          ? _value.firm
          : firm // ignore: cast_nullable_to_non_nullable
              as Firm?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ExperienceCopyWith<$Res>? get experience {
    if (_value.experience == null) {
      return null;
    }

    return $ExperienceCopyWith<$Res>(_value.experience!, (value) {
      return _then(_value.copyWith(experience: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $FirmCopyWith<$Res>? get firm {
    if (_value.firm == null) {
      return null;
    }

    return $FirmCopyWith<$Res>(_value.firm!, (value) {
      return _then(_value.copyWith(firm: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AttorneyExperienceImplCopyWith<$Res>
    implements $AttorneyExperienceCopyWith<$Res> {
  factory _$$AttorneyExperienceImplCopyWith(_$AttorneyExperienceImpl value,
          $Res Function(_$AttorneyExperienceImpl) then) =
      __$$AttorneyExperienceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'experience') Experience? experience,
      @JsonKey(name: 'firm') Firm? firm});

  @override
  $ExperienceCopyWith<$Res>? get experience;
  @override
  $FirmCopyWith<$Res>? get firm;
}

/// @nodoc
class __$$AttorneyExperienceImplCopyWithImpl<$Res>
    extends _$AttorneyExperienceCopyWithImpl<$Res, _$AttorneyExperienceImpl>
    implements _$$AttorneyExperienceImplCopyWith<$Res> {
  __$$AttorneyExperienceImplCopyWithImpl(_$AttorneyExperienceImpl _value,
      $Res Function(_$AttorneyExperienceImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? experience = freezed,
    Object? firm = freezed,
  }) {
    return _then(_$AttorneyExperienceImpl(
      experience: freezed == experience
          ? _value.experience
          : experience // ignore: cast_nullable_to_non_nullable
              as Experience?,
      firm: freezed == firm
          ? _value.firm
          : firm // ignore: cast_nullable_to_non_nullable
              as Firm?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AttorneyExperienceImpl implements _AttorneyExperience {
  const _$AttorneyExperienceImpl(
      {@JsonKey(name: 'experience') required this.experience,
      @JsonKey(name: 'firm') required this.firm});

  factory _$AttorneyExperienceImpl.fromJson(Map<String, dynamic> json) =>
      _$$AttorneyExperienceImplFromJson(json);

  @override
  @JsonKey(name: 'experience')
  final Experience? experience;
  @override
  @JsonKey(name: 'firm')
  final Firm? firm;

  @override
  String toString() {
    return 'AttorneyExperience(experience: $experience, firm: $firm)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AttorneyExperienceImpl &&
            (identical(other.experience, experience) ||
                other.experience == experience) &&
            (identical(other.firm, firm) || other.firm == firm));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, experience, firm);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AttorneyExperienceImplCopyWith<_$AttorneyExperienceImpl> get copyWith =>
      __$$AttorneyExperienceImplCopyWithImpl<_$AttorneyExperienceImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AttorneyExperienceImplToJson(
      this,
    );
  }
}

abstract class _AttorneyExperience implements AttorneyExperience {
  const factory _AttorneyExperience(
          {@JsonKey(name: 'experience') required final Experience? experience,
          @JsonKey(name: 'firm') required final Firm? firm}) =
      _$AttorneyExperienceImpl;

  factory _AttorneyExperience.fromJson(Map<String, dynamic> json) =
      _$AttorneyExperienceImpl.fromJson;

  @override
  @JsonKey(name: 'experience')
  Experience? get experience;
  @override
  @JsonKey(name: 'firm')
  Firm? get firm;
  @override
  @JsonKey(ignore: true)
  _$$AttorneyExperienceImplCopyWith<_$AttorneyExperienceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
