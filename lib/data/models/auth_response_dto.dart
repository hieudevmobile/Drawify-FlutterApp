import 'package:json_annotation/json_annotation.dart';
import 'user_model.dart';

part 'auth_response_dto.g.dart';

@JsonSerializable()
class AuthResponseDto {
  final bool success;
  final String accessToken;
  final String refreshToken;
  final UserModel user;

  AuthResponseDto({
    required this.success,
    required this.accessToken,
    required this.refreshToken,
    required this.user,
  });

  factory AuthResponseDto.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$AuthResponseDtoToJson(this);
}
