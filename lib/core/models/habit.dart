import 'enums.dart';

class Habit {
  final String id;
  final String title;
  final String? description;
  final StatType statType;
  final int xpReward;
  final List<DateTime> completedDates;
  final int currentStreak;
  final int bestStreak;
  final DateTime createdAt;

  const Habit({
    required this.id,
    required this.title,
    this.description,
    required this.statType,
    this.xpReward = 15,
    this.completedDates = const [],
    this.currentStreak = 0,
    this.bestStreak = 0,
    required this.createdAt,
  });

  Habit copyWith({
    String? id,
    String? title,
    String? description,
    StatType? statType,
    int? xpReward,
    List<DateTime>? completedDates,
    int? currentStreak,
    int? bestStreak,
    DateTime? createdAt,
  }) {
    return Habit(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      statType: statType ?? this.statType,
      xpReward: xpReward ?? this.xpReward,
      completedDates: completedDates ?? this.completedDates,
      currentStreak: currentStreak ?? this.currentStreak,
      bestStreak: bestStreak ?? this.bestStreak,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'description': description,
        'statType': statType.name,
        'xpReward': xpReward,
        'completedDates':
            completedDates.map((d) => d.millisecondsSinceEpoch).toList(),
        'currentStreak': currentStreak,
        'bestStreak': bestStreak,
        'createdAt': createdAt.millisecondsSinceEpoch,
      };

  factory Habit.fromMap(Map<String, dynamic> map) {
    final dates = (map['completedDates'] as List<dynamic>?)
            ?.map((e) =>
                DateTime.fromMillisecondsSinceEpoch((e as num).toInt()))
            .toList() ??
        [];
    return Habit(
      id: (map['id'] as String?) ?? '',
      title: (map['title'] as String?) ?? '',
      description: map['description'] as String?,
      statType: map['statType'] != null
          ? StatType.values.firstWhere(
              (e) => e.name == map['statType'],
              orElse: () => StatType.strength,
            )
          : StatType.strength,
      xpReward: (map['xpReward'] as num?)?.toInt() ?? 15,
      completedDates: dates,
      currentStreak: (map['currentStreak'] as num?)?.toInt() ?? 0,
      bestStreak: (map['bestStreak'] as num?)?.toInt() ?? 0,
      createdAt: map['createdAt'] != null
          ? DateTime.fromMillisecondsSinceEpoch((map['createdAt'] as num).toInt())
          : DateTime.now(),
    );
  }
}
