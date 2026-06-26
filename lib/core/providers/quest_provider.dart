import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:life_rpg/core/models/enums.dart';
import 'package:life_rpg/core/models/quest.dart';
import 'package:life_rpg/core/models/sub_task.dart';
import 'package:life_rpg/core/hive/hive_helper.dart';
import 'package:life_rpg/core/providers/character_provider.dart';
import 'package:life_rpg/core/providers/achievement_provider.dart';

const _uuid = Uuid();

class QuestNotifier extends Notifier<List<Quest>> {
  @override
  List<Quest> build() {
    return HiveHelper.loadQuests();
  }

  void _save() {
    HiveHelper.saveQuests(state);
  }

  void _applyQuestXp(Quest quest) {
    final characterNotifier = ref.read(characterProvider.notifier);
    for (final entry in quest.xpDistribution()) {
      characterNotifier.addXp(entry.value, entry.key);
    }
    characterNotifier.incrementQuestsCompleted();
    characterNotifier.addGold(quest.goldReward);
  }

  void _handleRecurrence(Quest completed) {
    if (completed.repeatType == QuestRepeatType.none) return;

    final now = DateTime.now();
    DateTime? newDueDate;
    switch (completed.repeatType) {
      case QuestRepeatType.daily:
        newDueDate = now.add(const Duration(days: 1));
      case QuestRepeatType.weekly:
        newDueDate = now.add(const Duration(days: 7));
      case QuestRepeatType.monthly:
        newDueDate = DateTime(now.year, now.month + 1, now.day);
      default:
        break;
    }

    final newQuest = Quest(
      id: _uuid.v4(),
      title: completed.title,
      description: completed.description,
      statRewards: completed.statRewards,
      difficulty: completed.difficulty,
      repeatType: completed.repeatType,
      dueDate: newDueDate,
      subTasks: completed.subTasks.map((st) => SubTask(
        id: _uuid.v4(),
        title: st.title,
        xpReward: st.xpReward,
        isOptional: st.isOptional,
        order: st.order,
      )).toList(),
      hasMandatorySubTasks: completed.hasMandatorySubTasks,
      createdAt: DateTime.now(),
    );

    state = [...state, newQuest];
  }

  void _applySubTaskXp(Quest quest) {
    final primary = quest.statRewards.first;
    ref.read(characterProvider.notifier).addSubTaskXp(primary.statType);
  }

  bool addQuest(Quest quest) {
    final characterNotifier = ref.read(characterProvider.notifier);

    if (!characterNotifier.spendEnergy(quest.energyCost)) {
      return false;
    }

    if (quest.isCustom) {
      if (!characterNotifier.canCompleteCustomQuest()) {
        return false;
      }
    }

    state = [...state, quest];
    _save();
    return true;
  }

  void updateQuest(Quest updated) {
    state = state.map((q) => q.id == updated.id ? updated : q).toList();
    _save();
  }

  void deleteQuest(String id) {
    state = state.where((q) => q.id != id).toList();
    _save();
  }

  void completeSubTask(String questId, String subTaskId) {
    final index = state.indexWhere((q) => q.id == questId);
    if (index == -1) return;

    final quest = state[index];
    final subIndex = quest.subTasks.indexWhere((st) => st.id == subTaskId);
    if (subIndex == -1) return;

    final subTask = quest.subTasks[subIndex];
    if (subTask.isCompleted) return;

    final updatedSubTask = subTask.copyWith(isCompleted: true);
    final updatedSubTasks = [...quest.subTasks];
    updatedSubTasks[subIndex] = updatedSubTask;
    final updatedQuest = quest.copyWith(subTasks: updatedSubTasks);

    _applySubTaskXp(quest);

    if (updatedQuest.canComplete) {
      final fullyCompleted = updatedQuest.copyWith(
        isCompleted: true,
        completedAt: DateTime.now(),
      );
      state = [
        for (final q in state)
          if (q.id == questId) fullyCompleted else q,
      ];
      _applyQuestXp(quest);
      if (quest.isCustom) {
        ref.read(characterProvider.notifier).incrementCustomQuestsCompleted();
      }
      _handleRecurrence(fullyCompleted);
      ref.read(achievementListProvider.notifier).checkAll();
    } else {
      state = [
        for (final q in state)
          if (q.id == questId) updatedQuest else q,
      ];
    }

    _save();
  }

  void completeQuest(String questId) {
    final index = state.indexWhere((q) => q.id == questId);
    if (index == -1) return;

    final quest = state[index];
    if (quest.isCompleted) return;
    if (!quest.canComplete) return;

    final completed = quest.copyWith(
      isCompleted: true,
      completedAt: DateTime.now(),
    );

    state = [
      for (final q in state)
        if (q.id == questId) completed else q,
    ];

    _applyQuestXp(quest);
    if (quest.isCustom) {
      ref.read(characterProvider.notifier).incrementCustomQuestsCompleted();
    }
    _handleRecurrence(completed);
    ref.read(achievementListProvider.notifier).checkAll();
    _save();
  }
}

final questListProvider =
    NotifierProvider<QuestNotifier, List<Quest>>(QuestNotifier.new);

final activeQuestsProvider = Provider<List<Quest>>((ref) {
  final quests = ref.watch(questListProvider);
  return quests.where((q) => !q.isCompleted).toList();
});

final completedQuestsProvider = Provider<List<Quest>>((ref) {
  final quests = ref.watch(questListProvider);
  return quests.where((q) => q.isCompleted).toList();
});

final questByIdProvider = Provider.family<Quest?, String>((ref, id) {
  final quests = ref.watch(questListProvider);
  return quests.where((q) => q.id == id).firstOrNull;
});
