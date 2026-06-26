import 'package:flutter/material.dart';
import 'package:life_rpg/core/data/quest_templates.dart';
import 'package:life_rpg/core/models/enums.dart';
import 'package:life_rpg/core/models/quest_template.dart';
import 'package:life_rpg/shared/widgets/stat_config.dart';
import 'package:life_rpg/features/quests/presentation/add_quest_page.dart';

class QuestSelectionPage extends StatefulWidget {
  const QuestSelectionPage({super.key});

  @override
  State<QuestSelectionPage> createState() => _QuestSelectionPageState();
}

class _QuestSelectionPageState extends State<QuestSelectionPage> {
  StatType _selectedStat = StatType.strength;

  @override
  Widget build(BuildContext context) {
    final templates = QuestTemplates.byStat(_selectedStat);

    return Scaffold(
      appBar: AppBar(title: const Text('Görev Ekle')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          _CustomQuestHero(onTap: () => _openCustom(context)),
          const SizedBox(height: 20),
          _SectionHeader(title: 'Önerilen Görevler'),
          const SizedBox(height: 8),
          _StatFilterBar(
            selected: _selectedStat,
            onChanged: (stat) => setState(() => _selectedStat = stat),
          ),
          const SizedBox(height: 8),
          ...templates.map(
            (t) => _TemplateCard(
              template: t,
              onTap: () => _openWithTemplate(context, t),
            ),
          ),
        ],
      ),
    );
  }

  void _openWithTemplate(BuildContext context, QuestTemplate template) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AddQuestPage(template: template),
      ),
    );
  }

  void _openCustom(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AddQuestPage()),
    );
  }
}

class _CustomQuestHero extends StatelessWidget {
  final VoidCallback onTap;

  const _CustomQuestHero({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          colors: [
            primary.withValues(alpha: 0.25),
            primary.withValues(alpha: 0.08),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(
          color: primary.withValues(alpha: 0.3),
          width: 1.5,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: primary.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    Icons.edit_note_rounded,
                    color: primary,
                    size: 36,
                  ),
                ),
                const SizedBox(width: 18),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Özel Görev Oluştur',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: primary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Kendi görevini kendin tanımla,\nstat ve zorluğunu seç',
                        style: TextStyle(
                          fontSize: 13,
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.6),
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: primary,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Başla',
                              style: TextStyle(
                                color: theme.colorScheme.onPrimary,
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Icon(
                              Icons.arrow_forward_rounded,
                              size: 16,
                              color: theme.colorScheme.onPrimary,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
            letterSpacing: 0.5,
          ),
        ),
        const Expanded(
          child: Padding(
            padding: EdgeInsets.only(left: 12),
            child: Divider(),
          ),
        ),
      ],
    );
  }
}

class _StatFilterBar extends StatelessWidget {
  final StatType selected;
  final ValueChanged<StatType> onChanged;

  const _StatFilterBar({
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: StatType.values.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final stat = StatType.values[index];
          final isSelected = stat == selected;
          final color = StatConfig.colorFor(stat);
          final icon = StatConfig.iconFor(stat);
          final label = StatConfig.labelFor(stat);

          return GestureDetector(
            onTap: () => onChanged(stat),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
              decoration: BoxDecoration(
                color: isSelected
                    ? color.withValues(alpha: 0.2)
                    : color.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected
                      ? color
                      : color.withValues(alpha: 0.15),
                  width: isSelected ? 2 : 1,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 16, color: color),
                  const SizedBox(width: 5),
                  Text(
                    label,
                    style: TextStyle(
                      color: isSelected
                          ? color
                          : color.withValues(alpha: 0.7),
                      fontWeight: isSelected
                          ? FontWeight.w700
                          : FontWeight.w500,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _TemplateCard extends StatelessWidget {
  final QuestTemplate template;
  final VoidCallback onTap;

  const _TemplateCard({
    required this.template,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = StatConfig.colorFor(template.primaryStat);
    final icon = StatConfig.iconFor(template.primaryStat);
    final xp = switch (template.difficulty) {
      Difficulty.easy => 25,
      Difficulty.medium => 50,
      Difficulty.hard => 100,
    };

    return Card(
      margin: const EdgeInsets.only(top: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      template.title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        _MiniBadge(
                          label: StatConfig.difficultyLabelFor(
                              template.difficulty),
                          color: StatConfig.difficultyColorFor(
                              template.difficulty),
                        ),
                        const SizedBox(width: 6),
                        _MiniBadge(
                          label: '$xp XP',
                          color: color,
                        ),
                        if (template.secondaryStat != null) ...[
                          const SizedBox(width: 6),
                          _MiniBadge(
                            label: '+${StatConfig.labelFor(template.secondaryStat!)}',
                            color: StatConfig.colorFor(
                                template.secondaryStat!),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.add, color: color, size: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MiniBadge extends StatelessWidget {
  final String label;
  final Color color;

  const _MiniBadge({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
