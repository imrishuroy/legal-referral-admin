import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_user.freezed.dart';
part 'app_user.g.dart';

@freezed
class User with _$User {
  const factory User({
    @JsonKey(name: 'uid')required String userId,
    @JsonKey(name: 'displayName')required String name,
    @JsonKey(name: 'email')required String email,
    @JsonKey(name: 'photoURL')required String profileUrl,
  }) = _User;


  factory User.fromJson(Map<String, dynamic> json) =>
      _$UserFromJson(json);
}
