import 'package:hive_flutter/hive_flutter.dart';
import 'package:life_rpg/core/models/character.dart';
import 'package:life_rpg/core/models/quest.dart';
import 'package:life_rpg/core/models/habit.dart';
import 'package:life_rpg/core/models/achievement.dart';

class HiveHelper {
  static const String _characterBoxName = 'character';
  static const String _questBoxName = 'quests';
  static const String _habitBoxName = 'habits';
  static const String _achievementBoxName = 'achievements';

  static late Box _characterBox;
  static late Box _questBox;
  static late Box _habitBox;
  static late Box _achievementBox;

  static Future<void> init() async {
    await Hive.initFlutter();
    _characterBox = await Hive.openBox(_characterBoxName);
    _questBox = await Hive.openBox(_questBoxName);
    _habitBox = await Hive.openBox(_habitBoxName);
    _achievementBox = await Hive.openBox(_achievementBoxName);
  }

  static Future<void> saveCharacter(Character character) async {
    await _characterBox.put('data', character.toMap());
  }

  static Character? loadCharacter() {
    try {
      final map = _characterBox.get('data');
      if (map == null) return null;
      return Character.fromMap(Map<String, dynamic>.from(map));
    } catch (e) {
      return null;
    }
  }

  static Future<void> saveQuests(List<Quest> quests) async {
    await _questBox.put('data', quests.map((q) => q.toMap()).toList());
  }

  static List<Quest> loadQuests() {
    try {
      final list = _questBox.get('data');
      if (list == null) return [];
      return (list as List<dynamic>)
          .map((e) => Quest.fromMap(Map<String, dynamic>.from(e)))
          .toList();
    } catch (e) {
      return [];
    }
  }

  static Future<void> saveHabits(List<Habit> habits) async {
    await _habitBox.put('data', habits.map((h) => h.toMap()).toList());
  }

  static List<Habit> loadHabits() {
    try {
      final list = _habitBox.get('data');
      if (list == null) return [];
      return (list as List<dynamic>)
          .map((e) => Habit.fromMap(Map<String, dynamic>.from(e)))
          .toList();
    } catch (e) {
      return [];
    }
  }

  static Future<void> saveAchievements(
      List<Achievement> achievements) async {
    await _achievementBox.put(
        'data', achievements.map((a) => a.toMap()).toList());
  }

  static List<Achievement> loadAchievements() {
    try {
      final list = _achievementBox.get('data');
      if (list == null) return [];
      return (list as List<dynamic>)
          .map((e) => Achievement.fromMap(Map<String, dynamic>.from(e)))
          .toList();
    } catch (e) {
      return [];
    }
  }

  static Future<void> clearAll() async {
    await _characterBox.clear();
    await _questBox.clear();
    await _habitBox.clear();
    await _achievementBox.clear();
  }
}
