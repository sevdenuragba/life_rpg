import 'enums.dart';

class Character {
  final int level;
  final int currentXp;
  final int xpToNextLevel;
  final Map<StatType, int> stats;
  final int totalQuestsCompleted;
  final DateTime createdAt;
  final int gold;
  final int gems;
  final int maxEnergy;
  final int currentEnergy;
  final DateTime lastEnergyReset;
  final int dailyCustomQuestsCompleted;
  final DateTime lastCustomQuestReset;

  const Character({
    this.level = 1,
    this.currentXp = 0,
    this.xpToNextLevel = 100,
    this.stats = const {},
    this.totalQuestsCompleted = 0,
    required this.createdAt,
    this.gold = 0,
    this.gems = 0,
    this.maxEnergy = 100,
    this.currentEnergy = 100,
    required this.lastEnergyReset,
    this.dailyCustomQuestsCompleted = 0,
    required this.lastCustomQuestReset,
  });

  static const int baseXpRequired = 100;
  static const int xpPerLevel = 50;

  static const int maxDailyCustomQuests = 5;

  static int calculateXpToNextLevel(int level) {
    return baseXpRequired + (level - 1) * xpPerLevel;
  }

  static Character createDefault() {
    final now = DateTime.now();
    return Character(
      createdAt: now,
      lastEnergyReset: now,
      lastCustomQuestReset: now,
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
    int? gold,
    int? gems,
    int? maxEnergy,
    int? currentEnergy,
    DateTime? lastEnergyReset,
    int? dailyCustomQuestsCompleted,
    DateTime? lastCustomQuestReset,
  }) {
    return Character(
      level: level ?? this.level,
      currentXp: currentXp ?? this.currentXp,
      xpToNextLevel: xpToNextLevel ?? this.xpToNextLevel,
      stats: stats ?? this.stats,
      totalQuestsCompleted: totalQuestsCompleted ?? this.totalQuestsCompleted,
      createdAt: createdAt ?? this.createdAt,
      gold: gold ?? this.gold,
      gems: gems ?? this.gems,
      maxEnergy: maxEnergy ?? this.maxEnergy,
      currentEnergy: currentEnergy ?? this.currentEnergy,
      lastEnergyReset: lastEnergyReset ?? this.lastEnergyReset,
      dailyCustomQuestsCompleted:
          dailyCustomQuestsCompleted ?? this.dailyCustomQuestsCompleted,
      lastCustomQuestReset: lastCustomQuestReset ?? this.lastCustomQuestReset,
    );
  }

  Map<String, dynamic> toMap() => {
        'level': level,
        'currentXp': currentXp,
        'xpToNextLevel': xpToNextLevel,
        'stats': stats.map((k, v) => MapEntry(k.name, v)),
        'totalQuestsCompleted': totalQuestsCompleted,
        'createdAt': createdAt.millisecondsSinceEpoch,
        'gold': gold,
        'gems': gems,
        'maxEnergy': maxEnergy,
        'currentEnergy': currentEnergy,
        'lastEnergyReset': lastEnergyReset.millisecondsSinceEpoch,
        'dailyCustomQuestsCompleted': dailyCustomQuestsCompleted,
        'lastCustomQuestReset': lastCustomQuestReset.millisecondsSinceEpoch,
      };

  factory Character.fromMap(Map<String, dynamic> map) {
    final rawStats = map['stats'] as Map<String, dynamic>?;
    final statsMap = rawStats?.map(
          (k, v) => MapEntry(
            StatType.values.firstWhere((e) => e.name == k,
                orElse: () => StatType.strength),
            (v as num).toInt(),
          ),
        ) ??
        {};
    final now = DateTime.now();
    return Character(
      level: (map['level'] as num?)?.toInt() ?? 1,
      currentXp: (map['currentXp'] as num?)?.toInt() ?? 0,
      xpToNextLevel: (map['xpToNextLevel'] as num?)?.toInt() ?? 100,
      stats: statsMap,
      totalQuestsCompleted:
          (map['totalQuestsCompleted'] as num?)?.toInt() ?? 0,
      createdAt: map['createdAt'] != null
          ? DateTime.fromMillisecondsSinceEpoch(
              (map['createdAt'] as num).toInt())
          : now,
      gold: (map['gold'] as num?)?.toInt() ?? 0,
      gems: (map['gems'] as num?)?.toInt() ?? 0,
      maxEnergy: (map['maxEnergy'] as num?)?.toInt() ?? 100,
      currentEnergy: (map['currentEnergy'] as num?)?.toInt() ?? 100,
      lastEnergyReset: map['lastEnergyReset'] != null
          ? DateTime.fromMillisecondsSinceEpoch(
              (map['lastEnergyReset'] as num).toInt())
          : now,
      dailyCustomQuestsCompleted:
          (map['dailyCustomQuestsCompleted'] as num?)?.toInt() ?? 0,
      lastCustomQuestReset: map['lastCustomQuestReset'] != null
          ? DateTime.fromMillisecondsSinceEpoch(
              (map['lastCustomQuestReset'] as num).toInt())
          : now,
    );
  }
}
