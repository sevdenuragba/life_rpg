import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:life_rpg/core/models/character.dart';
import 'package:life_rpg/core/models/enums.dart';
import 'package:life_rpg/core/hive/hive_helper.dart';

class CharacterNotifier extends Notifier<Character> {
  @override
  Character build() {
    final character = HiveHelper.loadCharacter() ?? Character.createDefault();
    state = character;
    _checkDailyReset();
    return state;
  }

  void _save() {
    HiveHelper.saveCharacter(state);
  }

  void _checkDailyReset() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final lastReset = DateTime(
      state.lastEnergyReset.year,
      state.lastEnergyReset.month,
      state.lastEnergyReset.day,
    );

    if (lastReset.isBefore(today)) {
      state = state.copyWith(
        currentEnergy: state.maxEnergy,
        lastEnergyReset: now,
      );
    }

    final lastCustomReset = DateTime(
      state.lastCustomQuestReset.year,
      state.lastCustomQuestReset.month,
      state.lastCustomQuestReset.day,
    );

    if (lastCustomReset.isBefore(today)) {
      state = state.copyWith(
        dailyCustomQuestsCompleted: 0,
        lastCustomQuestReset: now,
      );
    }

    _save();
  }

  bool spendEnergy(int amount) {
    _checkDailyReset();
    if (state.currentEnergy < amount) return false;
    state = state.copyWith(currentEnergy: state.currentEnergy - amount);
    _save();
    return true;
  }

  void addGold(int amount) {
    state = state.copyWith(gold: state.gold + amount);
    _save();
  }

  void addGems(int amount) {
    state = state.copyWith(gems: state.gems + amount);
    _save();
  }

  bool canCompleteCustomQuest() {
    _checkDailyReset();
    return state.dailyCustomQuestsCompleted < Character.maxDailyCustomQuests;
  }

  void incrementCustomQuestsCompleted() {
    _checkDailyReset();
    state = state.copyWith(
        dailyCustomQuestsCompleted:
            state.dailyCustomQuestsCompleted + 1);
    _save();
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
