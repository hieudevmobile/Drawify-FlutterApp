import 'package:json_annotation/json_annotation.dart';

part 'guest_login_response.g.dart';

@JsonSerializable()
class GuestLoginResponseDto {
  final bool success;
  final String accessToken;
  final GuestUserDto user;

  GuestLoginResponseDto({
    required this.success,
    required this.accessToken,
    required this.user,
  });

  factory GuestLoginResponseDto.fromJson(Map<String, dynamic> json) =>
      _$GuestLoginResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$GuestLoginResponseDtoToJson(this);
}

@JsonSerializable()
class GuestUserDto {
  @JsonKey(name: '_id')
  final String id;
  final String username;
  final String role;
  final bool isGuest;

  GuestUserDto({
    required this.id,
    required this.username,
    required this.role,
    required this.isGuest,
  });

  factory GuestUserDto.fromJson(Map<String, dynamic> json) =>
      _$GuestUserDtoFromJson(json);

  Map<String, dynamic> toJson() => _$GuestUserDtoToJson(this);
}
