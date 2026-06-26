import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:life_rpg/core/models/quest.dart';
import 'package:life_rpg/shared/widgets/stat_config.dart';
import 'package:life_rpg/shared/widgets/stat_icon.dart';
import 'package:life_rpg/core/providers/quest_provider.dart';
import 'package:life_rpg/features/quests/presentation/quest_detail_page.dart';

class QuestCard extends ConsumerWidget {
  final Quest quest;

  const QuestCard({super.key, required this.quest});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final primaryStat = quest.statRewards.first.statType;
    final color = StatConfig.colorFor(primaryStat);
    final progress = quest.subTasks.isNotEmpty
        ? quest.completedSubTaskCount / quest.subTasks.length
        : 0.0;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      color: Theme.of(context).colorScheme.surface,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => QuestDetailPage(questId: quest.id),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              StatIcon(statType: primaryStat, size: 28),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      quest.title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    if (quest.subTasks.isNotEmpty)
                      Row(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: LinearProgressIndicator(
                                value: progress,
                                backgroundColor: color.withValues(alpha: 0.15),
                                color: color,
                                minHeight: 4,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '${quest.completedSubTaskCount}/${quest.subTasks.length}',
                            style: TextStyle(
                              fontSize: 11,
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurface
                                  .withValues(alpha: 0.6),
                            ),
                          ),
                        ],
                      )
                    else
                      Text(
                        '${quest.baseXp} XP',
                        style: TextStyle(
                          fontSize: 12,
                          color:
                              Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: 32,
                height: 32,
                child: Checkbox(
                  value: quest.isCompleted,
                  onChanged: quest.canComplete
                      ? (_) {
                          ref
                              .read(questListProvider.notifier)
                              .completeQuest(quest.id);
                        }
                      : null,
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
  }
}


