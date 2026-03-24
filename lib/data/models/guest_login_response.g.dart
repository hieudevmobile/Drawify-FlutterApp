// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'guest_login_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GuestLoginResponseDto _$GuestLoginResponseDtoFromJson(
        Map<String, dynamic> json) =>
    GuestLoginResponseDto(
      success: json['success'] as bool,
      accessToken: json['accessToken'] as String,
      user: GuestUserDto.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GuestLoginResponseDtoToJson(
        GuestLoginResponseDto instance) =>
    <String, dynamic>{
      'success': instance.success,
      'accessToken': instance.accessToken,
      'user': instance.user,
    };

GuestUserDto _$GuestUserDtoFromJson(Map<String, dynamic> json) => GuestUserDto(
      id: json['_id'] as String,
      username: json['username'] as String,
      role: json['role'] as String,
      isGuest: json['isGuest'] as bool,
    );

Map<String, dynamic> _$GuestUserDtoToJson(GuestUserDto instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'username': instance.username,
      'role': instance.role,
      'isGuest': instance.isGuest,
    };
