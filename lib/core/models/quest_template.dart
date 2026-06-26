import 'enums.dart';

class QuestTemplate {
  final String id;
  final String title;
  final String? description;
  final StatType primaryStat;
  final StatType? secondaryStat;
  final Difficulty difficulty;
  final List<String> subTaskTitles;

  const QuestTemplate({
    required this.id,
    required this.title,
    this.description,
    required this.primaryStat,
    this.secondaryStat,
    this.difficulty = Difficulty.medium,
    this.subTaskTitles = const [],
  });
}
