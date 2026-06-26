import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:life_rpg/core/providers/character_provider.dart';
import 'package:life_rpg/core/providers/quest_provider.dart';
import 'package:life_rpg/core/providers/habit_provider.dart';
import 'package:life_rpg/core/providers/achievement_provider.dart';
import 'package:life_rpg/core/hive/hive_helper.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final character = ref.watch(characterProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Ayarlar')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _SectionHeader(title: 'Karakter', theme: theme),
          _InfoTile(
            label: 'Seviye',
            value: '${character.level}',
            icon: Icons.auto_awesome,
            color: theme.colorScheme.primary,
          ),
          _InfoTile(
            label: 'Toplam XP',
            value: '${character.currentXp} / ${character.xpToNextLevel}',
            icon: Icons.stars_outlined,
            color: Colors.amber,
          ),
          _InfoTile(
            label: 'Tamamlanan Görev',
            value: '${character.totalQuestsCompleted}',
            icon: Icons.assignment_turned_in,
            color: Colors.green,
          ),
          const SizedBox(height: 24),
          _SectionHeader(title: 'Uygulama', theme: theme),
          const _AboutTile(),
          const SizedBox(height: 32),
          _DangerZone(theme: theme, ref: ref),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final ThemeData theme;

  const _SectionHeader({required this.title, required this.theme});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: theme.colorScheme.primary,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _InfoTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 4),
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(label),
        trailing: Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
      ),
    );
  }
}

class _AboutTile extends StatelessWidget {
  const _AboutTile();

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 4),
      child: const ListTile(
        leading: Icon(Icons.info_outline),
        title: Text('Life RPG'),
        subtitle: Text('v1.0.0'),
      ),
    );
  }
}

class _DangerZone extends StatelessWidget {
  final ThemeData theme;
  final WidgetRef ref;

  const _DangerZone({required this.theme, required this.ref});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'TEHLİKE BÖLGESİ',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Colors.red.withValues(alpha: 0.7),
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 8),
        Card(
          color: Colors.red.withValues(alpha: 0.05),
          borderOnForeground: true,
          child: ListTile(
            leading: const Icon(Icons.delete_forever, color: Colors.red),
            title: const Text('Tüm Verileri Sıfırla',
                style: TextStyle(color: Colors.red)),
            subtitle: Text(
              'Karakter, görevler, alışkanlıklar ve başarımlar silinir',
              style: TextStyle(
                fontSize: 12,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
              ),
            ),
            onTap: () {
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Verileri sıfırla'),
                  content: const Text(
                    'Tüm ilerlemen silinecek. Bu işlem geri alınamaz. Emin misin?',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: const Text('İptal'),
                    ),
                    TextButton(
                      onPressed: () {
                        HiveHelper.clearAll();
                        ref.invalidate(characterProvider);
                        ref.invalidate(questListProvider);
                        ref.invalidate(habitListProvider);
                        ref.invalidate(achievementListProvider);
                        Navigator.pop(ctx);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('Tüm veriler sıfırlandı')),
                        );
                      },
                      child: const Text('Sıfırla',
                          style: TextStyle(color: Colors.red)),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
