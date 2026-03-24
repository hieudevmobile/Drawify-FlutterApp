import 'package:json_annotation/json_annotation.dart';

part 'signup_response.g.dart';

@JsonSerializable()
class SignupResponseDto {
  final bool success;
  final String message;
  final AccountDto account;
  final PlayerDto player;
  final ProfileDto profile;

  SignupResponseDto({
    required this.success,
    required this.message,
    required this.account,
    required this.player,
    required this.profile,
  });

  factory SignupResponseDto.fromJson(Map<String, dynamic> json) =>
      _$SignupResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SignupResponseDtoToJson(this);
}

@JsonSerializable()
class AccountDto {
  final String username;
  final String password;
  @JsonKey(name: '_id')
  final String id;
  final String timestamp;
  final String createdAt;
  final String updatedAt;
  @JsonKey(name: '__v')
  final int version;

  AccountDto({
    required this.username,
    required this.password,
    required this.id,
    required this.timestamp,
    required this.createdAt,
    required this.updatedAt,
    required this.version,
  });

  factory AccountDto.fromJson(Map<String, dynamic> json) =>
      _$AccountDtoFromJson(json);

  Map<String, dynamic> toJson() => _$AccountDtoToJson(this);
}

@JsonSerializable()
class PlayerDto {
  final String message;
  final bool success;
  final PlayerDataDto player;

  PlayerDto({
    required this.message,
    required this.success,
    required this.player,
  });

  factory PlayerDto.fromJson(Map<String, dynamic> json) =>
      _$PlayerDtoFromJson(json);

  Map<String, dynamic> toJson() => _$PlayerDtoToJson(this);
}

@JsonSerializable()
class PlayerDataDto {
  final String idPlayer;
  final String username;
  final int first;
  final int second;
  final int third;
  final int rank;
  final int totalPoint;
  final int totalGames;
  final int wordsDrawn;
  final int wordsGuessed;
  final int totalGuesses;
  @JsonKey(name: '_id')
  final String id;
  @JsonKey(name: '__v')
  final int version;

  PlayerDataDto({
    required this.idPlayer,
    required this.username,
    required this.first,
    required this.second,
    required this.third,
    required this.rank,
    required this.totalPoint,
    required this.totalGames,
    required this.wordsDrawn,
    required this.wordsGuessed,
    required this.totalGuesses,
    required this.id,
    required this.version,
  });

  factory PlayerDataDto.fromJson(Map<String, dynamic> json) =>
      _$PlayerDataDtoFromJson(json);

  Map<String, dynamic> toJson() => _$PlayerDataDtoToJson(this);
}

@JsonSerializable()
class ProfileDto {
  final String message;
  final bool success;
  final ProfileDataDto profile;

  ProfileDto({
    required this.message,
    required this.success,
    required this.profile,
  });

  factory ProfileDto.fromJson(Map<String, dynamic> json) =>
      _$ProfileDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ProfileDtoToJson(this);
}

@JsonSerializable()
class ProfileDataDto {
  final String idProfile;
  final String nickname;
  final String email;
  final String username;
  @JsonKey(name: '_id')
  final String id;
  @JsonKey(name: '__v')
  final int version;

  ProfileDataDto({
    required this.idProfile,
    required this.nickname,
    required this.email,
    required this.username,
    required this.id,
    required this.version,
  });

  factory ProfileDataDto.fromJson(Map<String, dynamic> json) =>
      _$ProfileDataDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ProfileDataDtoToJson(this);
}
