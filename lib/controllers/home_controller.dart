// ============================================================
// home_controller.dart
// المسؤولية: آية اليوم (تتبدل يومياً من قائمة صغيرة)
// المرحلة في الدليل: ٢ ثم ٣
// المرجع: lib/controllers/home_controller.dart
// ============================================================
// TODO: اكتب هذا الملف بنفسك، ثم قارنه بالمرجع.
import 'dart:math';

import 'package:awwab/core/app_colors.dart';
import 'package:awwab/core/surah_data.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quran_library/quran_library.dart';
import 'dart:math';
import '../core/surah_data.dart';

class HomeController extends GetxController {
  final quranLibrary = QuranLibrary();

  static const _daily = <List<int>>[
    [2, 45],
    [2, 152],
    [2, 255],
    [2, 286],
    [3, 139],
    [6, 162],
    [9, 51],
    [13, 28],
    [14, 7],
    [20, 14],
    [20, 46],
    [29, 69],
    [33, 41],
    [39, 53],
    [40, 60],
    [55, 13],
    [65, 3],
    [93, 3],
    [94, 5],
    [94, 6],
  ];
  List<int> get ayahOfTheDay {
    final day = DateTime.now().difference(DateTime(DateTime.now().year)).inDays;
    return _daily[day % _daily.length];
  }

  @override
  void onInit() {
    final ayah = ayahOfTheDay;
    final SurahNamesModel SurahOfTheDay =
        quranLibrary.getSurahInfo(surahNumber: ayah[0]);
    super.onInit();
  }

  String removeDiacritics(String text) {
    return text.replaceAll(
      RegExp(r'[\u064B-\u065F\u0670\u06D6-\u06ED]'),
      '',
    );
  }

  String toArabicDigits(int number) {
    const digits = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];

    return number
        .toString()
        .split('')
        .map((digit) => digits[int.parse(digit)])
        .join();
  }

  Widget getSingleAyah(int surah, int ayah) => GetSingleAyah(
        surahNumber: surah,
        ayahNumber: ayah,
        fontSize: 22,
        textColor: AppColors.emerald,
        isDark: false,
        showAyahNumber: false,
      );
  String surahName(int surah) {
    SurahNamesModel info = quranLibrary.getSurahInfo(surahNumber: surah);

    return removeDiacritics(info.name);
  }
}
