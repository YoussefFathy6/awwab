// ============================================================
// quran_view.dart
// المسؤولية: غلاف على QuranLibraryScreen
// المرحلة في الدليل: ٢
// المرجع: lib/views/quran/quran_view.dart
// ============================================================
// TODO: اكتب هذا الملف بنفسك، ثم قارنه بالمرجع.
import 'package:flutter/material.dart';
import 'package:quran_library/quran_library.dart';

class QuranView extends StatelessWidget {
  const QuranView({super.key});
  @override
  Widget build(BuildContext context) =>
      QuranLibraryScreen(parentContext: context);
}
