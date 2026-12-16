// ============================================================
// notification_service.dart
// المسؤولية: تهيئة الإشعارات، طلب الأذونات، وجدولة إشعار لكل صلاة
// المرحلة في الدليل: ٣
// المرجع: lib/services/notification_service.dart
// ============================================================
// TODO: اكتب هذا الملف بنفسك، ثم قارنه بالمرجع.
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:flutter_timezone/flutter_timezone.dart';
import '../models/prayer_entry.dart';

class NotificationService extends GetxService {
  final _plugin = FlutterLocalNotificationsPlugin();

  Future<NotificationService> init() async {
    tz.initializeTimeZones();
    final name = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(name));
    const init = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: DarwinInitializationSettings(),
    );
    await _plugin.initialize(init);
    return this;
  }

  /// جدولة إشعار لكل صلاة. استدعها لأيام قادمة (مثلاً 7 أيام) وليس يوماً واحداً.
  /// على Android 12+ تحتاج صلاحية exact alarms، وبعض الأجهزة تقتل الخلفية:
  /// أرشد المستخدم لاستثناء التطبيق من توفير البطارية.
  Future<void> schedulePrayers(List<PrayerEntry> prayers,
      {int baseId = 100}) async {
    var id = baseId;
    for (final p in prayers.where((e) => e.isFard)) {
      if (p.time.isBefore(DateTime.now())) continue;
      await _plugin.zonedSchedule(
        id++,
        'حان الآن موعد صلاة ${p.name}',
        'أرحنا بها يا بلال',
        tz.TZDateTime.from(p.time, tz.local),
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'prayer_channel',
            'مواعيد الصلاة',
            importance: Importance.max,
            priority: Priority.high,
          ),
          iOS: DarwinNotificationDetails(),
        ),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
      );
    }
  }

  Future<void> scheduleTestNotification() async {
    final now = tz.TZDateTime.now(tz.local);
    final scheduledDate = now.add(const Duration(minutes: 2));

    print('الوقت الحالي: $now');
    print('موعد إشعار الاختبار: $scheduledDate');

    await _plugin.zonedSchedule(
      999999,
      'اختبار إشعار الصلاة',
      'لو وصلك الإشعار، فالجدولة تعمل.',
      scheduledDate,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'prayer_test_channel',
          'اختبار إشعار الصلاة',
          channelDescription: 'قناة مؤقتة لاختبار جدولة الإشعارات',
          importance: Importance.max,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );

    final pending = await _plugin.pendingNotificationRequests();
    for (final item in pending) {
      print('إشعار مجدول: id=${item.id}, title=${item.title}');
    }
  }

  Future<bool> requestExactAlarmPermission() async {
    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();

    final allowed = await android?.canScheduleExactNotifications() ?? false;
    if (allowed) return true;

    await android?.requestExactAlarmsPermission();

    // غالباً ستنتقل لإعدادات Android؛ ارجع للتطبيق واضغط الاختبار مرة أخرى.
    return await android?.canScheduleExactNotifications() ?? false;
  }

  Future<bool> requestNotificationPermission() async {
    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();

    return await android?.requestNotificationsPermission() ?? false;
  }

  Future<void> cancelAll() => _plugin.cancelAll();
}
