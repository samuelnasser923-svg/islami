import '../core/app_assets.dart';

class Surah {
  const Surah(this.name, this.arabicName, this.verses);

  final String name;
  final String arabicName;
  final int verses;
}

class Hadith {
  const Hadith(this.title, this.body);

  final String title;
  final String body;
}

class RadioStation {
  const RadioStation(this.name);

  final String name;
}

class PrayerTime {
  const PrayerTime(this.name, this.time, this.period);

  final String name;
  final String time;
  final String period;
}

class Azkar {
  const Azkar(this.title, this.asset);

  final String title;
  final String asset;
}

abstract final class AppData {
  static const recentSurahs = [
    Surah('Al-Anbiya', 'الأنبياء', 112),
    Surah('Al-Fatiha', 'الفاتحة', 7),
  ];

  static const surahs = [
    Surah('Al-Fatiha', 'الفاتحة', 7),
    Surah('Al-Baqarah', 'البقرة', 286),
    Surah('Aal-E-Imran', 'آل عمران', 200),
    Surah('An-Nisa', 'النساء', 176),
    Surah('Al-Ma\'idah', 'المائدة', 120),
    Surah('Al-An\'am', 'الأنعام', 165),
    Surah('Al-A\'raf', 'الأعراف', 206),
    Surah('Al-Anfal', 'الأنفال', 75),
    Surah('At-Tawbah', 'التوبة', 129),
    Surah('Yunus', 'يونس', 109),
    Surah('Hud', 'هود', 123),
    Surah('Yusuf', 'يوسف', 111),
  ];

  static const hadiths = [
    Hadith(
      'الحديث الأول',
      'عن أمير المؤمنين أبي حفص عمر بن الخطاب رضي الله عنه، قال: '
          'سمعت رسول الله ﷺ يقول: «إنما الأعمال بالنيات، وإنما لكل امرئ ما نوى، '
          'فمن كانت هجرته إلى الله ورسوله، فهجرته إلى الله ورسوله، '
          'ومن كانت هجرته لدنيا يصيبها أو امرأة ينكحها، فهجرته إلى ما هاجر إليه». '
          'رواه إمام المحدثين أبو عبد الله محمد بن إسماعيل بن إبراهيم بن المغيرة '
          'بن بردزبه البخاري الجعفي، وأبو الحسين مسلم بن الحجاج بن مسلم القشيري '
          'النيسابوري، رضي الله عنهما في صحيحهما اللذين هما أصح الكتب المصنفة.',
    ),
    Hadith(
      'الحديث الثاني',
      'عن أبي هريرة رضي الله عنه قال: قال رسول الله ﷺ: '
          '«من كان يؤمن بالله واليوم الآخر فليقل خيرًا أو ليصمت، '
          'ومن كان يؤمن بالله واليوم الآخر فليكرم جاره، '
          'ومن كان يؤمن بالله واليوم الآخر فليكرم ضيفه». '
          'رواه البخاري ومسلم.',
    ),
    Hadith(
      'الحديث الثالث',
      'عن عبد الله بن عمرو رضي الله عنهما قال: قال رسول الله ﷺ: '
          '«المسلم من سلم المسلمون من لسانه ويده، '
          'والمهاجر من هجر ما نهى الله عنه». '
          'رواه البخاري.',
    ),
  ];

  static const radioStations = [
    RadioStation('Radio Ibrahim Al-Akdar'),
    RadioStation('Radio Al-Qaria Yassen'),
    RadioStation('Radio Ahmed Al-trabulsi'),
    RadioStation('Radio Addokali Mohammad Alalim'),
  ];

  static const prayerTimes = [
    PrayerTime('Fajr', '04:01', 'AM'),
    PrayerTime('Dhuhr', '01:01', 'PM'),
    PrayerTime('ASR', '04:38', 'PM'),
    PrayerTime('Maghrib', '07:57', 'PM'),
    PrayerTime('Isha', '09:09', 'PM'),
  ];

  static const azkarList = [
    Azkar('Evening Azkar', AppAssets.azkarEvening),
    Azkar('Morning Azkar', AppAssets.azkarMorning),
  ];
}
