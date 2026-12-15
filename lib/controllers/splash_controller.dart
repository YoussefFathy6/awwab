// ============================================================
// splash_controller.dart
// المسؤولية: ينتظر ١٫٤ ثانية ثم ينقل المستخدم للشاشة التالية (لاحقاً: onboarding ثم الصلاحيات أول مرة فقط)
// المرحلة في الدليل: ١
// المرجع: lib/controllers/splash_controller.dart
// ============================================================
// TODO: اكتب هذا الملف بنفسك، ثم قارنه بالمرجع.
import 'package:awwab/routes/app_routes.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  @override
  void onReady() {
    super.onReady();
    waitAndNavigate();
  }

  Future<void> waitAndNavigate() async {
    await Future.delayed(const Duration(milliseconds: 1400));
    Get.offAllNamed(AppRoutes.shell);
  }

  @override
  void onClose() {
    super.onClose();
  }
}
