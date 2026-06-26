import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:life_rpg/core/data/achievement_data.dart';
import 'package:life_rpg/core/models/achievement.dart';
import 'package:life_rpg/core/models/character.dart';
import 'package:life_rpg/core/models/enums.dart';
import 'package:life_rpg/core/hive/hive_helper.dart';
import 'package:life_rpg/core/providers/character_provider.dart';
import 'package:life_rpg/core/providers/quest_provider.dart';
import 'package:life_rpg/core/providers/habit_provider.dart';

class AchievementNotifier extends Notifier<List<Achievement>> {
  @override
  List<Achievement> build() {
    final saved = HiveHelper.loadAchievements();
    if (saved.isNotEmpty) {
      state = saved;
    } else {
      state = AchievementData.all;
    }
    checkAll();
    return state;
  }

  void _save() {
    HiveHelper.saveAchievements(state);
  }

  void checkAll() {
    final character = ref.read(characterProvider);
    final quests = ref.read(questListProvider);
    final habits = ref.read(habitListProvider);

    final hardQuestCount =
        quests.where((q) => q.isCompleted && q.difficulty.name == 'hard').length;
    final habitStreak7 = habits.any((h) => h.currentStreak >= 7);
    final habitStreak30 = habits.any((h) => h.currentStreak >= 30);

    bool changed = false;
    state = state.map((a) {
      if (a.isUnlocked) return a;
      if (_checkRequirement(
        a,
        character,
        habits.length,
        hardQuestCount,
        habitStreak7,
        habitStreak30,
      )) {
        changed = true;
        return a.copyWith(isUnlocked: true, unlockedAt: DateTime.now());
      }
      return a;
    }).toList();

    if (changed) _save();
  }

  bool _checkRequirement(
    Achievement a,
    Character character,
    int habitCount,
    int hardQuestCount,
    bool habitStreak7,
    bool habitStreak30,
  ) {
    switch (a.requirementType) {
      case 'quests_completed':
        return character.totalQuestsCompleted >= a.requirementValue;
      case 'level_reached':
        return character.level >= a.requirementValue;
      case 'habits_created':
        return habitCount >= a.requirementValue;
      case 'habit_streak_7':
        return habitStreak7;
      case 'habit_streak_30':
        return habitStreak30;
      case 'stat_strength':
        return (character.stats[_statType('strength')] ?? 0) >= a.requirementValue;
      case 'stat_intelligence':
        return (character.stats[_statType('intelligence')] ?? 0) >= a.requirementValue;
      case 'stat_wisdom':
        return (character.stats[_statType('wisdom')] ?? 0) >= a.requirementValue;
      case 'stat_charisma':
        return (character.stats[_statType('charisma')] ?? 0) >= a.requirementValue;
      case 'stat_vitality':
        return (character.stats[_statType('vitality')] ?? 0) >= a.requirementValue;
      case 'stat_creativity':
        return (character.stats[_statType('creativity')] ?? 0) >= a.requirementValue;
      case 'hard_quests_completed':
        return hardQuestCount >= a.requirementValue;
      default:
        return false;
    }
  }

  StatType _statType(String name) =>
      StatType.values.firstWhere((e) => e.name == name);
}

final achievementListProvider =
    NotifierProvider<AchievementNotifier, List<Achievement>>(
        AchievementNotifier.new);

final unlockedAchievementsProvider = Provider<List<Achievement>>((ref) {
  final achievements = ref.watch(achievementListProvider);
  return achievements.where((a) => a.isUnlocked).toList();
});
