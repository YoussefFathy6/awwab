// ============================================================
// home_view.dart
// المسؤولية: الصلاة القادمة + اختصارات + آية اليوم
// المرحلة في الدليل: ١ ثم ٢ ثم ٣
// المرجع: lib/views/home/home_view.dart
// ============================================================
// TODO: اكتب هذا الملف بنفسك، ثم قارنه بالمرجع.
import 'package:awwab/controllers/home_controller.dart';
import 'package:awwab/views/more/more_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:awwab/core/app_colors.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    controller;
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'السلام عليكم',
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // التحية واسم التطبيق

              // الصلاة القادمة
              Card(
                color: AppColors.emerald,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'الصلاة القادمة',
                        textAlign: TextAlign.right,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: Colors.white70,
                                ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'الظهر',
                            style: Theme.of(context)
                                .textTheme
                                .headlineLarge
                                ?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          Text(
                            '٠١:٢٤:١٠',
                            style: Theme.of(context)
                                .textTheme
                                .headlineMedium
                                ?.copyWith(
                                  color: AppColors.gold,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'متبقٍّ على الأذان • ١٢:٠٥ م',
                        textAlign: TextAlign.right,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: Colors.white70,
                                ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // اختصارات الرئيسية
              SizedBox(height: 150, child: MoreView()),
              const SizedBox(height: 20),

              // آية اليوم
              Card(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                  side: BorderSide(
                      color: AppColors.emerald.withValues(alpha: 0.15)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'آية اليوم',
                        textAlign: TextAlign.right,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: AppColors.emerald,
                                ),
                      ),
                      const SizedBox(height: 12),
                      controller.getSingleAyah(
                        controller.ayahOfTheDay[0],
                        controller.ayahOfTheDay[1],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        '${controller.surahName(controller.ayahOfTheDay[0] - 1)} • '
                        '﴿${controller.toArabicDigits(controller.ayahOfTheDay[1])}﴾',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: AppColors.emerald,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
