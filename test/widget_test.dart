import 'package:flutter_test/flutter_test.dart';
import 'package:life_rpg/core/models/character.dart';
import 'package:life_rpg/core/models/enums.dart';
import 'package:life_rpg/core/models/quest.dart';
import 'package:life_rpg/core/models/stat_reward.dart';
import 'package:life_rpg/core/models/sub_task.dart';

void main() {
  group('Character', () {
    test('createDefault should set level 1 with 0 XP and all stats at 0', () {
      final character = Character.createDefault();

      expect(character.level, 1);
      expect(character.currentXp, 0);
      expect(character.xpToNextLevel, 100);
      expect(character.totalQuestsCompleted, 0);
      expect(character.stats[StatType.strength], 0);
      expect(character.stats[StatType.intelligence], 0);
      expect(character.stats[StatType.wisdom], 0);
      expect(character.stats[StatType.charisma], 0);
      expect(character.stats[StatType.vitality], 0);
      expect(character.stats[StatType.creativity], 0);
      expect(character.gold, 0);
      expect(character.gems, 0);
      expect(character.maxEnergy, 100);
      expect(character.currentEnergy, 100);
      expect(character.dailyCustomQuestsCompleted, 0);
    });

    test('calculateXpToNextLevel should increase by 50 per level', () {
      expect(Character.calculateXpToNextLevel(1), 100);
      expect(Character.calculateXpToNextLevel(2), 150);
      expect(Character.calculateXpToNextLevel(5), 300);
      expect(Character.calculateXpToNextLevel(10), 550);
    });

    test('copyWith should override specified fields', () {
      final original = Character.createDefault();
      final modified = original.copyWith(level: 5, currentXp: 200);

      expect(modified.level, 5);
      expect(modified.currentXp, 200);
      expect(modified.xpToNextLevel, original.xpToNextLevel);
      expect(modified.createdAt, original.createdAt);
    });

    test('toMap and fromMap should round-trip correctly', () {
      final original = Character.createDefault().copyWith(
        level: 10,
        currentXp: 450,
        totalQuestsCompleted: 25,
        stats: {StatType.strength: 5, StatType.intelligence: 3},
      );

      final map = original.toMap();
      final restored = Character.fromMap(map);

      expect(restored.level, original.level);
      expect(restored.currentXp, original.currentXp);
      expect(restored.stats[StatType.strength], 5);
      expect(restored.stats[StatType.intelligence], 3);
    });

    test('fromMap should handle null values gracefully', () {
      final restored = Character.fromMap({});

      expect(restored.level, 1);
      expect(restored.currentXp, 0);
      expect(restored.totalQuestsCompleted, 0);
      expect(restored.gold, 0);
      expect(restored.gems, 0);
      expect(restored.maxEnergy, 100);
      expect(restored.currentEnergy, 100);
      expect(restored.dailyCustomQuestsCompleted, 0);
    });

    test('toMap and fromMap should round-trip new fields', () {
      final original = Character.createDefault().copyWith(
        gold: 250,
        gems: 10,
        maxEnergy: 150,
        currentEnergy: 80,
        dailyCustomQuestsCompleted: 3,
      );

      final map = original.toMap();
      final restored = Character.fromMap(map);

      expect(restored.gold, 250);
      expect(restored.gems, 10);
      expect(restored.maxEnergy, 150);
      expect(restored.currentEnergy, 80);
      expect(restored.dailyCustomQuestsCompleted, 3);
    });
  });

  group('Quest', () {
    Quest createQuest({
      String title = 'Test Quest',
      Difficulty difficulty = Difficulty.medium,
      List<StatReward>? rewards,
      List<SubTask>? subTasks,
      bool isCompleted = false,
      bool hasMandatorySubTasks = false,
      bool isCustom = false,
    }) {
      return Quest(
        id: 'test_001',
        title: title,
        statRewards:
            rewards ?? [const StatReward(statType: StatType.strength)],
        difficulty: difficulty,
        isCompleted: isCompleted,
        subTasks: subTasks ?? [],
        createdAt: DateTime.now(),
        hasMandatorySubTasks: hasMandatorySubTasks,
        isCustom: isCustom,
      );
    }

    test('baseXp should be 25 for easy, 50 for medium, 100 for hard', () {
      expect(createQuest(difficulty: Difficulty.easy).baseXp, 25);
      expect(createQuest(difficulty: Difficulty.medium).baseXp, 50);
      expect(createQuest(difficulty: Difficulty.hard).baseXp, 100);
    });

    test('totalXp should equal baseXp', () {
      final quest = createQuest(difficulty: Difficulty.hard);
      expect(quest.totalXp, 100);
    });

    test('energyCost should be base for template, double for custom', () {
      expect(createQuest(difficulty: Difficulty.easy, isCustom: false).energyCost, 5);
      expect(createQuest(difficulty: Difficulty.easy, isCustom: true).energyCost, 10);
      expect(createQuest(difficulty: Difficulty.medium, isCustom: false).energyCost, 10);
      expect(createQuest(difficulty: Difficulty.medium, isCustom: true).energyCost, 20);
      expect(createQuest(difficulty: Difficulty.hard, isCustom: false).energyCost, 20);
      expect(createQuest(difficulty: Difficulty.hard, isCustom: true).energyCost, 40);
    });

    test('goldReward should be 10 for easy, 25 for medium, 50 for hard', () {
      expect(createQuest(difficulty: Difficulty.easy).goldReward, 10);
      expect(createQuest(difficulty: Difficulty.medium).goldReward, 25);
      expect(createQuest(difficulty: Difficulty.hard).goldReward, 50);
    });

    test('canComplete should return false when already completed', () {
      final quest = createQuest(isCompleted: true);
      expect(quest.canComplete, false);
    });

    test('canComplete should return true when no mandatory subtasks', () {
      final quest = createQuest();
      expect(quest.canComplete, true);
    });

    test(
        'canComplete should return false when mandatory subtasks are incomplete',
        () {
      final quest = createQuest(
        subTasks: [
          const SubTask(
              id: 'st1',
              title: 'Sub 1',
              isCompleted: false,
              isOptional: false,
              order: 0),
        ],
        hasMandatorySubTasks: true,
      );
      expect(quest.canComplete, false);
    });

    test('canComplete should return true when all mandatory subtasks done',
        () {
      final quest = createQuest(
        subTasks: [
          const SubTask(
              id: 'st1',
              title: 'Sub 1',
              isCompleted: true,
              isOptional: false,
              order: 0),
        ],
        hasMandatorySubTasks: true,
      );
      expect(quest.canComplete, true);
    });

    test('xpDistribution should split XP proportionally by multipliers', () {
      final quest = createQuest(
        rewards: [
          const StatReward(statType: StatType.strength, multiplier: 1.0),
          const StatReward(statType: StatType.intelligence, multiplier: 0.5),
        ],
      );

      final distribution = quest.xpDistribution();
      expect(distribution.length, 2);

      final strengthEntry = distribution
          .firstWhere((e) => e.key == StatType.strength);
      final intelEntry = distribution
          .firstWhere((e) => e.key == StatType.intelligence);

      // 50 XP, split 1.0:0.5 = 33:17 (rounded)
      expect(strengthEntry.value + intelEntry.value, 50);
      expect(strengthEntry.value, greaterThan(intelEntry.value));
    });

    test('completedSubTaskCount should return correct count', () {
      final quest = createQuest(
        subTasks: [
          const SubTask(
              id: 'st1',
              title: 'Done',
              isCompleted: true,
              order: 0),
          const SubTask(
              id: 'st2',
              title: 'Pending',
              isCompleted: false,
              order: 1),
        ],
      );

      expect(quest.completedSubTaskCount, 1);
    });

    test('copyWith should override specified fields', () {
      final original = createQuest(title: 'Original');
      final modified = original.copyWith(title: 'Modified', difficulty: Difficulty.hard);

      expect(modified.title, 'Modified');
      expect(modified.difficulty, Difficulty.hard);
      expect(modified.id, original.id);
    });
  });

  group('SubTask', () {
    test('copyWith should override fields', () {
      final original = const SubTask(
          id: 'st1', title: 'Test', isCompleted: false, order: 0);
      final modified = original.copyWith(isCompleted: true);

      expect(modified.isCompleted, true);
      expect(modified.title, 'Test');
    });

    test('toMap and fromMap should round-trip', () {
      final original = const SubTask(
          id: 'st1',
          title: 'Test Task',
          xpReward: 15,
          isCompleted: true,
          isOptional: false,
          order: 1);

      final map = original.toMap();
      final restored = SubTask.fromMap(map);

      expect(restored.id, original.id);
      expect(restored.title, original.title);
      expect(restored.xpReward, 15);
      expect(restored.isCompleted, true);
      expect(restored.order, 1);
    });
  });
}
