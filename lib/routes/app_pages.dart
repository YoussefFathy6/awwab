import 'package:awwab/views/quran/quran_view.dart';
import 'package:awwab/views/shell/shell_view.dart';
import 'package:awwab/views/splash/splash_view.dart';
import 'package:get/get.dart';
import '../core/todo_page.dart';
import 'app_routes.dart';

/// كل الشاشات هنا مؤقتاً TodoPage. كل ما تكتب شاشة:
///   1) اعمل import لها.
///   2) بدّل TodoPage('...') بالشاشة الحقيقية. مثال:
///        GetPage(name: AppRoutes.splash, page: () => const SplashView()),
class AppPages {
  static final pages = <GetPage>[
    GetPage(name: AppRoutes.splash, page: () => const SplashView()),
    GetPage(
        name: AppRoutes.onboarding, page: () => const TodoPage('Onboarding')),
    GetPage(
        name: AppRoutes.permissions, page: () => const TodoPage('Permissions')),
    GetPage(name: AppRoutes.shell, page: () => const ShellView()),
    GetPage(name: AppRoutes.quran, page: () => const QuranView()),
    GetPage(name: AppRoutes.hadith, page: () => const TodoPage('Hadith')),
    GetPage(name: AppRoutes.qibla, page: () => const TodoPage('Qibla')),
    GetPage(name: AppRoutes.tasbeeh, page: () => const TodoPage('Tasbeeh')),
    GetPage(name: AppRoutes.khatma, page: () => const TodoPage('Khatma')),
    GetPage(name: AppRoutes.feedback, page: () => const TodoPage('Feedback')),
    GetPage(name: AppRoutes.settings, page: () => const TodoPage('Settings')),
  ];
}
