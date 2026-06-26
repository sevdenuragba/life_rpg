import 'package:life_rpg/core/models/enums.dart';
import 'package:life_rpg/core/models/quest_template.dart';

class QuestTemplates {
  static const List<QuestTemplate> all = [
    // ════════════════════════════════════════
    //  STRENGTH
    // ════════════════════════════════════════
    QuestTemplate(
      id: 'str_01',
      title: 'Sabah sporu yap',
      description: '15 dakika esneme ve temel egzersiz',
      primaryStat: StatType.strength,
      difficulty: Difficulty.easy,
      subTaskTitles: ['Esneme hareketleri', 'Temel egzersizler'],
    ),
    QuestTemplate(
      id: 'str_02',
      title: '30 dakika koşu / yürüyüş',
      description: 'Tempolu yürüyüş veya hafif koşu',
      primaryStat: StatType.strength,
      difficulty: Difficulty.medium,
      subTaskTitles: ['Isınma', '30 dk kardiyo', 'Soğuma'],
    ),
    QuestTemplate(
      id: 'str_03',
      title: 'Evde yoga yap',
      description: 'Vücudu esnet ve zihni sakinleştir',
      primaryStat: StatType.strength,
      secondaryStat: StatType.wisdom,
      difficulty: Difficulty.easy,
      subTaskTitles: ['Nefes egzersizi', 'Yoga pozları'],
    ),
    QuestTemplate(
      id: 'str_04',
      title: 'Ağırlık antrenmanı',
      description: 'Spor salonunda tam vücut çalışması',
      primaryStat: StatType.strength,
      difficulty: Difficulty.hard,
      subTaskTitles: ['Üst vücut', 'Alt vücut', 'Core çalışması'],
    ),
    QuestTemplate(
      id: 'str_05',
      title: 'Bisiklete bin',
      description: 'Açık havada 30 dakika bisiklet sür',
      primaryStat: StatType.strength,
      difficulty: Difficulty.medium,
      subTaskTitles: ['Rota belirle', 'Bisiklet sür'],
    ),
    QuestTemplate(
      id: 'str_06',
      title: 'İp atla',
      description: '10 dakika ip atlama kardiyo',
      primaryStat: StatType.strength,
      difficulty: Difficulty.easy,
    ),
    QuestTemplate(
      id: 'str_07',
      title: 'Yüzme seansı',
      description: 'Havuzda 30 dakika yüzme',
      primaryStat: StatType.strength,
      difficulty: Difficulty.medium,
      subTaskTitles: ['Isınma', '25 dk yüzme', 'Soğuma'],
    ),
    QuestTemplate(
      id: 'str_08',
      title: 'Doğa yürüyüşü',
      description: 'Hafta sonu uzun bir doğa yürüyüşü planla',
      primaryStat: StatType.strength,
      secondaryStat: StatType.wisdom,
      difficulty: Difficulty.hard,
      subTaskTitles: ['Rota planla', 'Malzemeleri hazırla', 'Yürüyüşe çık'],
    ),

    // ════════════════════════════════════════
    //  INTELLIGENCE
    // ════════════════════════════════════════
    QuestTemplate(
      id: 'int_01',
      title: '20 dakika kitap oku',
      description: 'Kişisel gelişim veya alanında bir kitap',
      primaryStat: StatType.intelligence,
      difficulty: Difficulty.easy,
    ),
    QuestTemplate(
      id: 'int_02',
      title: 'Online kurs izle',
      description: 'Bir online dersin bir bölümünü tamamla',
      primaryStat: StatType.intelligence,
      secondaryStat: StatType.creativity,
      difficulty: Difficulty.medium,
      subTaskTitles: ['Dersi izle', 'Not al'],
    ),
    QuestTemplate(
      id: 'int_03',
      title: 'Podcast / sesli kitap dinle',
      description: 'Yoldayken veya iş yaparken öğren',
      primaryStat: StatType.intelligence,
      difficulty: Difficulty.easy,
    ),
    QuestTemplate(
      id: 'int_04',
      title: 'Yabancı dil pratiği yap',
      description: '20 dakika dil çalışması veya konuşma pratiği',
      primaryStat: StatType.intelligence,
      difficulty: Difficulty.medium,
      subTaskTitles: ['Kelime tekrarı', 'Konuşma pratiği'],
    ),
    QuestTemplate(
      id: 'int_05',
      title: 'Belgesel izle',
      description: 'Bir belgesel izle ve not al',
      primaryStat: StatType.intelligence,
      difficulty: Difficulty.easy,
    ),
    QuestTemplate(
      id: 'int_06',
      title: 'Satranç / zeka oyunu oyna',
      description: 'Stratejik düşünme becerini geliştir',
      primaryStat: StatType.intelligence,
      difficulty: Difficulty.easy,
    ),
    QuestTemplate(
      id: 'int_07',
      title: 'Bir konuda araştırma yap',
      description: 'Merak ettiğin bir konuyu derinlemesine araştır',
      primaryStat: StatType.intelligence,
      difficulty: Difficulty.medium,
      subTaskTitles: ['Kaynakları topla', 'Not al', 'Özet çıkar'],
    ),
    QuestTemplate(
      id: 'int_08',
      title: 'Teknik makale / blog yazısı yaz',
      description: 'Öğrendiğin bir konuyu başkalarına anlat',
      primaryStat: StatType.intelligence,
      secondaryStat: StatType.creativity,
      difficulty: Difficulty.hard,
      subTaskTitles: [
        'Konu belirle ve araştır',
        'Taslak çıkar',
        'Makaleyi yaz',
        'Düzenle ve yayınla',
      ],
    ),
    QuestTemplate(
      id: 'int_09',
      title: 'Bulmaca çöz',
      description: 'Sudoku, crossword veya mantık sorusu çöz',
      primaryStat: StatType.intelligence,
      difficulty: Difficulty.easy,
    ),

    // ════════════════════════════════════════
    //  WISDOM
    // ════════════════════════════════════════
    QuestTemplate(
      id: 'wis_01',
      title: '5 dakika meditasyon',
      description: 'Nefes egzersizi ve farkındalık pratiği',
      primaryStat: StatType.wisdom,
      difficulty: Difficulty.easy,
    ),
    QuestTemplate(
      id: 'wis_02',
      title: 'Günlük tut',
      description: 'Günün değerlendirmesi ve duygularını yaz',
      primaryStat: StatType.wisdom,
      secondaryStat: StatType.creativity,
      difficulty: Difficulty.medium,
      subTaskTitles: ['Günü değerlendir', 'Şükran listesi yaz'],
    ),
    QuestTemplate(
      id: 'wis_03',
      title: 'Dijital detoks yap',
      description: '2 saat boyunca telefona bakma',
      primaryStat: StatType.wisdom,
      difficulty: Difficulty.hard,
      subTaskTitles: [
        'Bildirimleri kapat',
        'Telefonu başka odaya koy',
        '2 saat kesintisiz odaklan',
      ],
    ),
    QuestTemplate(
      id: 'wis_04',
      title: 'Doğada vakit geçir',
      description: 'Parkta yürüyüş veya doğada oturup sessizliği dinle',
      primaryStat: StatType.wisdom,
      secondaryStat: StatType.vitality,
      difficulty: Difficulty.easy,
    ),
    QuestTemplate(
      id: 'wis_05',
      title: 'Nefes egzersizi yap',
      description: '5 dakika derin nefes tekniği uygula',
      primaryStat: StatType.wisdom,
      difficulty: Difficulty.easy,
    ),
    QuestTemplate(
      id: 'wis_06',
      title: 'Hedeflerini gözden geçir',
      description: 'Kısa ve uzun vadeli hedeflerini değerlendir',
      primaryStat: StatType.wisdom,
      difficulty: Difficulty.medium,
      subTaskTitles: ['Hedefleri yaz', 'İlerlemeyi değerlendir', 'Yeni hedef belirle'],
    ),
    QuestTemplate(
      id: 'wis_07',
      title: 'Sessizlikte vakit geçir',
      description: '1 saat boyunca hiçbir şey yapmadan otur',
      primaryStat: StatType.wisdom,
      difficulty: Difficulty.hard,
    ),
    QuestTemplate(
      id: 'wis_08',
      title: 'Birine yardım et',
      description: 'Bir arkadaşına veya yabancıya yardım eli uzat',
      primaryStat: StatType.wisdom,
      secondaryStat: StatType.charisma,
      difficulty: Difficulty.medium,
    ),

    // ════════════════════════════════════════
    //  CHARISMA
    // ════════════════════════════════════════
    QuestTemplate(
      id: 'cha_01',
      title: 'Bir arkadaşına mesaj at',
      description: 'Uzun süredir konuşmadığın birine selam ver',
      primaryStat: StatType.charisma,
      difficulty: Difficulty.easy,
    ),
    QuestTemplate(
      id: 'cha_02',
      title: 'Telefonla birini ara',
      description: 'Sesini duymak istediğin birini ara',
      primaryStat: StatType.charisma,
      difficulty: Difficulty.medium,
    ),
    QuestTemplate(
      id: 'cha_03',
      title: 'Birine iltifat et',
      description: 'İçten bir iltifatla birinin gününü güzelleştir',
      primaryStat: StatType.charisma,
      difficulty: Difficulty.easy,
    ),
    QuestTemplate(
      id: 'cha_04',
      title: 'Sosyal etkinliğe katıl',
      description: 'Bir buluşma, atölye veya networking etkinliği',
      primaryStat: StatType.charisma,
      difficulty: Difficulty.medium,
      subTaskTitles: ['Etkinlik bul', 'Katılımını bildir', 'Etkinliğe git'],
    ),
    QuestTemplate(
      id: 'cha_05',
      title: 'Yeni biriyle tanış',
      description: 'Daha önce konuşmadığın biriyle sohbet başlat',
      primaryStat: StatType.charisma,
      difficulty: Difficulty.hard,
    ),
    QuestTemplate(
      id: 'cha_06',
      title: 'Grup sohbetine katıl',
      description: 'Bir grup etkinliğinde aktif rol al',
      primaryStat: StatType.charisma,
      difficulty: Difficulty.medium,
    ),
    QuestTemplate(
      id: 'cha_07',
      title: 'Topluluk önünde sunum yap',
      description: 'Bir konuda kısa bir sunum hazırla ve sun',
      primaryStat: StatType.charisma,
      secondaryStat: StatType.intelligence,
      difficulty: Difficulty.hard,
      subTaskTitles: ['Sunum hazırla', 'Pratik yap', 'Sunumu gerçekleştir'],
    ),
    QuestTemplate(
      id: 'cha_08',
      title: 'Gönüllü etkinliğe katıl',
      description: 'Bir sivil toplum kuruluşunda gönüllü ol',
      primaryStat: StatType.charisma,
      secondaryStat: StatType.wisdom,
      difficulty: Difficulty.hard,
      subTaskTitles: ['Kuruluş araştır', 'Başvuru yap', 'Etkinliğe katıl'],
    ),

    // ════════════════════════════════════════
    //  VITALITY
    // ════════════════════════════════════════
    QuestTemplate(
      id: 'vit_01',
      title: '8 saat uyku hedefi',
      description: 'Düzenli uyku ile güne zinde başla',
      primaryStat: StatType.vitality,
      difficulty: Difficulty.easy,
    ),
    QuestTemplate(
      id: 'vit_02',
      title: 'Sağlıklı yemek hazırla',
      description: 'Evde dengeli ve sağlıklı bir öğün yap',
      primaryStat: StatType.vitality,
      secondaryStat: StatType.creativity,
      difficulty: Difficulty.medium,
      subTaskTitles: ['Malzemeleri al', 'Yemeği hazırla'],
    ),
    QuestTemplate(
      id: 'vit_03',
      title: 'Su hedefini tamamla',
      description: 'Günlük en az 2 litre su iç',
      primaryStat: StatType.vitality,
      difficulty: Difficulty.easy,
    ),
    QuestTemplate(
      id: 'vit_04',
      title: 'Düzenli uyku saati belirle',
      description: 'Her gün aynı saatte yatıp kalkma alışkanlığı',
      primaryStat: StatType.vitality,
      secondaryStat: StatType.wisdom,
      difficulty: Difficulty.medium,
      subTaskTitles: ['Yatış saati belirle', ' alarm kur', 'Rutini uygula'],
    ),
    QuestTemplate(
      id: 'vit_05',
      title: 'Öğünlerine sebze ekle',
      description: 'Her öğünde en az bir porsiyon sebze tüket',
      primaryStat: StatType.vitality,
      difficulty: Difficulty.easy,
    ),
    QuestTemplate(
      id: 'vit_06',
      title: 'Sabah rutini oluştur',
      description: 'Güne başlarken sağlıklı bir ritüel geliştir',
      primaryStat: StatType.vitality,
      difficulty: Difficulty.medium,
      subTaskTitles: ['Erken kalk', 'Su iç', 'Hafif hareket et'],
    ),
    QuestTemplate(
      id: 'vit_07',
      title: 'Alkol / şeker tüketimini azalt',
      description: 'Bir gün boyunca şekerli ve alkollü içeceklerden uzak dur',
      primaryStat: StatType.vitality,
      difficulty: Difficulty.hard,
    ),
    QuestTemplate(
      id: 'vit_08',
      title: 'Vücut farkındalığı egzersizi',
      description: 'Vücut ağrılarına yönelik esneme ve gevşeme yap',
      primaryStat: StatType.vitality,
      difficulty: Difficulty.easy,
    ),

    // ════════════════════════════════════════
    //  CREATIVITY
    // ════════════════════════════════════════
    QuestTemplate(
      id: 'cre_01',
      title: '10 dakika çizim / karalama yap',
      description: 'Yaratıcı kaslarını çalıştır',
      primaryStat: StatType.creativity,
      difficulty: Difficulty.easy,
    ),
    QuestTemplate(
      id: 'cre_02',
      title: 'Müzik aleti çal / şarkı söyle',
      description: 'Enstrüman pratiği yap veya şarkı söyle',
      primaryStat: StatType.creativity,
      difficulty: Difficulty.medium,
      subTaskTitles: ['Isınma egzersizleri', 'Ana parçayı çal'],
    ),
    QuestTemplate(
      id: 'cre_03',
      title: 'Fotoğrafçılık dene',
      description: 'Telefonunla veya kameranla yaratıcı kareler yakala',
      primaryStat: StatType.creativity,
      difficulty: Difficulty.easy,
    ),
    QuestTemplate(
      id: 'cre_04',
      title: 'Yeni bir yemek tarifi dene',
      description: 'Daha önce hiç yapmadığın bir yemeği pişir',
      primaryStat: StatType.creativity,
      secondaryStat: StatType.vitality,
      difficulty: Difficulty.medium,
      subTaskTitles: ['Tarif seç', 'Malzemeleri al', 'Pişir ve tad'],
    ),
    QuestTemplate(
      id: 'cre_05',
      title: 'Şiir / kısa hikaye yaz',
      description: 'Duygularını kelimelere dök',
      primaryStat: StatType.creativity,
      secondaryStat: StatType.wisdom,
      difficulty: Difficulty.medium,
    ),
    QuestTemplate(
      id: 'cre_06',
      title: 'Yaratıcı proje başlat',
      description: 'Uzun süredir ertelediğin bir projeye başla',
      primaryStat: StatType.creativity,
      difficulty: Difficulty.hard,
      subTaskTitles: ['Proje planı çıkar', 'İlk adımı at', 'İlerlemeyi kaydet'],
    ),
    QuestTemplate(
      id: 'cre_07',
      title: 'Beyin fırtınası yap',
      description: 'Bir konuda 10 fikir üret, hiçbirini eleme',
      primaryStat: StatType.creativity,
      difficulty: Difficulty.easy,
    ),
    QuestTemplate(
      id: 'cre_08',
      title: 'Kolaj / el işi yap',
      description: 'Dergilerden veya dijitalden bir kolaj hazırla',
      primaryStat: StatType.creativity,
      difficulty: Difficulty.easy,
    ),
    QuestTemplate(
      id: 'cre_09',
      title: 'Müzik listesi oluştur',
      description: 'Bir ruh haline göre şarkılardan oluşan bir liste hazırla',
      primaryStat: StatType.creativity,
      difficulty: Difficulty.easy,
    ),
  ];

  static List<QuestTemplate> byStat(StatType stat) =>
      all.where((t) => t.primaryStat == stat).toList();
}
