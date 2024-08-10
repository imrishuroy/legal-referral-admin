import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:legal_referral_admin/src/features/attorney/domain/domain.dart';

part 'attorney_experience.freezed.dart';
part 'attorney_experience.g.dart';

@freezed
class AttorneyExperience with _$AttorneyExperience {
  const factory AttorneyExperience({
    @JsonKey(name: 'experience') required Experience? experience,
    @JsonKey(name: 'firm') required Firm? firm,
  }) = _AttorneyExperience;

  factory AttorneyExperience.fromJson(Map<String, dynamic> json) =>
      _$AttorneyExperienceFromJson(json);
}
