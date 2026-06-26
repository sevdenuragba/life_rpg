import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:life_rpg/core/providers/character_provider.dart';
import 'package:life_rpg/core/providers/quest_provider.dart';
import 'package:life_rpg/features/home/presentation/widgets/quest_card.dart';
import 'package:life_rpg/features/home/presentation/widgets/empty_quest_state.dart';
import 'package:life_rpg/features/quests/presentation/quest_selection_page.dart';
import 'package:life_rpg/features/settings/presentation/settings_page.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeQuests = ref.watch(activeQuestsProvider);
    final character = ref.watch(characterProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Text('Life RPG'),
            const SizedBox(width: 8),
            _Badge(
              icon: Icons.auto_awesome,
              label: 'Lv.${character.level}',
              color: theme.colorScheme.primary,
            ),
            const SizedBox(width: 6),
            _Badge(
              icon: Icons.bolt,
              label: '${character.currentEnergy}/${character.maxEnergy}',
              color: character.currentEnergy < 20
                  ? Colors.red
                  : Colors.amber,
            ),
            const SizedBox(width: 6),
            _Badge(
              icon: Icons.monetization_on,
              label: '${character.gold}',
              color: Colors.amber,
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsPage()),
              );
            },
          ),
        ],
      ),
      body: activeQuests.isEmpty
          ? const EmptyQuestState()
          : ListView.builder(
              padding: const EdgeInsets.only(top: 8, bottom: 80),
              itemCount: activeQuests.length,
              itemBuilder: (context, index) =>
                  QuestCard(quest: activeQuests[index]),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
              MaterialPageRoute(builder: (_) => const QuestSelectionPage()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _Badge({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 3),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}


