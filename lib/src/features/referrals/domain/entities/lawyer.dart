import 'package:freezed_annotation/freezed_annotation.dart';

part 'lawyer.freezed.dart';
part 'lawyer.g.dart';

@freezed
class Lawyer with _$Lawyer {
  const factory Lawyer({
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'first_name') required String? firstName,
    @JsonKey(name: 'last_name') required String? lastName,
    @JsonKey(name: 'avatar_url') required String? avatarUrl,
    @JsonKey(name: 'referral_count') required int referralCount,
  }) = _Lawyer;

  factory Lawyer.fromJson(Map<String, dynamic> json) => _$LawyerFromJson(json);
}
