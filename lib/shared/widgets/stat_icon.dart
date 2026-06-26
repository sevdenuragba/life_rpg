import 'package:flutter/material.dart';
import 'package:life_rpg/core/models/enums.dart';
import 'package:life_rpg/shared/widgets/stat_config.dart';

class StatIcon extends StatelessWidget {
  final StatType statType;
  final double size;
  final bool showLabel;

  const StatIcon({
    super.key,
    required this.statType,
    this.size = 24,
    this.showLabel = false,
  });

  @override
  Widget build(BuildContext context) {
    final icon = StatConfig.iconFor(statType);
    final color = StatConfig.colorFor(statType);
    final label = StatConfig.labelFor(statType);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: EdgeInsets.all(size * 0.2),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: size),
        ),
        if (showLabel) ...[
          const SizedBox(width: 8),
          Text(label, style: TextStyle(color: color, fontWeight: FontWeight.w500)),
        ],
      ],
    );
  }
}

class StatBadge extends StatelessWidget {
  final StatType statType;

  const StatBadge({super.key, required this.statType});

  @override
  Widget build(BuildContext context) {
    final color = StatConfig.colorFor(statType);
    final label = StatConfig.labelFor(statType);
    final icon = StatConfig.iconFor(statType);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Text(label, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
