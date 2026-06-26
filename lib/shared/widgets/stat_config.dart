import 'package:flutter/material.dart';
import 'package:life_rpg/core/models/enums.dart';

class StatConfig {
  static const Map<StatType, IconData> icons = {
    StatType.strength: Icons.fitness_center,
    StatType.intelligence: Icons.menu_book,
    StatType.wisdom: Icons.self_improvement,
    StatType.charisma: Icons.groups,
    StatType.vitality: Icons.favorite,
    StatType.creativity: Icons.palette,
  };

  static const Map<StatType, Color> colors = {
    StatType.strength: Color(0xFFFF6B6B),
    StatType.intelligence: Color(0xFF4A90D9),
    StatType.wisdom: Color(0xFF9B59B6),
    StatType.charisma: Color(0xFFF39C12),
    StatType.vitality: Color(0xFF2ECC71),
    StatType.creativity: Color(0xFFE74C8A),
  };

  static const Map<StatType, String> labels = {
    StatType.strength: 'Güç',
    StatType.intelligence: 'Zeka',
    StatType.wisdom: 'Bilgelik',
    StatType.charisma: 'Karizma',
    StatType.vitality: 'Canlılık',
    StatType.creativity: 'Yaratıcılık',
  };

  static const Map<Difficulty, String> difficultyLabels = {
    Difficulty.easy: 'Kolay',
    Difficulty.medium: 'Orta',
    Difficulty.hard: 'Zor',
  };

  static const Map<Difficulty, Color> difficultyColors = {
    Difficulty.easy: Color(0xFF2ECC71),
    Difficulty.medium: Color(0xFFF39C12),
    Difficulty.hard: Color(0xFFFF6B6B),
  };

  static const Map<QuestRepeatType, String> repeatLabels = {
    QuestRepeatType.none: 'Tek seferlik',
    QuestRepeatType.daily: 'Günlük',
    QuestRepeatType.weekly: 'Haftalık',
    QuestRepeatType.monthly: 'Aylık',
  };

  static IconData iconFor(StatType stat) => icons[stat] ?? Icons.help_outline;
  static Color colorFor(StatType stat) => colors[stat] ?? Colors.grey;
  static String labelFor(StatType stat) => labels[stat] ?? stat.name;
  static String difficultyLabelFor(Difficulty d) =>
      difficultyLabels[d] ?? d.name;
  static Color difficultyColorFor(Difficulty d) =>
      difficultyColors[d] ?? Colors.grey;
  static String repeatLabelFor(QuestRepeatType r) =>
      repeatLabels[r] ?? r.name;
}
