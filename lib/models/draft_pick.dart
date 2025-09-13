class DraftPick {
  final String id;
  final int round;
  final int pickNumber;
  final String teamId;
  final String? playerId;
  final DateTime? pickTime;
  final bool isCompleted;

  const DraftPick({
    required this.id,
    required this.round,
    required this.pickNumber,
    required this.teamId,
    this.playerId,
    this.pickTime,
    this.isCompleted = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'round': round,
      'pickNumber': pickNumber,
      'teamId': teamId,
      'playerId': playerId,
      'pickTime': pickTime?.toIso8601String(),
      'isCompleted': isCompleted,
    };
  }

  factory DraftPick.fromJson(Map<String, dynamic> json) {
    return DraftPick(
      id: json['id'],
      round: json['round'],
      pickNumber: json['pickNumber'],
      teamId: json['teamId'],
      playerId: json['playerId'],
      pickTime: json['pickTime'] != null ? DateTime.parse(json['pickTime']) : null,
      isCompleted: json['isCompleted'] ?? false,
    );
  }

  DraftPick copyWith({
    String? id,
    int? round,
    int? pickNumber,
    String? teamId,
    String? playerId,
    DateTime? pickTime,
    bool? isCompleted,
  }) {
    return DraftPick(
      id: id ?? this.id,
      round: round ?? this.round,
      pickNumber: pickNumber ?? this.pickNumber,
      teamId: teamId ?? this.teamId,
      playerId: playerId ?? this.playerId,
      pickTime: pickTime ?? this.pickTime,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}