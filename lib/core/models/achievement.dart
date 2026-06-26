class Achievement {
  final String id;
  final String title;
  final String description;
  final String iconName;
  final String requirementType;
  final int requirementValue;
  final bool isUnlocked;
  final DateTime? unlockedAt;

  const Achievement({
    required this.id,
    required this.title,
    required this.description,
    this.iconName = 'emoji_events',
    required this.requirementType,
    required this.requirementValue,
    this.isUnlocked = false,
    this.unlockedAt,
  });

  Achievement copyWith({
    String? id,
    String? title,
    String? description,
    String? iconName,
    String? requirementType,
    int? requirementValue,
    bool? isUnlocked,
    DateTime? unlockedAt,
  }) {
    return Achievement(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      iconName: iconName ?? this.iconName,
      requirementType: requirementType ?? this.requirementType,
      requirementValue: requirementValue ?? this.requirementValue,
      isUnlocked: isUnlocked ?? this.isUnlocked,
      unlockedAt: unlockedAt ?? this.unlockedAt,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'description': description,
        'iconName': iconName,
        'requirementType': requirementType,
        'requirementValue': requirementValue,
        'isUnlocked': isUnlocked,
        'unlockedAt': unlockedAt?.millisecondsSinceEpoch,
      };

  factory Achievement.fromMap(Map<String, dynamic> map) => Achievement(
        id: (map['id'] as String?) ?? '',
        title: (map['title'] as String?) ?? '',
        description: (map['description'] as String?) ?? '',
        iconName: (map['iconName'] as String?) ?? 'emoji_events',
        requirementType: (map['requirementType'] as String?) ?? '',
        requirementValue: (map['requirementValue'] as num?)?.toInt() ?? 0,
        isUnlocked: (map['isUnlocked'] as bool?) ?? false,
        unlockedAt: map['unlockedAt'] != null
            ? DateTime.fromMillisecondsSinceEpoch((map['unlockedAt'] as num).toInt())
            : null,
      );
}
