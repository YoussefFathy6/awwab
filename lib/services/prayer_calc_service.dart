// ============================================================
// prayer_calc_service.dart
// المسؤولية: كل استخدام لمكتبة adhan_dart هنا فقط (الإصدار ٢ يستخدم named parameters)
// المرحلة في الدليل: ٣
// المرجع: lib/services/prayer_calc_service.dart (غير صحيح مع adhan_dart 2.x: اتبع الدليل)
// ============================================================
// TODO: اكتب هذا الملف بنفسك، ثم قارنه بالمرجع.
import 'package:adhan_dart/adhan_dart.dart';
import 'package:get/get.dart';
import '../models/prayer_entry.dart';

/// كل استخدام لمكتبة adhan_dart محصور في هذا الملف.
/// لو اختلف توقيع الدوال في الإصدار عندك (positional/named) عدّل هنا فقط.
class PrayerCalcService extends GetxService {
  List<PrayerEntry> forDate(double lat, double lng, DateTime date) {
    final coordinates = Coordinates(lat, lng);
    // طريقة الهيئة المصرية العامة للمساحة
    final params = CalculationMethodParameters.egyptian();
    params.madhab = Madhab.shafi;

    final t = PrayerTimes(
        coordinates: coordinates,
        date: date,
        calculationParameters: params,
        precision: true);
    return [
      PrayerEntry(
        name: 'Fajr',
        nameArabic: 'الفجر',
        time: t.fajr!.toLocal(),
        isFard: true,
      ),
      PrayerEntry(
        name: 'Shurooq',
        nameArabic: 'الشروق',
        time: t.sunrise!.toLocal(),
        isFard: false,
      ),
      PrayerEntry(
        name: 'Dhuhr',
        nameArabic: 'الظهر',
        time: t.dhuhr!.toLocal(),
        isFard: true,
      ),
      PrayerEntry(
        name: 'Asr',
        nameArabic: 'العصر',
        time: t.asr!.toLocal(),
        isFard: true,
      ),
      PrayerEntry(
        name: 'Maghrib',
        nameArabic: 'المغرب',
        time: t.maghrib!.toLocal(),
        isFard: true,
      ),
      PrayerEntry(
        name: 'Isha',
        nameArabic: 'العشاء',
        time: t.isha!.toLocal(),
        isFard: true,
      ),
    ];
  }
}
