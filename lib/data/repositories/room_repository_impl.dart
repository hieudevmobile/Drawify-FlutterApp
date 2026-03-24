import '../../domain/entities/room.dart';
import '../../domain/repositories/room_repository.dart';
import '../../service/service.dart';

class RoomRepositoryImpl implements RoomRepository {
  final Service _service;

  RoomRepositoryImpl(this._service);

  @override
  Future<List<Room>> getRooms() async {
    try {
      final response = await _service.getRooms();
      print("Response: ${response.data.toJson()}");
      if (response.response.statusCode == 200) {
        print(response.data.rooms);
        return response.data.rooms.map((dto) => dto.toEntity()).toList();
      }
      throw Exception('Failed to load rooms');
    } catch (e) {
      throw Exception('Error getting rooms: $e');
    }
  }

  @override
  Future<Room> getRoomById(String roomId) async {
    try {
      final response = await _service.getRoomById(roomId);
      if (response.response.statusCode == 200 && response.data != null) {
        return response.data!.toEntity();
      }
      throw Exception('Failed to load room');
    } catch (e) {
      throw Exception('Error getting room: $e');
    }
  }

  @override
  Future<Room> createRoom({
    required String name,
    required String topicId,
    required int maxPlayers,
  }) async {
    try {
      final response = await _service.createRoom({
        'name': name,
        'topic_id': topicId,
        'max_players': maxPlayers,
      });
      if (response.response.statusCode == 201 && response.data != null) {
        return response.data!.toEntity();
      }
      throw Exception('Failed to create room');
    } catch (e) {
      throw Exception('Error creating room: $e');
    }
  }

  @override
  Future<void> joinRoom(String roomCode) async {
    try {
      final response = await _service.joinRoom({'code': roomCode});
      if (response.response.statusCode != 200) {
        throw Exception('Failed to join room');
      }
    } catch (e) {
      throw Exception('Error joining room: $e');
    }
  }
}
