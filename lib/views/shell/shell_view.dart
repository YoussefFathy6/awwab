// ============================================================
// shell_view.dart
// المسؤولية: الهيكل: IndexedStack + BottomNavigationBar
// المرحلة في الدليل: ١
// المرجع: lib/views/shell/shell_view.dart
// ============================================================
// TODO: اكتب هذا الملف بنفسك، ثم قارنه بالمرجع.
import 'package:awwab/controllers/shell_controller.dart';
import 'package:awwab/views/home/home_view.dart';
import 'package:awwab/views/quran/quran_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ShellView extends GetView<ShellController> {
  const ShellView({super.key});

  @override
  Widget build(BuildContext context) {
    controller;
    return Obx(() => Scaffold(
          body: SafeArea(
            child: IndexedStack(index: controller.index.value, children: const [
              HomeView(),
              QuranView(),
              Center(child: Text('الأذكار')),
              Center(child: Text('الصلاة')),
              Center(child: Text('المزيد')),
            ]),
          ),
          bottomNavigationBar: BottomNavigationBar(items: const [
            BottomNavigationBarItem(
              icon: SizedBox.shrink(),
              label: 'الرئيسية',
            ),
            BottomNavigationBarItem(icon: SizedBox.shrink(), label: 'المصحف'),
            BottomNavigationBarItem(icon: SizedBox.shrink(), label: 'الأذكار'),
            BottomNavigationBarItem(icon: SizedBox.shrink(), label: 'الصلاة'),
            BottomNavigationBarItem(icon: SizedBox.shrink(), label: 'المزيد'),
          ], currentIndex: controller.index.value, onTap: controller.changeTab),
        ));
  }
}
