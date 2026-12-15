class AppRoutes {
  static const splash = '/splash';
  static const onboarding = '/onboarding';
  static const permissions = '/permissions';
  static const shell = '/';
  static const quran = '/quran';
  static const hadith = '/hadith';
  static const qibla = '/qibla';
  static const tasbeeh = '/tasbeeh';
  static const khatma = '/khatma';
  static const feedback = '/feedback';
  static const settings = '/settings';
  static const adhkar = '/adhkar';

  /// لقائمة التنقل المؤقتة في TodoPage فقط (احذفها لاحقاً).
  static const all = <String, String>{
    'Splash': splash,
    'Onboarding': onboarding,
    'Permissions': permissions,
    'Shell': shell,
    'Quran': quran,
    'Hadith': hadith,
    'Qibla': qibla,
    'Tasbeeh': tasbeeh,
    'Khatma': khatma,
    'Feedback': feedback,
    'Settings': settings,
  };
}
