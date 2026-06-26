import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:life_rpg/core/models/sub_task.dart';
import 'package:life_rpg/core/providers/quest_provider.dart';

class SubTaskTile extends ConsumerWidget {
  final SubTask subTask;
  final String questId;
  final Color statColor;

  const SubTaskTile({
    super.key,
    required this.subTask,
    required this.questId,
    required this.statColor,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          SizedBox(
            width: 28,
            height: 28,
            child: Checkbox(
              value: subTask.isCompleted,
              onChanged: subTask.isCompleted
                  ? null
                  : (_) {
                      ref
                          .read(questListProvider.notifier)
                          .completeSubTask(questId, subTask.id);
                    },
              activeColor: statColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              subTask.title,
              style: TextStyle(
                fontSize: 14,
                decoration: subTask.isCompleted
                    ? TextDecoration.lineThrough
                    : null,
                color: subTask.isCompleted
                    ? Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withValues(alpha: 0.4)
                    : null,
              ),
            ),
          ),
          if (subTask.isOptional)
            Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.grey.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                'opsiyonel',
                style: TextStyle(
                  fontSize: 10,
                  color: Theme.of(context)
                      .colorScheme
                      .onSurface
                      .withValues(alpha: 0.5),
                ),
              ),
            ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: statColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              '+${subTask.xpReward} XP',
              style: TextStyle(
                fontSize: 11,
                color: statColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
