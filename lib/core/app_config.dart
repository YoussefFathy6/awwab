/// القيم الحساسة تُمرَّر وقت التشغيل ولا تُكتب في الكود:
/// flutter run --dart-define=SUPABASE_URL=https://xxx.supabase.co --dart-define=SUPABASE_ANON_KEY=xxxx
class AppConfig {
  static const supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  static const supabaseAnonKey = String.fromEnvironment('SUPABASE_ANON_KEY');
  static bool get supabaseConfigured =>
      supabaseUrl.isNotEmpty && supabaseAnonKey.isNotEmpty;

  // مصدر الأحاديث (يُستخدم في tools/fetch_hadith.dart)
  static const hadithCdn =
      'https://cdn.jsdelivr.net/gh/fawazahmed0/hadith-api@1/editions';
}
