import 'package:flutter/material.dart';

/// ألوان التطبيق. الأسماء القديمة محفوظة كما هي، وأُضيفت ألوان جديدة للفاتح والليلي.
class AppColors {
  AppColors._();

  // ---- الهوية (موجودة سابقاً) ----
  static const emerald = Color(0xFF0F3D3E);
  static const primary = Color(0xFF0F5C57);
  static const gold = Color(0xFFE3C26D);
  static const surface = Color(0xFFF4F7F5);
  static const border = Color(0xFFD5E1DC);
  static const ink = Color(0xFF102A2B);
  static const muted = Color(0xFF4A6466);

  // ---- الوضع الفاتح (إضافات) ----
  static const card = Color(0xFFFFFFFF);
  static const navLight = Color(0xFFFFFFFF);
  static const danger = Color(0xFFB3261E);
  static const success = Color(0xFF0B4A3F); // لون النص فوق successBg
  static const successBg = Color(0xFFDDF0E8);
  static const warningBg = Color(0xFFFFF6DC);

  // ---- الوضع الليلي ----
  static const darkBg = Color(0xFF0B1F20);
  static const darkCard = Color(0xFF12302F);
  static const darkBorder = Color(0xFF245250);
  static const darkText = Color(0xFFE8F1EE);
  static const darkMuted = Color(0xFF9DB9B4);
  static const darkNav = Color(0xFF0F2A2B);
  static const darkDanger = Color(0xFFF2B8B5);
}
