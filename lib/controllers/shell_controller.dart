// ============================================================
// shell_controller.dart
// المسؤولية: يحمل رقم التبويب الحالي للتنقل السفلي. زر المصحف يفتح route مستقل بدل ما يغيّر التبويب
// المرحلة في الدليل: ١
// المرجع: lib/controllers/shell_controller.dart
// ============================================================
// TODO: اكتب هذا الملف بنفسك، ثم قارنه بالمرجع.
import 'package:awwab/routes/app_routes.dart';
import 'package:get/get.dart';

class ShellController extends GetxController {
  final index = 0.obs;

  void changeTab(int index) {
    if (index == 1) {
      Get.toNamed(AppRoutes.quran);
      return;
    }
    this.index.value = index;
  }
}
