import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/room_repository.dart';
import 'room_state.dart';

class RoomCubit extends Cubit<RoomState> {
  final RoomRepository _roomRepository;

  RoomCubit(this._roomRepository) : super(const RoomState());

  Future<void> loadRooms({bool refresh = false}) async {
    if (refresh) {
      emit(state.copyWith(status: RoomStatus.loading, rooms: [], page: 1));
    } else if (state.status == RoomStatus.loading) {
      return;
    }

    try {
      emit(state.copyWith(status: RoomStatus.loading));

      final rooms = await _roomRepository.getRooms();

      emit(
        state.copyWith(
          status: RoomStatus.success,
          rooms: refresh ? rooms : [...state.rooms, ...rooms],
          hasMore: rooms.length >= 20,
          page: refresh ? 2 : state.page + 1,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(status: RoomStatus.failure, errorMessage: e.toString()),
      );
    }
  }

  Future<void> createRoom({
    required String name,
    required String topicId,
    required int maxPlayers,
  }) async {
    try {
      await _roomRepository.createRoom(
        name: name,
        topicId: topicId,
        maxPlayers: maxPlayers,
      );
      await loadRooms(refresh: true);
    } catch (e) {
      emit(
        state.copyWith(status: RoomStatus.failure, errorMessage: e.toString()),
      );
    }
  }

  Future<void> joinRoom(String roomCode) async {
    try {
      await _roomRepository.joinRoom(roomCode);
    } catch (e) {
      emit(
        state.copyWith(status: RoomStatus.failure, errorMessage: e.toString()),
      );
    }
  }

  void refresh() => loadRooms(refresh: true);
}
