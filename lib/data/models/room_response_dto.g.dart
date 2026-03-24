// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RoomDto _$RoomDtoFromJson(Map<String, dynamic> json) => RoomDto(
      id: json['id'] as String,
      name: json['name'] as String,
      code: json['code'] as String,
      iconType: json['icon_type'] as String,
      currentPlayers: (json['current_players'] as num).toInt(),
      maxPlayers: (json['max_players'] as num).toInt(),
      points: (json['points'] as num).toInt(),
      isReady: json['is_ready'] as bool,
      topicId: json['topic_id'] as String?,
      topicName: json['topic_name'] as String?,
    );

Map<String, dynamic> _$RoomDtoToJson(RoomDto instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'code': instance.code,
      'icon_type': instance.iconType,
      'current_players': instance.currentPlayers,
      'max_players': instance.maxPlayers,
      'points': instance.points,
      'is_ready': instance.isReady,
      'topic_id': instance.topicId,
      'topic_name': instance.topicName,
    };

RoomListResponseDto _$RoomListResponseDtoFromJson(Map<String, dynamic> json) =>
    RoomListResponseDto(
      rooms: (json['rooms'] as List<dynamic>)
          .map((e) => RoomDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: (json['total'] as num).toInt(),
    );

Map<String, dynamic> _$RoomListResponseDtoToJson(
        RoomListResponseDto instance) =>
    <String, dynamic>{
      'rooms': instance.rooms,
      'total': instance.total,
    };
