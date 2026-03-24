class Room {
  final String id;
  final String name;
  final String code;
  final String iconType;
  final int currentPlayers;
  final int maxPlayers;
  final int points;
  final bool isReady;
  final String? topicId;
  final String? topicName;

  Room({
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

  String get playerCount => '$currentPlayers/$maxPlayers';
}