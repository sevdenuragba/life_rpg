class SubTask {
  final String id;
  final String title;
  final int xpReward;
  final bool isCompleted;
  final bool isOptional;
  final int order;

  const SubTask({
    required this.id,
    required this.title,
    this.xpReward = 10,
    this.isCompleted = false,
    this.isOptional = false,
    this.order = 0,
  });

  SubTask copyWith({
    String? id,
    String? title,
    int? xpReward,
    bool? isCompleted,
    bool? isOptional,
    int? order,
  }) {
    return SubTask(
      id: id ?? this.id,
      title: title ?? this.title,
      xpReward: xpReward ?? this.xpReward,
      isCompleted: isCompleted ?? this.isCompleted,
      isOptional: isOptional ?? this.isOptional,
      order: order ?? this.order,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'xpReward': xpReward,
        'isCompleted': isCompleted,
        'isOptional': isOptional,
        'order': order,
      };

  factory SubTask.fromMap(Map<String, dynamic> map) => SubTask(
        id: (map['id'] as String?) ?? '',
        title: (map['title'] as String?) ?? '',
        xpReward: (map['xpReward'] as num?)?.toInt() ?? 10,
        isCompleted: (map['isCompleted'] as bool?) ?? false,
        isOptional: (map['isOptional'] as bool?) ?? false,
        order: (map['order'] as num?)?.toInt() ?? 0,
      );
}
