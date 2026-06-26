import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:life_rpg/core/providers/habit_provider.dart';
import 'package:life_rpg/shared/widgets/stat_config.dart';
import 'package:life_rpg/shared/widgets/stat_icon.dart';
import 'package:life_rpg/features/habits/presentation/add_habit_page.dart';

class HabitsPage extends ConsumerWidget {
  const HabitsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final habits = ref.watch(habitListProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Alışkanlıklar'),
      ),
      body: habits.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.repeat,
                      size: 64, color: theme.colorScheme.primary.withValues(alpha: 0.3)),
                  const SizedBox(height: 16),
                  Text(
                    'Henüz alışkanlık eklenmemiş',
                    style: TextStyle(
                      fontSize: 16,
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Günlük rutinlerini takip etmek için alışkanlık ekle',
                    style: TextStyle(
                      fontSize: 13,
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.only(top: 8, bottom: 80),
              itemCount: habits.length,
              itemBuilder: (context, index) {
                final habit = habits[index];
                final color = StatConfig.colorFor(habit.statType);
                final isDoneToday = habit.completedDates.any((d) {
                  final now = DateTime.now();
                  return d.year == now.year &&
                      d.month == now.month &&
                      d.day == now.day;
                });

                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onLongPress: () {
                      showDialog(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          title: const Text('Alışkanlığı sil'),
                          content: Text('"${habit.title}" silinsin mi?'),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(ctx),
                              child: const Text('İptal'),
                            ),
                            TextButton(
                              onPressed: () {
                                ref
                                    .read(habitListProvider.notifier)
                                    .deleteHabit(habit.id);
                                Navigator.pop(ctx);
                              },
                              child: const Text('Sil',
                                  style: TextStyle(color: Colors.red)),
                            ),
                          ],
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
                      child: Row(
                        children: [
                          StatIcon(statType: habit.statType, size: 28),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  habit.title,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    Icon(Icons.local_fire_department,
                                        size: 14,
                                        color: habit.currentStreak > 0
                                            ? Colors.orange
                                            : Colors.grey),
                                    const SizedBox(width: 4),
                                    Text(
                                      '${habit.currentStreak} gün',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: habit.currentStreak > 0
                                            ? Colors.orange
                                            : theme.colorScheme.onSurface
                                                .withValues(alpha: 0.5),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Text(
                                      '+${habit.xpReward} XP',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: color,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: 32,
                            height: 32,
                            child: Checkbox(
                              value: isDoneToday,
                              onChanged: (_) {
                                ref
                                    .read(habitListProvider.notifier)
                                    .toggleHabit(habit.id);
                              },
                              activeColor: color,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddHabitPage()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
