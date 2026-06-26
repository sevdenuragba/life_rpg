import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:life_rpg/core/models/enums.dart';
import 'package:life_rpg/core/models/quest.dart';
import 'package:life_rpg/core/models/quest_template.dart';
import 'package:life_rpg/core/models/stat_reward.dart';
import 'package:life_rpg/core/models/sub_task.dart';
import 'package:life_rpg/shared/widgets/stat_config.dart';
import 'package:life_rpg/core/providers/quest_provider.dart';

const _uuid = Uuid();

class AddQuestPage extends ConsumerStatefulWidget {
  final QuestTemplate? template;
  final Quest? existingQuest;

  const AddQuestPage({super.key, this.template, this.existingQuest});

  @override
  ConsumerState<AddQuestPage> createState() => _AddQuestPageState();
}

class _AddQuestPageState extends ConsumerState<AddQuestPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;

  StatType? _primaryStat;
  StatType? _secondaryStat;
  Difficulty _difficulty = Difficulty.medium;
  QuestRepeatType _repeatType = QuestRepeatType.none;
  DateTime? _dueDate;

  final List<_SubTaskForm> _subTasks = [];

  @override
  void initState() {
    super.initState();
    final eq = widget.existingQuest;
    final t = widget.template;

    if (eq != null) {
      _titleController = TextEditingController(text: eq.title);
      _descriptionController = TextEditingController(text: eq.description ?? '');
      _primaryStat = eq.statRewards.first.statType;
      if (eq.statRewards.length > 1) {
        _secondaryStat = eq.statRewards[1].statType;
      }
      _difficulty = eq.difficulty;
      _repeatType = eq.repeatType;
      _dueDate = eq.dueDate;
      for (final st in eq.subTasks) {
        _subTasks.add(_SubTaskForm(
          controller: TextEditingController(text: st.title),
          xp: st.xpReward,
          isOptional: st.isOptional,
        ));
      }
    } else {
      _titleController = TextEditingController(text: t?.title ?? '');
      _descriptionController = TextEditingController(text: t?.description ?? '');
      _primaryStat = t?.primaryStat;
      _secondaryStat = t?.secondaryStat;
      if (t != null) _difficulty = t.difficulty;
      for (final subTitle in t?.subTaskTitles ?? []) {
        _subTasks.add(_SubTaskForm(
          controller: TextEditingController(text: subTitle),
          xp: 10,
          isOptional: false,
        ));
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    for (final st in _subTasks) {
      st.controller.dispose();
    }
    super.dispose();
  }

  void _addSubTask() {
    setState(() {
      _subTasks.add(_SubTaskForm(
        controller: TextEditingController(),
        xp: 10,
        isOptional: false,
      ));
    });
  }

  void _removeSubTask(int index) {
    setState(() {
      _subTasks[index].controller.dispose();
      _subTasks.removeAt(index);
    });
  }

  Future<void> _pickDueDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? DateTime.now().add(const Duration(days: 7)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (date != null) {
      setState(() => _dueDate = date);
    }
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    if (_primaryStat == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lütfen bir ana stat seç')),
      );
      return;
    }

    final rewards = <StatReward>[
      StatReward(statType: _primaryStat!, multiplier: 1.0),
      if (_secondaryStat != null)
        StatReward(statType: _secondaryStat!, multiplier: 0.5),
    ];

    final subTasks = _subTasks
        .where((st) => st.controller.text.trim().isNotEmpty)
        .toList()
        .asMap()
        .entries
        .map((entry) => SubTask(
              id: _uuid.v4(),
              title: entry.value.controller.text.trim(),
              xpReward: entry.value.xp,
              isOptional: entry.value.isOptional,
              order: entry.key,
            ))
        .toList();

    final questNotifier = ref.read(questListProvider.notifier);

    if (widget.existingQuest != null) {
      final updated = widget.existingQuest!.copyWith(
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim().isEmpty
            ? null
            : _descriptionController.text.trim(),
        statRewards: rewards,
        difficulty: _difficulty,
        repeatType: _repeatType,
        dueDate: _dueDate,
        subTasks: subTasks,
      );
      questNotifier.updateQuest(updated);
      if (mounted) Navigator.pop(context);
    } else {
      final isCustom = widget.template == null;
      final quest = Quest(
        id: _uuid.v4(),
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim().isEmpty
            ? null
            : _descriptionController.text.trim(),
        statRewards: rewards,
        difficulty: _difficulty,
        repeatType: _repeatType,
        dueDate: _dueDate,
        subTasks: subTasks,
        createdAt: DateTime.now(),
        isCustom: isCustom,
      );

      final added = questNotifier.addQuest(quest);
      if (!added) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isCustom
                  ? 'Yetersiz enerji veya günlük custom görev limiti doldu!'
                  : 'Yetersiz enerji!',
            ),
          ),
        );
        return;
      }
      if (mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.existingQuest != null
              ? 'Görevi Düzenle'
              : widget.template != null
                  ? 'Template\'den Ekle'
                  : 'Yeni Görev',
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Görev başlığı',
                hintText: 'Ne yapacaksın?',
                border: OutlineInputBorder(),
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Başlık gerekli' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Açıklama (opsiyonel)',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 20),
            Text(
              'Ana Stat',
              style: theme.textTheme.titleSmall?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              ),
            ),
            const SizedBox(height: 8),
            _StatSelector(
              selected: _primaryStat,
              onSelected: (stat) {
                setState(() {
                  _primaryStat = stat;
                  if (_secondaryStat == stat) _secondaryStat = null;
                });
              },
            ),
            if (_primaryStat != null) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'İkincil Stat (opsiyonel)',
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                      ),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: _secondaryStat != null
                        ? () => setState(() => _secondaryStat = null)
                        : () => setState(() {
                              final remaining = StatType.values
                                  .where((s) => s != _primaryStat)
                                  .toList();
                              _secondaryStat = remaining.first;
                            }),
                    icon: Icon(
                      _secondaryStat != null
                          ? Icons.remove_circle_outline
                          : Icons.add_circle_outline,
                      size: 18,
                    ),
                    label: Text(
                        _secondaryStat != null ? 'Kaldır' : 'Ekle'),
                  ),
                ],
              ),
              if (_secondaryStat != null) ...[
                const SizedBox(height: 8),
                _StatSelector(
                  selected: _secondaryStat,
                  onSelected: (stat) {
                    setState(() {
                      _secondaryStat =
                          stat == _primaryStat ? null : stat;
                    });
                  },
                  exclude: {_primaryStat!},
                ),
              ],
            ],
            const SizedBox(height: 20),
            Text(
              'Zorluk',
              style: theme.textTheme.titleSmall?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              ),
            ),
            const SizedBox(height: 8),
            SegmentedButton<Difficulty>(
              segments: const [
                ButtonSegment(
                    value: Difficulty.easy, label: Text('Kolay')),
                ButtonSegment(
                    value: Difficulty.medium, label: Text('Orta')),
                ButtonSegment(
                    value: Difficulty.hard, label: Text('Zor')),
              ],
              selected: {_difficulty},
              onSelectionChanged: (v) =>
                  setState(() => _difficulty = v.first),
            ),
            const SizedBox(height: 20),
            Text(
              'Tekrarlama',
              style: theme.textTheme.titleSmall?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              ),
            ),
            const SizedBox(height: 8),
            SegmentedButton<QuestRepeatType>(
              segments: const [
                ButtonSegment(
                    value: QuestRepeatType.none,
                    label: Text('Tek seferlik')),
                ButtonSegment(
                    value: QuestRepeatType.daily,
                    label: Text('Günlük')),
                ButtonSegment(
                    value: QuestRepeatType.weekly,
                    label: Text('Haftalık')),
                ButtonSegment(
                    value: QuestRepeatType.monthly,
                    label: Text('Aylık')),
              ],
              selected: {_repeatType},
              onSelectionChanged: (v) =>
                  setState(() => _repeatType = v.first),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Bitiş Tarihi (opsiyonel)',
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                    ),
                  ),
                ),
                TextButton.icon(
                  onPressed: _dueDate != null
                      ? () => setState(() => _dueDate = null)
                      : _pickDueDate,
                  icon: Icon(
                    _dueDate != null
                        ? Icons.clear
                        : Icons.calendar_today,
                    size: 18,
                  ),
                  label: Text(
                    _dueDate != null
                        ? '${_dueDate!.day}.${_dueDate!.month}.${_dueDate!.year}'
                        : 'Tarih Seç',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Alt Görevler',
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                    ),
                  ),
                ),
                TextButton.icon(
                  onPressed: _addSubTask,
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Ekle'),
                ),
              ],
            ),
            ..._subTasks.asMap().entries.map(
                  (entry) => _SubTaskFormRow(
                    index: entry.key,
                    form: entry.value,
                    onRemove: () => _removeSubTask(entry.key),
                  ),
                ),
            const SizedBox(height: 32),
            FilledButton(
              onPressed: _save,
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
              ),
              child: const Text('Görevi Kaydet'),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _StatSelector extends StatelessWidget {
  final StatType? selected;
  final ValueChanged<StatType> onSelected;
  final Set<StatType>? exclude;

  const _StatSelector({
    required this.selected,
    required this.onSelected,
    this.exclude,
  });

  @override
  Widget build(BuildContext context) {
    final stats = StatType.values
        .where((s) => exclude == null || !exclude!.contains(s))
        .toList();

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: stats.map((stat) {
        final isSelected = stat == selected;
        final color = StatConfig.colorFor(stat);
        final icon = StatConfig.iconFor(stat);
        final label = StatConfig.labelFor(stat);

        return GestureDetector(
          onTap: () => onSelected(stat),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected
                  ? color.withValues(alpha: 0.2)
                  : color.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? color : color.withValues(alpha: 0.15),
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 18, color: color),
                const SizedBox(width: 6),
                Text(
                  label,
                  style: TextStyle(
                    color: isSelected ? color : color.withValues(alpha: 0.7),
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _SubTaskForm {
  final TextEditingController controller;
  int xp;
  bool isOptional;

  _SubTaskForm({
    required this.controller,
    this.xp = 10,
    this.isOptional = false,
  });
}

class _SubTaskFormRow extends StatelessWidget {
  final int index;
  final _SubTaskForm form;
  final VoidCallback onRemove;

  const _SubTaskFormRow({
    required this.index,
    required this.form,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: [
          Expanded(
            child: TextFormField(
              controller: form.controller,
              decoration: InputDecoration(
                hintText: 'Alt görev ${index + 1}',
                border: const OutlineInputBorder(),
                isDense: true,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              ),
            ),
          ),
          const SizedBox(width: 8),
          _XpField(
            xp: form.xp,
            onChanged: (v) => form.xp = v,
          ),
          const SizedBox(width: 4),
          IconButton(
            onPressed: onRemove,
            icon: const Icon(Icons.remove_circle_outline, size: 20),
            color: Colors.red.withValues(alpha: 0.7),
            constraints: const BoxConstraints(),
            padding: EdgeInsets.zero,
          ),
        ],
      ),
    );
  }
}

class _XpField extends StatelessWidget {
  final int xp;
  final ValueChanged<int> onChanged;

  const _XpField({required this.xp, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 56,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.withValues(alpha: 0.4)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<int>(
          value: xp,
          isDense: true,
          items: [5, 10, 15, 20]
              .map((v) => DropdownMenuItem(
                    value: v,
                    child: Text('$v', style: const TextStyle(fontSize: 13)),
                  ))
              .toList(),
          onChanged: (v) {
            if (v != null) onChanged(v);
          },
        ),
      ),
    );
  }
}
