import 'enums.dart';
import 'stat_reward.dart';
import 'sub_task.dart';

class Quest {
  final String id;
  final String title;
  final String? description;
  final List<StatReward> statRewards;
  final Difficulty difficulty;
  final QuestRepeatType repeatType;
  final bool isCompleted;
  final DateTime? completedAt;
  final DateTime? dueDate;
  final List<SubTask> subTasks;
  final bool hasMandatorySubTasks;
  final DateTime createdAt;
  final bool isCustom;

  const Quest({
    required this.id,
    required this.title,
    this.description,
    required this.statRewards,
    this.difficulty = Difficulty.medium,
    this.repeatType = QuestRepeatType.none,
    this.isCompleted = false,
    this.completedAt,
    this.dueDate,
    this.subTasks = const [],
    this.hasMandatorySubTasks = false,
    required this.createdAt,
    this.isCustom = false,
  });

  int get baseXp => switch (difficulty) {
        Difficulty.easy => 25,
        Difficulty.medium => 50,
        Difficulty.hard => 100,
      };

  int get totalXp => baseXp;

  int get energyCost {
    final base = switch (difficulty) {
      Difficulty.easy => 5,
      Difficulty.medium => 10,
      Difficulty.hard => 20,
    };
    return isCustom ? base * 2 : base;
  }

  int get goldReward => switch (difficulty) {
        Difficulty.easy => 10,
        Difficulty.medium => 25,
        Difficulty.hard => 50,
      };

  int get totalSubTaskXp =>
      subTasks.fold(0, (sum, st) => sum + st.xpReward);

  int get completedSubTaskCount =>
      subTasks.where((st) => st.isCompleted).length;

  bool get allMandatorySubTasksCompleted {
    if (!hasMandatorySubTasks || subTasks.isEmpty) return true;
    return subTasks
        .where((st) => !st.isOptional)
        .every((st) => st.isCompleted);
  }

  bool get canComplete {
    if (isCompleted) return false;
    if (!hasMandatorySubTasks || subTasks.isEmpty) return true;
    return allMandatorySubTasksCompleted;
  }

  List<MapEntry<StatType, int>> xpDistribution() {
    final totalMultiplier =
        statRewards.fold(0.0, (sum, r) => sum + r.multiplier);
    return statRewards.map((r) => MapEntry(
          r.statType,
          (totalXp * r.multiplier / totalMultiplier).round(),
        )).toList();
  }

  Quest copyWith({
    String? id,
    String? title,
    String? description,
    List<StatReward>? statRewards,
    Difficulty? difficulty,
    QuestRepeatType? repeatType,
    bool? isCompleted,
    DateTime? completedAt,
    DateTime? dueDate,
    List<SubTask>? subTasks,
    bool? hasMandatorySubTasks,
    DateTime? createdAt,
    bool? isCustom,
  }) {
    return Quest(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      statRewards: statRewards ?? this.statRewards,
      difficulty: difficulty ?? this.difficulty,
      repeatType: repeatType ?? this.repeatType,
      isCompleted: isCompleted ?? this.isCompleted,
      completedAt: completedAt ?? this.completedAt,
      dueDate: dueDate ?? this.dueDate,
      subTasks: subTasks ?? this.subTasks,
      hasMandatorySubTasks:
          hasMandatorySubTasks ?? this.hasMandatorySubTasks,
      createdAt: createdAt ?? this.createdAt,
      isCustom: isCustom ?? this.isCustom,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'description': description,
        'statRewards': statRewards.map((r) => r.toMap()).toList(),
        'difficulty': difficulty.name,
        'repeatType': repeatType.name,
        'isCompleted': isCompleted,
        'completedAt': completedAt?.millisecondsSinceEpoch,
        'dueDate': dueDate?.millisecondsSinceEpoch,
        'subTasks': subTasks.map((st) => st.toMap()).toList(),
        'hasMandatorySubTasks': hasMandatorySubTasks,
        'isCustom': isCustom,
        'createdAt': createdAt.millisecondsSinceEpoch,
      };

  factory Quest.fromMap(Map<String, dynamic> map) {
    final rewardList = (map['statRewards'] as List<dynamic>?)
            ?.map(
                (e) => StatReward.fromMap(e as Map<String, dynamic>))
            .toList() ??
        [];
    final subTaskList = (map['subTasks'] as List<dynamic>?)
            ?.map((e) => SubTask.fromMap(e as Map<String, dynamic>))
            .toList() ??
        [];
    return Quest(
      id: (map['id'] as String?) ?? '',
      title: (map['title'] as String?) ?? '',
      description: map['description'] as String?,
      statRewards: rewardList,
      difficulty: map['difficulty'] != null
          ? Difficulty.values.firstWhere(
              (e) => e.name == map['difficulty'],
              orElse: () => Difficulty.medium,
            )
          : Difficulty.medium,
      repeatType: map['repeatType'] != null
          ? QuestRepeatType.values.firstWhere(
              (e) => e.name == map['repeatType'],
              orElse: () => QuestRepeatType.none,
            )
          : QuestRepeatType.none,
      isCompleted: (map['isCompleted'] as bool?) ?? false,
      completedAt: map['completedAt'] != null
          ? DateTime.fromMillisecondsSinceEpoch((map['completedAt'] as num).toInt())
          : null,
      dueDate: map['dueDate'] != null
          ? DateTime.fromMillisecondsSinceEpoch((map['dueDate'] as num).toInt())
          : null,
      subTasks: subTaskList,
      hasMandatorySubTasks: (map['hasMandatorySubTasks'] as bool?) ?? false,
      isCustom: (map['isCustom'] as bool?) ?? false,
      createdAt: map['createdAt'] != null
          ? DateTime.fromMillisecondsSinceEpoch((map['createdAt'] as num).toInt())
          : DateTime.now(),
    );
  }
}
