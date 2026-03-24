import '../../domain/entities/room.dart';

enum RoomStatus { initial, loading, success, failure }

class RoomState {
  final RoomStatus status;
  final List<Room> rooms;
  final String? errorMessage;
  final bool hasMore;
  final int page;

  const RoomState({
    this.status = RoomStatus.initial,
    this.rooms = const [],
    this.errorMessage,
    this.hasMore = true,
    this.page = 1,
  });

  RoomState copyWith({
    RoomStatus? status,
    List<Room>? rooms,
    String? errorMessage,
    bool? hasMore,
    int? page,
  }) {
    return RoomState(
      status: status ?? this.status,
      rooms: rooms ?? this.rooms,
      errorMessage: errorMessage ?? this.errorMessage,
      hasMore: hasMore ?? this.hasMore,
      page: page ?? this.page,
    );
  }
}