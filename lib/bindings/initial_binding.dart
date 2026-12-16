import 'package:awwab/controllers/home_controller.dart';
import 'package:awwab/controllers/prayer_controller.dart';
import 'package:awwab/controllers/shell_controller.dart';
import 'package:awwab/controllers/splash_controller.dart';
import 'package:awwab/services/location_service.dart';
import 'package:awwab/services/notification_service.dart';
import 'package:awwab/services/prayer_calc_service.dart';
import 'package:get/get.dart';
import '../services/api_client.dart';
import '../services/storage_service.dart';

/// هنا بنسجّل الـ services والـ controllers (Dependency Injection).
/// كل ما تكتب ملف جديد، افتح السطر المقابل له واعمل import.
class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // --- Services (جاهزة) ---
    Get.put(StorageService(), permanent: true);
    Get.put(ApiClient(), permanent: true);

    // --- Services (المرحلة ٣ و٤) ---
    Get.put(LocationService(), permanent: true);
    Get.put(PrayerCalcService(), permanent: true);
    Get.putAsync(() => NotificationService().init(), permanent: true);

    // --- Controllers ---
    // Get.put(KhatmaController(), permanent: true);        // المرحلة ٧ (يراقب دورة حياة التطبيق)
    Get.put(PrayerController(), permanent: true); // المرحلة ٣
    Get.lazyPut(() => SplashController(), fenix: true); // المرحلة ١
    Get.lazyPut(() => ShellController(), fenix: true); // المرحلة ١
    Get.lazyPut(() => HomeController(), fenix: true);
    // Get.lazyPut(() => QiblaController(), fenix: true);   // المرحلة ٤
    // Get.lazyPut(() => TasbeehController(), fenix: true); // المرحلة ٤
    // Get.lazyPut(() => AdhkarController(), fenix: true);  // المرحلة ٥
    // Get.lazyPut(() => HadithController(), fenix: true);  // المرحلة ٥
    // Get.lazyPut(() => FeedbackController(), fenix: true);// المرحلة ٦
    // Get.lazyPut(() => SettingsController(), fenix: true);// المرحلة ٧
  }
}
