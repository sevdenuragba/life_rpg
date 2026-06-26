import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:life_rpg/core/models/habit.dart';
import 'package:life_rpg/core/hive/hive_helper.dart';
import 'package:life_rpg/core/providers/character_provider.dart';
import 'package:life_rpg/core/providers/achievement_provider.dart';

class HabitNotifier extends Notifier<List<Habit>> {
  @override
  List<Habit> build() {
    return HiveHelper.loadHabits();
  }

  void _save() {
    HiveHelper.saveHabits(state);
  }

  void addHabit(Habit habit) {
    state = [...state, habit];
    ref.read(achievementListProvider.notifier).checkAll();
    _save();
  }

  void deleteHabit(String id) {
    state = state.where((h) => h.id != id).toList();
    _save();
  }

  void toggleHabit(String id) {
    final index = state.indexWhere((h) => h.id == id);
    if (index == -1) return;

    final habit = state[index];
    final today = DateTime.now();
    final todayNormalized = DateTime(today.year, today.month, today.day);

    List<DateTime> updatedDates;
    bool wasCompletedToday = habit.completedDates.any(
      (d) =>
          d.year == todayNormalized.year &&
          d.month == todayNormalized.month &&
          d.day == todayNormalized.day,
    );

    if (wasCompletedToday) {
      updatedDates = habit.completedDates.where((d) {
        return !(d.year == todayNormalized.year &&
            d.month == todayNormalized.month &&
            d.day == todayNormalized.day);
      }).toList();
    } else {
      updatedDates = [...habit.completedDates, todayNormalized];

      final charNotifier = ref.read(characterProvider.notifier);
      charNotifier.addXp(habit.xpReward, habit.statType);
      charNotifier.addGold(habit.xpReward ~/ 3);
    }

    final streak = _calculateStreak(updatedDates);
    final updated = habit.copyWith(
      completedDates: updatedDates,
      currentStreak: streak,
      bestStreak: streak > habit.bestStreak ? streak : habit.bestStreak,
    );

    state = [
      for (final h in state)
        if (h.id == id) updated else h,
    ];
    ref.read(achievementListProvider.notifier).checkAll();
    _save();
  }

  int _calculateStreak(List<DateTime> dates) {
    if (dates.isEmpty) return 0;

    final unique = dates
        .map((d) => DateTime(d.year, d.month, d.day))
        .toSet()
        .toList();
    unique.sort((a, b) => b.compareTo(a));

    final today = DateTime.now();
    final todayNorm = DateTime(today.year, today.month, today.day);
    final yesterdayNorm = todayNorm.subtract(const Duration(days: 1));

    final mostRecent = unique.first;
    if (mostRecent != todayNorm && mostRecent != yesterdayNorm) {
      return 0;
    }

    int streak = 0;
    var checkDate = mostRecent;
    for (final date in unique) {
      if (date == checkDate) {
        streak++;
        checkDate = checkDate.subtract(const Duration(days: 1));
      } else {
        break;
      }
    }
    return streak;
  }
}

final habitListProvider =
    NotifierProvider<HabitNotifier, List<Habit>>(HabitNotifier.new);
