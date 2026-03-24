// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signup_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SignupResponseDto _$SignupResponseDtoFromJson(Map<String, dynamic> json) =>
    SignupResponseDto(
      success: json['success'] as bool,
      message: json['message'] as String,
      account: AccountDto.fromJson(json['account'] as Map<String, dynamic>),
      player: PlayerDto.fromJson(json['player'] as Map<String, dynamic>),
      profile: ProfileDto.fromJson(json['profile'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SignupResponseDtoToJson(SignupResponseDto instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'account': instance.account,
      'player': instance.player,
      'profile': instance.profile,
    };

AccountDto _$AccountDtoFromJson(Map<String, dynamic> json) => AccountDto(
      username: json['username'] as String,
      password: json['password'] as String,
      id: json['_id'] as String,
      timestamp: json['timestamp'] as String,
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String,
      version: (json['__v'] as num).toInt(),
    );

Map<String, dynamic> _$AccountDtoToJson(AccountDto instance) =>
    <String, dynamic>{
      'username': instance.username,
      'password': instance.password,
      '_id': instance.id,
      'timestamp': instance.timestamp,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
      '__v': instance.version,
    };

PlayerDto _$PlayerDtoFromJson(Map<String, dynamic> json) => PlayerDto(
      message: json['message'] as String,
      success: json['success'] as bool,
      player: PlayerDataDto.fromJson(json['player'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PlayerDtoToJson(PlayerDto instance) => <String, dynamic>{
      'message': instance.message,
      'success': instance.success,
      'player': instance.player,
    };

PlayerDataDto _$PlayerDataDtoFromJson(Map<String, dynamic> json) =>
    PlayerDataDto(
      idPlayer: json['idPlayer'] as String,
      username: json['username'] as String,
      first: (json['first'] as num).toInt(),
      second: (json['second'] as num).toInt(),
      third: (json['third'] as num).toInt(),
      rank: (json['rank'] as num).toInt(),
      totalPoint: (json['totalPoint'] as num).toInt(),
      totalGames: (json['totalGames'] as num).toInt(),
      wordsDrawn: (json['wordsDrawn'] as num).toInt(),
      wordsGuessed: (json['wordsGuessed'] as num).toInt(),
      totalGuesses: (json['totalGuesses'] as num).toInt(),
      id: json['_id'] as String,
      version: (json['__v'] as num).toInt(),
    );

Map<String, dynamic> _$PlayerDataDtoToJson(PlayerDataDto instance) =>
    <String, dynamic>{
      'idPlayer': instance.idPlayer,
      'username': instance.username,
      'first': instance.first,
      'second': instance.second,
      'third': instance.third,
      'rank': instance.rank,
      'totalPoint': instance.totalPoint,
      'totalGames': instance.totalGames,
      'wordsDrawn': instance.wordsDrawn,
      'wordsGuessed': instance.wordsGuessed,
      'totalGuesses': instance.totalGuesses,
      '_id': instance.id,
      '__v': instance.version,
    };

ProfileDto _$ProfileDtoFromJson(Map<String, dynamic> json) => ProfileDto(
      message: json['message'] as String,
      success: json['success'] as bool,
      profile: ProfileDataDto.fromJson(json['profile'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ProfileDtoToJson(ProfileDto instance) =>
    <String, dynamic>{
      'message': instance.message,
      'success': instance.success,
      'profile': instance.profile,
    };

ProfileDataDto _$ProfileDataDtoFromJson(Map<String, dynamic> json) =>
    ProfileDataDto(
      idProfile: json['idProfile'] as String,
      nickname: json['nickname'] as String,
      email: json['email'] as String,
      username: json['username'] as String,
      id: json['_id'] as String,
      version: (json['__v'] as num).toInt(),
    );

Map<String, dynamic> _$ProfileDataDtoToJson(ProfileDataDto instance) =>
    <String, dynamic>{
      'idProfile': instance.idProfile,
      'nickname': instance.nickname,
      'email': instance.email,
      'username': instance.username,
      '_id': instance.id,
      '__v': instance.version,
    };
