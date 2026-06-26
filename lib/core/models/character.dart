import 'enums.dart';

class Character {
  final int level;
  final int currentXp;
  final int xpToNextLevel;
  final Map<StatType, int> stats;
  final int totalQuestsCompleted;
  final DateTime createdAt;

  const Character({
    this.level = 1,
    this.currentXp = 0,
    this.xpToNextLevel = 100,
    this.stats = const {},
    this.totalQuestsCompleted = 0,
    required this.createdAt,
  });

  static const int baseXpRequired = 100;
  static const int xpPerLevel = 50;

  static int calculateXpToNextLevel(int level) {
    return baseXpRequired + (level - 1) * xpPerLevel;
  }

  static Character createDefault() {
    return Character(
      createdAt: DateTime.now(),
      stats: {
        StatType.strength: 0,
        StatType.intelligence: 0,
        StatType.wisdom: 0,
        StatType.charisma: 0,
        StatType.vitality: 0,
        StatType.creativity: 0,
      },
    );
  }

  Character copyWith({
    int? level,
    int? currentXp,
    int? xpToNextLevel,
    Map<StatType, int>? stats,
    int? totalQuestsCompleted,
    DateTime? createdAt,
  }) {
    return Character(
      level: level ?? this.level,
      currentXp: currentXp ?? this.currentXp,
      xpToNextLevel: xpToNextLevel ?? this.xpToNextLevel,
      stats: stats ?? this.stats,
      totalQuestsCompleted: totalQuestsCompleted ?? this.totalQuestsCompleted,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() => {
        'level': level,
        'currentXp': currentXp,
        'xpToNextLevel': xpToNextLevel,
        'stats': stats.map((k, v) => MapEntry(k.name, v)),
        'totalQuestsCompleted': totalQuestsCompleted,
        'createdAt': createdAt.millisecondsSinceEpoch,
      };

  factory Character.fromMap(Map<String, dynamic> map) {
    final statsMap = (map['stats'] as Map<String, dynamic>).map(
      (k, v) => MapEntry(StatType.values.firstWhere((e) => e.name == k), v as int),
    );
    return Character(
      level: map['level'] as int,
      currentXp: map['currentXp'] as int,
      xpToNextLevel: map['xpToNextLevel'] as int,
      stats: statsMap,
      totalQuestsCompleted: map['totalQuestsCompleted'] as int,
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt'] as int),
    );
  }
}
