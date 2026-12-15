// ============================================================
// splash_view.dart
// المسؤولية: شاشة البداية
// المرحلة في الدليل: ١
// المرجع: lib/views/splash/splash_view.dart
// ============================================================
// TODO: اكتب هذا الملف بنفسك، ثم قارنه بالمرجع.
import 'package:awwab/bindings/initial_binding.dart';
import 'package:awwab/controllers/splash_controller.dart';
import 'package:awwab/core/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    controller;

    return Scaffold(
      body: Container(
        color: AppColors.emerald,
        width: double.infinity,
        height: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "أوّاب",
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontSize: 72,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Amiri',
                    color: AppColors.gold,
                  ),
            ),
            Text("رفيقك الإيماني اليومي",
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Cairo',
                      color: Colors.white,
                    )),
          ],
        ),
      ),
    );
  }
}
