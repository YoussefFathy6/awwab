// ============================================================
// prayer_controller.dart
// المسؤولية: مواعيد اليوم، الصلاة القادمة، العدّاد التنازلي،
// وجدولة إشعارات ٧ أيام
// ============================================================

import 'dart:async';

import 'package:get/get.dart';

import '../models/prayer_entry.dart';
import '../services/location_service.dart';
import '../services/notification_service.dart';
import '../services/prayer_calc_service.dart';
import '../services/storage_service.dart';

class PrayerController extends GetxController {
  final LocationService _loc = Get.find<LocationService>();
  final PrayerCalcService _calc = Get.find<PrayerCalcService>();
  final StorageService _store = Get.find<StorageService>();

  final RxList<PrayerEntry> prayers = <PrayerEntry>[].obs;
  final Rxn<PrayerEntry> nextPrayer = Rxn<PrayerEntry>();
  final Rx<Duration> remaining = Duration.zero.obs;
  final RxBool usingFallbackLocation = false.obs;
  final RxBool loading = true.obs;

  // موقع القاهرة يُستخدم عند رفض الصلاحية أو تعذر تحديد الموقع.
  double _lat = 30.0444;
  double _lng = 31.2357;

  PrayerEntry? _tomorrowFajr;
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    loading.value = true;

    try {
      print('PrayerController: loading prayers...');
      print('PrayerController: requesting current location');

      try {
        final location = await _loc.current().timeout(
              const Duration(seconds: 10),
            );

        _lat = location.lat;
        _lng = location.lng;
        usingFallbackLocation.value = location.isFallback;

        print('PrayerController: location = $_lat, $_lng');
      } on TimeoutException catch (e) {
        print('PrayerController: location request timed out: $e');
        _useFallbackLocation();
      } catch (e, stackTrace) {
        print('PrayerController: location request failed: $e');
        print(stackTrace);
        _useFallbackLocation();
      }

      _calculatePrayers();

      _timer?.cancel();
      _timer = Timer.periodic(
        const Duration(seconds: 1),
        (_) => _tick(),
      );

      final adhanEnabled = _store.read<bool>('adhanEnabled') ?? true;
      await applyAdhanSetting(adhanEnabled);
    } catch (e, stackTrace) {
      print('PrayerController: failed to load prayers: $e');
      print(stackTrace);
    } finally {
      loading.value = false;
    }
  }

  void _useFallbackLocation() {
    _lat = 30.0444;
    _lng = 31.2357;
    usingFallbackLocation.value = true;

    print('PrayerController: using fallback location ($_lat, $_lng)');
  }

  void _calculatePrayers() {
    final today = DateTime.now();

    prayers.assignAll(_calc.forDate(_lat, _lng, today));

    final tomorrow = today.add(const Duration(days: 1));
    final tomorrowPrayers = _calc.forDate(_lat, _lng, tomorrow);

    _tomorrowFajr =
        tomorrowPrayers.where((prayer) => prayer.isFard).firstOrNull;

    _tick();
  }

  void _tick() {
    final now = DateTime.now();

    PrayerEntry? next;

    for (final prayer in prayers.where((entry) => entry.isFard)) {
      if (prayer.time.isAfter(now)) {
        next = prayer;
        break;
      }
    }

    next ??= _tomorrowFajr;
    nextPrayer.value = next;

    if (next != null) {
      final difference = next.time.difference(now);
      remaining.value = difference.isNegative ? Duration.zero : difference;
    } else {
      remaining.value = Duration.zero;
    }
  }

  /// تفعيل أو إلغاء إشعارات الصلاة للأيام السبعة القادمة.
  Future<void> applyAdhanSetting(bool enabled) async {
    if (!Get.isRegistered<NotificationService>()) {
      print('PrayerController: NotificationService is not registered yet');
      return;
    }

    final notificationService = Get.find<NotificationService>();
    await notificationService.cancelAll();

    if (!enabled) return;

    final today = DateTime.now();

    for (var day = 0; day < 7; day++) {
      final date = today.add(Duration(days: day));
      final dayPrayers = _calc.forDate(_lat, _lng, date);

      await notificationService.schedulePrayers(
        dayPrayers,
        baseId: 100 + day * 10,
      );
    }
  }

  String formatPrayerTime(DateTime time) {
    final hour = time.hour % 12 == 0 ? 12 : time.hour % 12;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.hour < 12 ? 'ص' : 'م';

    return '$hour:$minute $period';
  }

  String formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);

    return '${hours.toString().padLeft(2, '0')}:'
        '${minutes.toString().padLeft(2, '0')}:'
        '${seconds.toString().padLeft(2, '0')}';
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
