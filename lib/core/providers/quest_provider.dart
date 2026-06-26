import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:life_rpg/core/models/quest.dart';
import 'package:life_rpg/core/hive/hive_helper.dart';
import 'package:life_rpg/core/providers/character_provider.dart';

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
  }

  void _applySubTaskXp(Quest quest) {
    final primary = quest.statRewards.first;
    ref.read(characterProvider.notifier).addSubTaskXp(primary.statType);
  }

  void addQuest(Quest quest) {
    state = [...state, quest];
    _save();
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
