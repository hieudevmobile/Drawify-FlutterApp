import '../entities/room.dart';

abstract class RoomRepository {
  Future<List<Room>> getRooms();
  Future<Room> getRoomById(String roomId);
  Future<Room> createRoom({
    required String name,
    required String topicId,
    required int maxPlayers,
  });
  Future<void> joinRoom(String roomCode);
}
