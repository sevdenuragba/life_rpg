import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:life_rpg/core/models/quest.dart';
import 'package:life_rpg/shared/widgets/stat_config.dart';
import 'package:life_rpg/shared/widgets/stat_icon.dart';
import 'package:life_rpg/core/providers/quest_provider.dart';
import 'package:life_rpg/features/quests/presentation/widgets/sub_task_tile.dart';
import 'package:life_rpg/features/quests/presentation/add_quest_page.dart';

class QuestDetailPage extends ConsumerWidget {
  final String questId;

  const QuestDetailPage({super.key, required this.questId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quest = ref.watch(questByIdProvider(questId));
    if (quest == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Görev bulunamadı')),
        body: const Center(child: Text('Bu görev artık mevcut değil')),
      );
    }

    final primaryStat = quest.statRewards.first.statType;
    final color = StatConfig.colorFor(primaryStat);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(quest.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AddQuestPage(existingQuest: quest),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () {
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Görevi sil'),
                  content: const Text('Bu görevi silmek istediğine emin misin?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: const Text('İptal'),
                    ),
                    TextButton(
                      onPressed: () {
                        ref
                            .read(questListProvider.notifier)
                            .deleteQuest(quest.id);
                        Navigator.pop(ctx);
                        Navigator.pop(context);
                      },
                      child: const Text('Sil', style: TextStyle(color: Colors.red)),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _StatRewardsRow(quest: quest),
          const SizedBox(height: 16),
          if (quest.description != null && quest.description!.isNotEmpty)
            _Section(
              title: 'Açıklama',
              child: Text(
                quest.description!,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
                ),
              ),
            ),
          const SizedBox(height: 16),
          _Section(
            title: 'Detaylar',
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _InfoChip(
                  label: StatConfig.difficultyLabelFor(quest.difficulty),
                  color: StatConfig.difficultyColorFor(quest.difficulty),
                ),
                _InfoChip(
                  label: StatConfig.repeatLabelFor(quest.repeatType),
                  color: theme.colorScheme.primary,
                ),
                _InfoChip(
                  label: '${quest.baseXp} XP',
                  color: color,
                ),
                if (quest.dueDate != null)
                  _InfoChip(
                    label:
                        'Son: ${quest.dueDate!.day}.${quest.dueDate!.month}.${quest.dueDate!.year}',
                    color: Colors.orangeAccent,
                  ),
              ],
            ),
          ),
          if (quest.subTasks.isNotEmpty) ...[
            const SizedBox(height: 20),
            _Section(
              title: 'Alt Görevler (${quest.completedSubTaskCount}/${quest.subTasks.length})',
              child: Column(
                children: quest.subTasks
                    .map((st) => SubTaskTile(
                          subTask: st,
                          questId: quest.id,
                          statColor: color,
                        ))
                    .toList(),
              ),
            ),
          ],
          const SizedBox(height: 24),
          if (!quest.isCompleted)
            FilledButton.icon(
              onPressed: quest.canComplete
                  ? () {
                      ref
                          .read(questListProvider.notifier)
                          .completeQuest(quest.id);
                    }
                  : null,
              icon: const Icon(Icons.check_circle_outline),
              label: const Text('Görevi Tamamla'),
              style: FilledButton.styleFrom(
                backgroundColor: color,
                minimumSize: const Size.fromHeight(48),
              ),
            )
          else
            Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: Colors.green.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.check_circle, color: Colors.green),
                  SizedBox(width: 8),
                  Text(
                    'Tamamlandı!',
                    style: TextStyle(
                      color: Colors.green,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _StatRewardsRow extends StatelessWidget {
  final Quest quest;

  const _StatRewardsRow({required this.quest});

  @override
  Widget build(BuildContext context) {
    final distribution = quest.xpDistribution();

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final entry in distribution)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: StatBadge(statType: entry.key),
            ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.grey.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.stars_outlined, size: 14, color: Colors.grey),
                const SizedBox(width: 4),
                Text(
                  '${quest.baseXp} XP',
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final Widget child;

  const _Section({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Theme.of(context)
                .colorScheme
                .onSurface
                .withValues(alpha: 0.5),
          ),
        ),
        const SizedBox(height: 8),
        child,
      ],
    );
  }
}

class _InfoChip extends StatelessWidget {
  final String label;
  final Color color;

  const _InfoChip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Text(
        label,
        style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w500),
      ),
    );
  }
}
