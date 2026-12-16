// ============================================================
// prayer_entry.dart
// المسؤولية: اسم الصلاة + وقتها + هل هي فرض (الشروق ليس فرضاً)
// المرحلة في الدليل: ٣
// المرجع: lib/models/prayer_entry.dart
// ============================================================
// TODO: اكتب هذا الملف بنفسك، ثم قارنه بالمرجع.
class PrayerEntry {
  final String name;
  final String nameArabic;
  final DateTime time;
  final bool isFard;

  PrayerEntry({
    required this.name,
    required this.nameArabic,
    required this.time,
    required this.isFard,
  });
}
