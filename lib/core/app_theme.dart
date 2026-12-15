import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_colors.dart';

/// الثيم الكامل للتطبيق (فاتح + ليلي) من لوحة ألوان واحدة.
///
/// مهم: useMaterial3 = false لأن quran_library تتطلب ذلك.
/// الأقسام: ألوان ← نصوص ← مكوّنات (AppBar, BottomNav, أزرار, حقول, ...).
class AppTheme {
  AppTheme._();

  /// الخطوط: أضفها في pubspec.yaml (انظر الشرح). لو لم تُضف ينزل Flutter للخط الافتراضي.
  static const String fontFamily = 'Cairo';
  static const String scriptureFont = 'Amiri'; // للآيات والأذكار والأحاديث

  static ThemeData get light => _build(_Palette.light);
  static ThemeData get dark => _build(_Palette.dark);

  static ThemeData _build(_Palette p) {
    final isDark = p.brightness == Brightness.dark;
    final text = _textTheme(p);
    final r12 = BorderRadius.circular(12);
    final r14 = BorderRadius.circular(14);
    final r16 = BorderRadius.circular(16);

    OutlineInputBorder inputBorder(Color c, [double w = 1]) =>
        OutlineInputBorder(
            borderRadius: r14, borderSide: BorderSide(color: c, width: w));

    return ThemeData(
      useMaterial3: false,
      brightness: p.brightness,
      fontFamily: fontFamily,

      // ---------- ألوان ----------
      primaryColor: p.primary,
      scaffoldBackgroundColor: p.bg,
      canvasColor: p.bg,
      cardColor: p.card, // AppCard يستخدم هذا اللون
      dividerColor: p.border,
      hintColor: p.muted,
      colorScheme: ColorScheme(
        brightness: p.brightness,
        primary: p.primary,
        onPrimary: p.onPrimary,
        secondary: AppColors.gold,
        onSecondary: AppColors.emerald,
        error: p.error,
        onError: p.onError,
        surface: p.card,
        onSurface: p.text,
      ),

      // ---------- نصوص وأيقونات ----------
      textTheme: text,
      iconTheme: IconThemeData(color: p.text, size: 24),

      // ---------- شريط التطبيق ----------
      appBarTheme: AppBarThemeData(
        backgroundColor: p.bg,
        foregroundColor: p.text,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: text.titleLarge,
        iconTheme: IconThemeData(color: p.text),
        systemOverlayStyle:
            (isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark)
                .copyWith(statusBarColor: Colors.transparent),
      ),

      // ---------- شريط التنقل السفلي ----------
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        type: BottomNavigationBarType.fixed,
        backgroundColor: p.nav,
        selectedItemColor: p.navSelected,
        unselectedItemColor: p.muted,
        selectedLabelStyle: TextStyle(
            fontFamily: fontFamily, fontSize: 12, fontWeight: FontWeight.w700),
        unselectedLabelStyle: TextStyle(
            fontFamily: fontFamily, fontSize: 12, fontWeight: FontWeight.w600),
        selectedIconTheme: const IconThemeData(size: 26),
        unselectedIconTheme: const IconThemeData(size: 24),
        showSelectedLabels: true,
        showUnselectedLabels: true,
        elevation: 8,
      ),

      // ---------- الأزرار ----------
      // ElevatedButton بعرض كامل. داخل Row لفّه بـ Expanded أو SizedBox(width: ...).
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: p.primary,
          foregroundColor: p.onPrimary,
          minimumSize: const Size.fromHeight(48),
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: r14),
          textStyle: TextStyle(
              fontFamily: fontFamily,
              fontSize: 16,
              fontWeight: FontWeight.w700),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: p.primary,
          minimumSize: const Size(64, 48),
          side: BorderSide(color: p.border, width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: r14),
          textStyle: TextStyle(
              fontFamily: fontFamily,
              fontSize: 15,
              fontWeight: FontWeight.w700),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: p.primary,
          minimumSize: const Size(64, 44),
          shape: RoundedRectangleBorder(borderRadius: r12),
          textStyle: TextStyle(
              fontFamily: fontFamily,
              fontSize: 14,
              fontWeight: FontWeight.w700),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: p.primary,
        foregroundColor: p.onPrimary,
        elevation: 2,
      ),

      // ---------- حقول الإدخال ----------
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: p.card,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: inputBorder(p.border),
        enabledBorder: inputBorder(p.border),
        focusedBorder: inputBorder(p.primary, 2),
        errorBorder: inputBorder(p.error),
        focusedErrorBorder: inputBorder(p.error, 2),
        labelStyle: text.bodyMedium?.copyWith(color: p.muted),
        floatingLabelStyle: text.bodyMedium?.copyWith(color: p.primary),
        hintStyle: text.bodyMedium?.copyWith(color: p.muted),
        errorStyle: text.bodySmall?.copyWith(color: p.error),
        counterStyle: text.bodySmall,
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: p.primary,
        selectionColor: p.primary.withValues(alpha: 0.25),
        selectionHandleColor: p.primary,
      ),

      // ---------- شرائح الاختيار (ChoiceChip وغيرها) ----------
      chipTheme: ChipThemeData(
        backgroundColor: p.card,
        selectedColor: p.primary,
        disabledColor: p.border,
        checkmarkColor: p.onPrimary,
        labelStyle: text.labelLarge,
        secondaryLabelStyle: text.labelLarge?.copyWith(color: p.onPrimary),
        side: BorderSide(color: p.border),
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 8),
      ),

      // ---------- مفاتيح وقوائم وفواصل ----------
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.selected) ? p.primary : p.muted),
        trackColor: WidgetStateProperty.resolveWith((s) =>
            s.contains(WidgetState.selected)
                ? p.primary.withValues(alpha: 0.4)
                : p.border),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: p.primary,
        textColor: p.text,
        titleTextStyle: text.titleMedium,
        subtitleTextStyle: text.bodySmall,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      ),
      dividerTheme: DividerThemeData(color: p.border, thickness: 1, space: 1),

      // ---------- بطاقات وحوارات وأوراق سفلية ----------
      cardTheme: CardThemeData(
        color: p.card,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
            borderRadius: r16, side: BorderSide(color: p.border)),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: p.card,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        titleTextStyle: text.titleLarge,
        contentTextStyle: text.bodyMedium,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: p.card,
        modalBackgroundColor: p.card,
        showDragHandle: true,
        dragHandleColor: p.border,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
      ),

      // ---------- تنبيهات وتقدم ----------
      snackBarTheme: SnackBarThemeData(
        backgroundColor: p.snack,
        contentTextStyle: text.bodyMedium?.copyWith(color: p.onSnack),
        actionTextColor: AppColors.gold,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: r12),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: p.primary,
        linearTrackColor: p.border,
        circularTrackColor: p.border,
        linearMinHeight: 8,
      ),
    );
  }

  // ====================== النصوص ======================
  static TextTheme _textTheme(_Palette p) {
    TextStyle s(double size, FontWeight w, {double h = 1.6, Color? c}) =>
        TextStyle(
          fontFamily: fontFamily,
          fontSize: size,
          fontWeight: w,
          height: h,
          color: c ?? p.text,
        );
    const w4 = FontWeight.w400, w6 = FontWeight.w600, w7 = FontWeight.w700;
    return TextTheme(
      displayLarge: s(40, w7, h: 1.3),
      displayMedium: s(34, w7, h: 1.3),
      displaySmall: s(28, w7, h: 1.3),
      headlineLarge: s(26, w7, h: 1.4),
      headlineMedium: s(24, w7, h: 1.4),
      headlineSmall: s(22, w7, h: 1.4),
      titleLarge: s(20, w7, h: 1.5),
      titleMedium: s(16, w6),
      titleSmall: s(14, w6),
      bodyLarge: s(16, w4, h: 1.8),
      bodyMedium: s(14, w4, h: 1.8),
      bodySmall: s(12, w4, h: 1.7, c: p.muted),
      labelLarge: s(14, w7, h: 1.4),
      labelMedium: s(12, w6, h: 1.4, c: p.muted),
      labelSmall: s(11, w6, h: 1.4, c: p.muted),
    );
  }
}

/// أنماط نصية خاصة (للآيات والأذكار والأرقام الكبيرة). اللون يُورَّث من المكان.
/// الاستخدام: Text(z.text, style: AppTextStyles.scripture)
class AppTextStyles {
  AppTextStyles._();

  static const scripture =
      TextStyle(fontFamily: AppTheme.scriptureFont, fontSize: 24, height: 2.0);
  static const scriptureLarge =
      TextStyle(fontFamily: AppTheme.scriptureFont, fontSize: 34, height: 2.0);
  static const counter = TextStyle(
      fontFamily: AppTheme.fontFamily,
      fontSize: 64,
      fontWeight: FontWeight.w700);
  static const countdown = TextStyle(
      fontFamily: AppTheme.fontFamily,
      fontSize: 26,
      fontWeight: FontWeight.w700);
}

/// لوحة ألوان لكل وضع. تغيير لون في وضع واحد يتم هنا فقط.
class _Palette {
  final Brightness brightness;
  final Color bg, card, border, text, muted;
  final Color primary, onPrimary, nav, navSelected;
  final Color error, onError, snack, onSnack;

  const _Palette({
    required this.brightness,
    required this.bg,
    required this.card,
    required this.border,
    required this.text,
    required this.muted,
    required this.primary,
    required this.onPrimary,
    required this.nav,
    required this.navSelected,
    required this.error,
    required this.onError,
    required this.snack,
    required this.onSnack,
  });

  static const light = _Palette(
    brightness: Brightness.light,
    bg: AppColors.surface,
    card: AppColors.card,
    border: AppColors.border,
    text: AppColors.ink,
    muted: AppColors.muted,
    primary: AppColors.primary,
    onPrimary: Colors.white,
    nav: AppColors.navLight,
    navSelected: AppColors.primary,
    error: AppColors.danger,
    onError: Colors.white,
    snack: AppColors.ink,
    onSnack: Colors.white,
  );

  static const dark = _Palette(
    brightness: Brightness.dark,
    bg: AppColors.darkBg,
    card: AppColors.darkCard,
    border: AppColors.darkBorder,
    text: AppColors.darkText,
    muted: AppColors.darkMuted,
    primary: AppColors.gold, // الذهبي هو لون التمييز في الليلي
    onPrimary: AppColors.emerald,
    nav: AppColors.darkNav,
    navSelected: AppColors.gold,
    error: AppColors.darkDanger,
    onError: AppColors.emerald,
    snack: AppColors.darkCard,
    onSnack: AppColors.darkText,
  );
}
