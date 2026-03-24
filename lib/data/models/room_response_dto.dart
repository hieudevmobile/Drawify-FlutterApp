import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/room.dart';

part 'room_response_dto.g.dart';

// ─────────────────────────────────────────────────────────────────────────────
// API thực tế trả về 2 dạng object không nhất quán:
//
// Dạng 1 (room cũ / system):
//   id, roomName, topicIcon (ngoài), nameTopic, maxPlayer, maxScore,
//   currentPlayers, status, roomType, isPlaying
//
// Dạng 2 (room mới):
//   id, name, metadata.topicIcon, metadata.topicName,
//   maxPlayer, maxScore, currentPlayers, status, room_type
//
// => KHÔNG dùng @JsonSerializable auto-generate vì field names không nhất quán.
//    Thay vào đó viết fromJson thủ công bên dưới.
// ─────────────────────────────────────────────────────────────────────────────

class RoomDto {
  final String id;
  final String name;
  final String code; // id được dùng làm code để join
  final String iconType;
  final int currentPlayers;
  final int maxPlayers;
  final int points; // maxScore
  final bool isReady;
  final String? topicId;
  final String? topicName;

  const RoomDto({
    required this.id,
    required this.name,
    required this.code,
    required this.iconType,
    required this.currentPlayers,
    required this.maxPlayers,
    required this.points,
    required this.isReady,
    this.topicId,
    this.topicName,
  });

  /// Map thủ công để xử lý 2 dạng response không nhất quán từ API
  factory RoomDto.fromJson(Map<String, dynamic> json) {
    // metadata chỉ có ở dạng 2
    final metadata = json['metadata'] as Map<String, dynamic>?;

    // name: dạng 1 dùng "roomName", dạng 2 dùng "name"
    final name = (json['roomName'] ?? json['name'] ?? '') as String;

    // topicIcon: dạng 1 nằm ngoài, dạng 2 nằm trong metadata
    final topicIcon =
        (json['topicIcon'] ?? metadata?['topicIcon'] ?? '') as String;

    // topicName: dạng 1 dùng "nameTopic", dạng 2 dùng metadata.topicName
    final topicName = (json['nameTopic'] ?? metadata?['topicName']) as String?;

    // topicId: cả 2 dạng đều có "idTopic", dạng 2 cũng có metadata.topicId
    final topicId = (json['idTopic'] ?? metadata?['topicId']) as String?;

    // maxPlayers: cả 2 dùng "maxPlayer"
    final maxPlayers = (json['maxPlayer'] as num?)?.toInt() ?? 0;

    // points: cả 2 dùng "maxScore"
    final points = (json['maxScore'] as num?)?.toInt() ?? 0;

    // currentPlayers: cả 2 dùng "currentPlayers"
    final currentPlayers = (json['currentPlayers'] as num?)?.toInt() ?? 0;

    // status: "waiting" = sẵn sàng vào, isPlaying = false
    final status = (json['status'] ?? '') as String;
    final isPlaying = (json['isPlaying'] ?? false) as bool;
    final isReady = status == 'waiting' && !isPlaying;

    // id dùng làm code join room
    final id = (json['id'] ?? '') as String;

    return RoomDto(
      id: id,
      name: name,
      code: id,
      iconType: _normalizeIconType(topicIcon),
      currentPlayers: currentPlayers,
      maxPlayers: maxPlayers,
      points: points,
      isReady: isReady,
      topicId: topicId,
      topicName: topicName,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'code': code,
    'icon_type': iconType,
    'current_players': currentPlayers,
    'max_players': maxPlayers,
    'points': points,
    'is_ready': isReady,
    'topic_id': topicId,
    'topic_name': topicName,
  };

  Room toEntity() => Room(
    id: id,
    name: name,
    code: code,
    iconType: iconType,
    currentPlayers: currentPlayers,
    maxPlayers: maxPlayers,
    points: points,
    isReady: isReady,
    topicId: topicId,
    topicName: topicName,
  );

  /// Chuẩn hoá topicIcon từ tên Material icon (API trả về)
  /// thành string dùng trong UI (technology / animal / game / ...)
  static String _normalizeIconType(String rawIcon) {
    switch (rawIcon.toLowerCase()) {
      case 'laptop_mac':
      case 'computer':
        return 'technology';
      case 'cruelty_free':
      case 'pets':
        return 'animal';
      case 'gamepad':
      case 'sports_esports':
        return 'game';
      case 'videocam':
      case 'movie':
        return 'movie';
      case 'flight':
      case 'travel_explore':
        return 'travel';
      default:
        return rawIcon; // trả về nguyên nếu không match
    }
  }
}

// ─────────────────────────────────────────────────────────────────────────────

class RoomListResponseDto {
  final List<RoomDto> rooms;
  final int total;

  const RoomListResponseDto({required this.rooms, required this.total});

  factory RoomListResponseDto.fromJson(Map<String, dynamic> json) {
    final roomList = (json['rooms'] as List<dynamic>? ?? [])
        .map((e) => RoomDto.fromJson(e as Map<String, dynamic>))
        .toList();

    return RoomListResponseDto(
      rooms: roomList,
      // API không trả về "total" => fallback về length
      total: (json['total'] as num?)?.toInt() ?? roomList.length,
    );
  }

  Map<String, dynamic> toJson() => {
    'rooms': rooms.map((r) => r.toJson()).toList(),
    'total': total,
  };
}
