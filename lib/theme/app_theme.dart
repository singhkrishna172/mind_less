import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

@immutable
class AppTokens extends ThemeExtension<AppTokens> {
  final bool isDark;
  final Color bg;
  final Color bgElevated;
  final Color card;
  final Color cardAlt;
  final Color border;
  final Color borderSoft;
  final Color text;
  final Color textMuted;
  final Color textDim;
  final Color nav;
  final Color navBorder;
  final Color chip;
  final Color sheet;
  final Color glassFill;
  final Color glassFillStrong;
  final Color glassBorder;
  final Color glassHighlight;
  final List<BoxShadow> cardShadow;

  const AppTokens({
    required this.isDark,
    required this.bg,
    required this.bgElevated,
    required this.card,
    required this.cardAlt,
    required this.border,
    required this.borderSoft,
    required this.text,
    required this.textMuted,
    required this.textDim,
    required this.nav,
    required this.navBorder,
    required this.chip,
    required this.sheet,
    required this.glassFill,
    required this.glassFillStrong,
    required this.glassBorder,
    required this.glassHighlight,
    required this.cardShadow,
  });

  static const dark = AppTokens(
    isDark: true,
    bg: Color(0xFF0A0908),
    bgElevated: Color(0xFF141210),
    card: Color(0xFF171513),
    cardAlt: Color(0xFF1D1A18),
    border: Color(0xFF332D29),
    borderSoft: Color(0xFF2A2522),
    text: Color(0xFFF6F2EE),
    textMuted: Color(0xFFB8AEA6),
    textDim: Color(0xFF7E766F),
    nav: Color(0xFF120F0D),
    navBorder: Color(0xFF3A322D),
    chip: Color(0xFF211D1A),
    sheet: Color(0xFF171412),
    glassFill: Color(0x14FFFFFF),
    glassFillStrong: Color(0x1FFFFFFF),
    glassBorder: Color(0x24FFFFFF),
    glassHighlight: Color(0x1AFFFFFF),
    cardShadow: [
      BoxShadow(color: Color(0x66000000), blurRadius: 20, offset: Offset(0, 10)),
      BoxShadow(color: Color(0x22E07A45), blurRadius: 24, offset: Offset(0, 0)),
    ],
  );

  static const light = AppTokens(
    isDark: false,
    bg: Color(0xFFF8F5F2),
    bgElevated: Color(0xFFFFFCFA),
    card: Color(0xFFFFFCFA),
    cardAlt: Color(0xFFF6F1ED),
    border: Color(0xFFE6DDD6),
    borderSoft: Color(0xFFEDE5DE),
    text: Color(0xFF1E1815),
    textMuted: Color(0xFF6F665F),
    textDim: Color(0xFF958C85),
    nav: Color(0xFFFDF9F6),
    navBorder: Color(0xFFE3D8CF),
    chip: Color(0xFFF2EBE6),
    sheet: Color(0xFFFFFBF8),
    glassFill: Color(0xADFFFFFF),
    glassFillStrong: Color(0xD9FFFFFF),
    glassBorder: Color(0x8CFFFFFF),
    glassHighlight: Color(0xCCFFFFFF),
    cardShadow: [
      BoxShadow(color: Color(0x14000000), blurRadius: 16, offset: Offset(0, 8)),
      BoxShadow(color: Color(0x0FE07A45), blurRadius: 18, offset: Offset(0, 2)),
    ],
  );

  @override
  AppTokens copyWith({
    bool? isDark,
    Color? bg,
    Color? bgElevated,
    Color? card,
    Color? cardAlt,
    Color? border,
    Color? borderSoft,
    Color? text,
    Color? textMuted,
    Color? textDim,
    Color? nav,
    Color? navBorder,
    Color? chip,
    Color? sheet,
    Color? glassFill,
    Color? glassFillStrong,
    Color? glassBorder,
    Color? glassHighlight,
    List<BoxShadow>? cardShadow,
  }) {
    return AppTokens(
      isDark: isDark ?? this.isDark,
      bg: bg ?? this.bg,
      bgElevated: bgElevated ?? this.bgElevated,
      card: card ?? this.card,
      cardAlt: cardAlt ?? this.cardAlt,
      border: border ?? this.border,
      borderSoft: borderSoft ?? this.borderSoft,
      text: text ?? this.text,
      textMuted: textMuted ?? this.textMuted,
      textDim: textDim ?? this.textDim,
      nav: nav ?? this.nav,
      navBorder: navBorder ?? this.navBorder,
      chip: chip ?? this.chip,
      sheet: sheet ?? this.sheet,
      glassFill: glassFill ?? this.glassFill,
      glassFillStrong: glassFillStrong ?? this.glassFillStrong,
      glassBorder: glassBorder ?? this.glassBorder,
      glassHighlight: glassHighlight ?? this.glassHighlight,
      cardShadow: cardShadow ?? this.cardShadow,
    );
  }

  @override
  AppTokens lerp(ThemeExtension<AppTokens>? other, double t) {
    if (other is! AppTokens) return this;
    return AppTokens(
      isDark: t < 0.5 ? isDark : other.isDark,
      bg: Color.lerp(bg, other.bg, t)!,
      bgElevated: Color.lerp(bgElevated, other.bgElevated, t)!,
      card: Color.lerp(card, other.card, t)!,
      cardAlt: Color.lerp(cardAlt, other.cardAlt, t)!,
      border: Color.lerp(border, other.border, t)!,
      borderSoft: Color.lerp(borderSoft, other.borderSoft, t)!,
      text: Color.lerp(text, other.text, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      textDim: Color.lerp(textDim, other.textDim, t)!,
      nav: Color.lerp(nav, other.nav, t)!,
      navBorder: Color.lerp(navBorder, other.navBorder, t)!,
      chip: Color.lerp(chip, other.chip, t)!,
      sheet: Color.lerp(sheet, other.sheet, t)!,
      glassFill: Color.lerp(glassFill, other.glassFill, t)!,
      glassFillStrong: Color.lerp(glassFillStrong, other.glassFillStrong, t)!,
      glassBorder: Color.lerp(glassBorder, other.glassBorder, t)!,
      glassHighlight: Color.lerp(glassHighlight, other.glassHighlight, t)!,
      cardShadow: t < 0.5 ? cardShadow : other.cardShadow,
    );
  }

  static AppTokens of(BuildContext context) => Theme.of(context).extension<AppTokens>() ?? dark;
}

class AppColors {
  static const brand = Color(0xFFE07A45); // Lighter burnt orange
  static const brandGlow = Color(0xFFF09A6A);
  static const brandSoft = Color(0xFFF7D7C2);
  static const mint = Color(0xFFE07A45); // legacy alias -> brand
  static const mintDeep = Color(0xFFC9652E);
  static const blue = Color(0xFF4C8DFF);
  static const green = Color(0xFF43C77A);
  static const orange = Color(0xFFF09A6A);
  static const purple = Color(0xFF9A7BFF);
  static const rose = Color(0xFFE05A5A);
  static const teal = Color(0xFF2EC4B6);
  static const crimson = Color(0xFFDC4A5A);
  static const weightMint = Color(0xFF4DD6A3);
  static const coral = Color(0xFFE06A5A);
  static const gold = Color(0xFFE7C66A);
  static const cyan = Color(0xFF33C9D6);
}

class AppTheme {
  static ThemeData dark() => _build(Brightness.dark, AppTokens.dark);
  static ThemeData light() => _build(Brightness.light, AppTokens.light);

  static ThemeData _build(Brightness brightness, AppTokens t) {
    final base = ThemeData(useMaterial3: true, brightness: brightness);
    final text = GoogleFonts.outfitTextTheme(base.textTheme).apply(bodyColor: t.text, displayColor: t.text);
    return base.copyWith(
      scaffoldBackgroundColor: t.bg,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.brand,
        brightness: brightness,
        primary: AppColors.brand,
        secondary: AppColors.brandGlow,
        surface: t.card,
        onSurface: t.text,
        outline: t.border,
      ),
      textTheme: text,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: GoogleFonts.playfairDisplay(fontSize: 30, fontWeight: FontWeight.w700, color: t.text),
        iconTheme: IconThemeData(color: t.text),
      ),
      dividerColor: t.border,
      cardColor: t.card,
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: t.sheet.withValues(alpha: t.isDark ? 0.92 : 0.96),
        modalBackgroundColor: t.sheet.withValues(alpha: t.isDark ? 0.92 : 0.96),
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((s) => Colors.white),
        trackColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? AppColors.brand : (t.isDark ? const Color(0xFF3A3431) : const Color(0xFFD8CCC3))),
        trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: AppColors.brand,
        inactiveTrackColor: AppColors.brand.withValues(alpha: 0.2),
        thumbColor: AppColors.brand,
        overlayColor: AppColors.brand.withValues(alpha: 0.12),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(color: AppColors.brand),
      extensions: <ThemeExtension<dynamic>>[t],
    );
  }

  static TextStyle serif({double fontSize = 28, FontWeight fontWeight = FontWeight.w700, Color? color, double? height, double? letterSpacing}) {
    return GoogleFonts.playfairDisplay(fontSize: fontSize, fontWeight: fontWeight, color: color, height: height, letterSpacing: letterSpacing);
  }

  static TextStyle sans({double fontSize = 14, FontWeight fontWeight = FontWeight.w500, Color? color, double? height, double? letterSpacing}) {
    return GoogleFonts.outfit(fontSize: fontSize, fontWeight: fontWeight, color: color, height: height, letterSpacing: letterSpacing);
  }
}

