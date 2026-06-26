import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:life_rpg/core/models/character.dart';
import 'package:life_rpg/core/models/enums.dart';
import 'package:life_rpg/core/hive/hive_helper.dart';

class CharacterNotifier extends Notifier<Character> {
  @override
  Character build() {
    return HiveHelper.loadCharacter() ?? Character.createDefault();
  }

  void _save() {
    HiveHelper.saveCharacter(state);
  }

  void _applyXp(int amount, StatType stat) {
    var newLevel = state.level;
    var newXp = state.currentXp + amount;
    var newXpToNext = Character.calculateXpToNextLevel(newLevel);

    while (newXp >= newXpToNext) {
      newXp -= newXpToNext;
      newLevel++;
      newXpToNext = Character.calculateXpToNextLevel(newLevel);
    }

    final statIncrease = amount ~/ 10;
    final newStats = Map<StatType, int>.from(state.stats);
    newStats[stat] = (newStats[stat] ?? 0) + statIncrease;

    state = state.copyWith(
      level: newLevel,
      currentXp: newXp,
      xpToNextLevel: newXpToNext,
      stats: newStats,
    );

    _save();
  }

  void addXp(int amount, StatType stat) => _applyXp(amount, stat);

  void addSubTaskXp(StatType stat) => _applyXp(10, stat);

  void addQuestBonusXp(StatType stat, int bonusXp) =>
      _applyXp(bonusXp, stat);

  void incrementQuestsCompleted() {
    state = state.copyWith(
      totalQuestsCompleted: state.totalQuestsCompleted + 1,
    );
    _save();
  }

  void resetCharacter() {
    state = Character.createDefault();
    _save();
  }
}

final characterProvider =
    NotifierProvider<CharacterNotifier, Character>(CharacterNotifier.new);
