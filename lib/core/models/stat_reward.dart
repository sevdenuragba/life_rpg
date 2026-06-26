import 'enums.dart';

class StatReward {
  final StatType statType;
  final double multiplier;

  const StatReward({
    required this.statType,
    this.multiplier = 1.0,
  });

  Map<String, dynamic> toMap() => {
        'statType': statType.name,
        'multiplier': multiplier,
      };

  factory StatReward.fromMap(Map<String, dynamic> map) => StatReward(
        statType:
            StatType.values.firstWhere((e) => e.name == map['statType']),
        multiplier: (map['multiplier'] as num).toDouble(),
      );
}
