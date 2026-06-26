import 'package:life_rpg/core/models/achievement.dart';

class AchievementData {
  static const List<Achievement> all = [
    // ── Quest Related ──
    Achievement(
      id: 'q_01',
      title: 'İlk Adım',
      description: 'İlk görevini tamamla',
      iconName: 'check_circle',
      requirementType: 'quests_completed',
      requirementValue: 1,
    ),
    Achievement(
      id: 'q_05',
      title: 'Görev Acemisi',
      description: '5 görev tamamla',
      iconName: 'assignment',
      requirementType: 'quests_completed',
      requirementValue: 5,
    ),
    Achievement(
      id: 'q_10',
      title: 'Görev Ustası',
      description: '10 görev tamamla',
      iconName: 'star',
      requirementType: 'quests_completed',
      requirementValue: 10,
    ),
    Achievement(
      id: 'q_25',
      title: 'Görev Savaşçısı',
      description: '25 görev tamamla',
      iconName: 'military_tech',
      requirementType: 'quests_completed',
      requirementValue: 25,
    ),
    Achievement(
      id: 'q_50',
      title: 'Görev Efsanesi',
      description: '50 görev tamamla',
      iconName: 'emoji_events',
      requirementType: 'quests_completed',
      requirementValue: 50,
    ),

    // ── Level Related ──
    Achievement(
      id: 'l_02',
      title: 'Yeni Başlangıç',
      description: 'Seviye 2\'ye ulaş',
      iconName: 'trending_up',
      requirementType: 'level_reached',
      requirementValue: 2,
    ),
    Achievement(
      id: 'l_05',
      title: 'Tecrübeli',
      description: 'Seviye 5\'e ulaş',
      iconName: 'rocket_launch',
      requirementType: 'level_reached',
      requirementValue: 5,
    ),
    Achievement(
      id: 'l_10',
      title: 'Usta',
      description: 'Seviye 10\'a ulaş',
      iconName: 'auto_awesome',
      requirementType: 'level_reached',
      requirementValue: 10,
    ),
    Achievement(
      id: 'l_25',
      title: 'Efsane',
      description: 'Seviye 25\'e ulaş',
      iconName: 'stars',
      requirementType: 'level_reached',
      requirementValue: 25,
    ),

    // ── Habit Related ──
    Achievement(
      id: 'h_01',
      title: 'İlk Alışkanlık',
      description: 'İlk alışkanlığını oluştur',
      iconName: 'repeat',
      requirementType: 'habits_created',
      requirementValue: 1,
    ),
    Achievement(
      id: 'h_07',
      title: 'Alışkanlık Zinciri',
      description: '7 günlük seri yakala',
      iconName: 'local_fire_department',
      requirementType: 'habit_streak_7',
      requirementValue: 1,
    ),
    Achievement(
      id: 'h_30',
      title: 'Demir İrade',
      description: '30 günlük seri yakala',
      iconName: 'whatshot',
      requirementType: 'habit_streak_30',
      requirementValue: 1,
    ),

    // ── Stat Related ──
    Achievement(
      id: 's_str_10',
      title: 'Güçlü',
      description: 'Güç stat\'ünü 10 yap',
      iconName: 'fitness_center',
      requirementType: 'stat_strength',
      requirementValue: 10,
    ),
    Achievement(
      id: 's_int_10',
      title: 'Aydın',
      description: 'Zeka stat\'ünü 10 yap',
      iconName: 'menu_book',
      requirementType: 'stat_intelligence',
      requirementValue: 10,
    ),
    Achievement(
      id: 's_wis_10',
      title: 'Bilge',
      description: 'Bilgelik stat\'ünü 10 yap',
      iconName: 'self_improvement',
      requirementType: 'stat_wisdom',
      requirementValue: 10,
    ),
    Achievement(
      id: 's_cha_10',
      title: 'Karizmatik',
      description: 'Karizma stat\'ünü 10 yap',
      iconName: 'groups',
      requirementType: 'stat_charisma',
      requirementValue: 10,
    ),
    Achievement(
      id: 's_vit_10',
      title: 'Zinde',
      description: 'Canlılık stat\'ünü 10 yap',
      iconName: 'favorite',
      requirementType: 'stat_vitality',
      requirementValue: 10,
    ),
    Achievement(
      id: 's_cre_10',
      title: 'Yaratıcı',
      description: 'Yaratıcılık stat\'ünü 10 yap',
      iconName: 'palette',
      requirementType: 'stat_creativity',
      requirementValue: 10,
    ),

    // ── Hard Quest ──
    Achievement(
      id: 'hard_01',
      title: 'Zorlu Başlangıç',
      description: 'İlk zor görevini tamamla',
      iconName: 'warning',
      requirementType: 'hard_quests_completed',
      requirementValue: 1,
    ),
    Achievement(
      id: 'hard_10',
      title: 'Zorluklarla Mücadele',
      description: '10 zor görev tamamla',
      iconName: 'shield',
      requirementType: 'hard_quests_completed',
      requirementValue: 10,
    ),
  ];
}
