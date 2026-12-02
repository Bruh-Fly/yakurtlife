import 'package:flutter/material.dart';

@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.background,
    required this.surface,
    required this.surfaceRaised,
    required this.brand,
    required this.brandSoft,
    required this.textPrimary,
    required this.textSecondary,
    required this.outline,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.success,
    required this.error,
    required this.onBrand,
    required this.streak,
    required this.streakAccent,
    required this.streakSurfaceStart,
    required this.streakSurfaceEnd,
    required this.streakInk,
    required this.diamond,
    required this.diamondSoft,
    required this.diamondBorder,
    required this.onDiamond,
    required this.scrim,
    required this.cameraBackground,
    required this.cameraOnDark,
    required this.categoryWarm,
    required this.categoryCoral,
    required this.categoryGreen,
    required this.categoryBlue,
    required this.categoryPurple,
    required this.categoryNeutral,
    required this.shareGradientStart,
    required this.shareGradientMid,
    required this.shareGradientEnd,
    required this.shareBanner,
    required this.shareOnBanner,
    required this.shareOnBannerMuted,
    required this.shareAccent,
  });

  final Color background;
  final Color surface;
  final Color surfaceRaised;
  final Color brand;
  final Color brandSoft;
  final Color textPrimary;
  final Color textSecondary;
  final Color outline;
  final Color protein;
  final Color carbs;
  final Color fat;
  final Color success;
  final Color error;
  final Color onBrand;
  final Color streak;
  final Color streakAccent;
  final Color streakSurfaceStart;
  final Color streakSurfaceEnd;
  final Color streakInk;
  final Color diamond;
  final Color diamondSoft;
  final Color diamondBorder;
  final Color onDiamond;
  final Color scrim;
  final Color cameraBackground;
  final Color cameraOnDark;
  final Color categoryWarm;
  final Color categoryCoral;
  final Color categoryGreen;
  final Color categoryBlue;
  final Color categoryPurple;
  final Color categoryNeutral;
  final Color shareGradientStart;
  final Color shareGradientMid;
  final Color shareGradientEnd;
  final Color shareBanner;
  final Color shareOnBanner;
  final Color shareOnBannerMuted;
  final Color shareAccent;

  @override
  AppPalette copyWith({
    Color? background,
    Color? surface,
    Color? surfaceRaised,
    Color? brand,
    Color? brandSoft,
    Color? textPrimary,
    Color? textSecondary,
    Color? outline,
    Color? protein,
    Color? carbs,
    Color? fat,
    Color? success,
    Color? error,
    Color? onBrand,
    Color? streak,
    Color? streakAccent,
    Color? streakSurfaceStart,
    Color? streakSurfaceEnd,
    Color? streakInk,
    Color? diamond,
    Color? diamondSoft,
    Color? diamondBorder,
    Color? onDiamond,
    Color? scrim,
    Color? cameraBackground,
    Color? cameraOnDark,
    Color? categoryWarm,
    Color? categoryCoral,
    Color? categoryGreen,
    Color? categoryBlue,
    Color? categoryPurple,
    Color? categoryNeutral,
    Color? shareGradientStart,
    Color? shareGradientMid,
    Color? shareGradientEnd,
    Color? shareBanner,
    Color? shareOnBanner,
    Color? shareOnBannerMuted,
    Color? shareAccent,
  }) =>
      AppPalette(
        background: background ?? this.background,
        surface: surface ?? this.surface,
        surfaceRaised: surfaceRaised ?? this.surfaceRaised,
        brand: brand ?? this.brand,
        brandSoft: brandSoft ?? this.brandSoft,
        textPrimary: textPrimary ?? this.textPrimary,
        textSecondary: textSecondary ?? this.textSecondary,
        outline: outline ?? this.outline,
        protein: protein ?? this.protein,
        carbs: carbs ?? this.carbs,
        fat: fat ?? this.fat,
        success: success ?? this.success,
        error: error ?? this.error,
        onBrand: onBrand ?? this.onBrand,
        streak: streak ?? this.streak,
        streakAccent: streakAccent ?? this.streakAccent,
        streakSurfaceStart: streakSurfaceStart ?? this.streakSurfaceStart,
        streakSurfaceEnd: streakSurfaceEnd ?? this.streakSurfaceEnd,
        streakInk: streakInk ?? this.streakInk,
        diamond: diamond ?? this.diamond,
        diamondSoft: diamondSoft ?? this.diamondSoft,
        diamondBorder: diamondBorder ?? this.diamondBorder,
        onDiamond: onDiamond ?? this.onDiamond,
        scrim: scrim ?? this.scrim,
        cameraBackground: cameraBackground ?? this.cameraBackground,
        cameraOnDark: cameraOnDark ?? this.cameraOnDark,
        categoryWarm: categoryWarm ?? this.categoryWarm,
        categoryCoral: categoryCoral ?? this.categoryCoral,
        categoryGreen: categoryGreen ?? this.categoryGreen,
        categoryBlue: categoryBlue ?? this.categoryBlue,
        categoryPurple: categoryPurple ?? this.categoryPurple,
        categoryNeutral: categoryNeutral ?? this.categoryNeutral,
        shareGradientStart: shareGradientStart ?? this.shareGradientStart,
        shareGradientMid: shareGradientMid ?? this.shareGradientMid,
        shareGradientEnd: shareGradientEnd ?? this.shareGradientEnd,
        shareBanner: shareBanner ?? this.shareBanner,
        shareOnBanner: shareOnBanner ?? this.shareOnBanner,
        shareOnBannerMuted: shareOnBannerMuted ?? this.shareOnBannerMuted,
        shareAccent: shareAccent ?? this.shareAccent,
      );

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) {
      return this;
    }
    return AppPalette(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceRaised: Color.lerp(surfaceRaised, other.surfaceRaised, t)!,
      brand: Color.lerp(brand, other.brand, t)!,
      brandSoft: Color.lerp(brandSoft, other.brandSoft, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      outline: Color.lerp(outline, other.outline, t)!,
      protein: Color.lerp(protein, other.protein, t)!,
      carbs: Color.lerp(carbs, other.carbs, t)!,
      fat: Color.lerp(fat, other.fat, t)!,
      success: Color.lerp(success, other.success, t)!,
      error: Color.lerp(error, other.error, t)!,
      onBrand: Color.lerp(onBrand, other.onBrand, t)!,
      streak: Color.lerp(streak, other.streak, t)!,
      streakAccent: Color.lerp(streakAccent, other.streakAccent, t)!,
      streakSurfaceStart:
          Color.lerp(streakSurfaceStart, other.streakSurfaceStart, t)!,
      streakSurfaceEnd:
          Color.lerp(streakSurfaceEnd, other.streakSurfaceEnd, t)!,
      streakInk: Color.lerp(streakInk, other.streakInk, t)!,
      diamond: Color.lerp(diamond, other.diamond, t)!,
      diamondSoft: Color.lerp(diamondSoft, other.diamondSoft, t)!,
      diamondBorder: Color.lerp(diamondBorder, other.diamondBorder, t)!,
      onDiamond: Color.lerp(onDiamond, other.onDiamond, t)!,
      scrim: Color.lerp(scrim, other.scrim, t)!,
      cameraBackground:
          Color.lerp(cameraBackground, other.cameraBackground, t)!,
      cameraOnDark: Color.lerp(cameraOnDark, other.cameraOnDark, t)!,
      categoryWarm: Color.lerp(categoryWarm, other.categoryWarm, t)!,
      categoryCoral: Color.lerp(categoryCoral, other.categoryCoral, t)!,
      categoryGreen: Color.lerp(categoryGreen, other.categoryGreen, t)!,
      categoryBlue: Color.lerp(categoryBlue, other.categoryBlue, t)!,
      categoryPurple: Color.lerp(categoryPurple, other.categoryPurple, t)!,
      categoryNeutral: Color.lerp(categoryNeutral, other.categoryNeutral, t)!,
      shareGradientStart:
          Color.lerp(shareGradientStart, other.shareGradientStart, t)!,
      shareGradientMid:
          Color.lerp(shareGradientMid, other.shareGradientMid, t)!,
      shareGradientEnd:
          Color.lerp(shareGradientEnd, other.shareGradientEnd, t)!,
      shareBanner: Color.lerp(shareBanner, other.shareBanner, t)!,
      shareOnBanner: Color.lerp(shareOnBanner, other.shareOnBanner, t)!,
      shareOnBannerMuted:
          Color.lerp(shareOnBannerMuted, other.shareOnBannerMuted, t)!,
      shareAccent: Color.lerp(shareAccent, other.shareAccent, t)!,
    );
  }
}

extension AppThemeContext on BuildContext {
  AppPalette get palette => Theme.of(this).extension<AppPalette>()!;
}

abstract final class AppSpace {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
}

abstract final class AppRadius {
  static const double sm = 12;
  static const double md = 18;
  static const double lg = 26;
  static const double pill = 999;
}

class AppTheme {
  AppTheme._();

  static const lightPalette = AppPalette(
    background: Color(0xFFF7F7FB),
    surface: Color(0xFFFFFFFF),
    surfaceRaised: Color(0xFFF0F3F4),
    brand: Color(0xFF00A987),
    brandSoft: Color(0xFFE2FBF5),
    textPrimary: Color(0xFF101214),
    textSecondary: Color(0xFF5D666B),
    outline: Color(0xFFDDE2E3),
    protein: Color(0xFF5778B8),
    carbs: Color(0xFFC38A28),
    fat: Color(0xFFC96F65),
    success: Color(0xFF00A987),
    error: Color(0xFFBA4F49),
    onBrand: Color(0xFFFFFFFF),
    streak: Color(0xFFEC782C),
    streakAccent: Color(0xFFFF9A34),
    streakSurfaceStart: Color(0xFFFFF0D8),
    streakSurfaceEnd: Color(0xFFFFE3C5),
    streakInk: Color(0xFF69432F),
    diamond: Color(0xFF1684E8),
    diamondSoft: Color(0xFFE1F1FF),
    diamondBorder: Color(0xFF8CC5F1),
    onDiamond: Color(0xFFFFFFFF),
    scrim: Color(0xFF000000),
    cameraBackground: Color(0xFF0B100F),
    cameraOnDark: Color(0xFFFFFFFF),
    categoryWarm: Color(0xFFE59A22),
    categoryCoral: Color(0xFFEF6C5B),
    categoryGreen: Color(0xFF42A879),
    categoryBlue: Color(0xFF4B9DC7),
    categoryPurple: Color(0xFF9270C9),
    categoryNeutral: Color(0xFF68858B),
    shareGradientStart: Color(0xFFE3FFF7),
    shareGradientMid: Color(0xFFF8F7FF),
    shareGradientEnd: Color(0xFFE6F6EE),
    shareBanner: Color(0xFF123D32),
    shareOnBanner: Color(0xFFFFFFFF),
    shareOnBannerMuted: Color(0xFFC7E5DC),
    shareAccent: Color(0xFF138E72),
  );

  static const darkPalette = AppPalette(
    background: Color(0xFF0E1312),
    surface: Color(0xFF161D1B),
    surfaceRaised: Color(0xFF202A27),
    brand: Color(0xFF2DD4AE),
    brandSoft: Color(0xFF12362E),
    textPrimary: Color(0xFFF0F5F3),
    textSecondary: Color(0xFFA0B0AB),
    outline: Color(0xFF2D3A36),
    protein: Color(0xFF88A9E6),
    carbs: Color(0xFFE7B65B),
    fat: Color(0xFFE68E84),
    success: Color(0xFF2DD4AE),
    error: Color(0xFFF08A82),
    onBrand: Color(0xFF06231C),
    streak: Color(0xFFFFA54D),
    streakAccent: Color(0xFFFFB55E),
    streakSurfaceStart: Color(0xFF2E2216),
    streakSurfaceEnd: Color(0xFF3A2818),
    streakInk: Color(0xFFF7D9BE),
    diamond: Color(0xFF63B3FF),
    diamondSoft: Color(0xFF162C42),
    diamondBorder: Color(0xFF2F5E8C),
    onDiamond: Color(0xFF071E33),
    scrim: Color(0xFF000000),
    cameraBackground: Color(0xFF0B100F),
    cameraOnDark: Color(0xFFFFFFFF),
    categoryWarm: Color(0xFFF2B34B),
    categoryCoral: Color(0xFFF58A7B),
    categoryGreen: Color(0xFF59C996),
    categoryBlue: Color(0xFF6BB9E0),
    categoryPurple: Color(0xFFAF90E3),
    categoryNeutral: Color(0xFF91AEB4),
    shareGradientStart: Color(0xFF0F2620),
    shareGradientMid: Color(0xFF141B19),
    shareGradientEnd: Color(0xFF10241E),
    shareBanner: Color(0xFF0A2E25),
    shareOnBanner: Color(0xFFF0F5F3),
    shareOnBannerMuted: Color(0xFFAAD6CA),
    shareAccent: Color(0xFF2DD4AE),
  );

  static ThemeData get light => _build(Brightness.light, lightPalette);
  static ThemeData get dark => _build(Brightness.dark, darkPalette);

  static ThemeData _build(Brightness brightness, AppPalette p) {
    final scheme = ColorScheme(
      brightness: brightness,
      primary: p.brand,
      onPrimary: p.onBrand,
      secondary: p.protein,
      onSecondary: p.onBrand,
      error: p.error,
      onError: p.onBrand,
      surface: p.surface,
      onSurface: p.textPrimary,
      surfaceContainerHighest: p.surfaceRaised,
      outline: p.outline,
      scrim: p.scrim,
    );
    final base = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: p.background,
      fontFamily: 'Inter',
      extensions: [p],
      iconTheme: IconThemeData(color: p.brand, size: 24),
    );
    final text = base.textTheme;
    return base.copyWith(
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: p.brand,
          backgroundColor: p.brandSoft,
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
      textTheme: text.copyWith(
        headlineLarge: text.headlineLarge
            ?.copyWith(fontWeight: FontWeight.w700, letterSpacing: -1.2),
        headlineMedium: text.headlineMedium
            ?.copyWith(fontWeight: FontWeight.w700, letterSpacing: -0.7),
        titleLarge: text.titleLarge
            ?.copyWith(fontWeight: FontWeight.w800, letterSpacing: -0.25),
        titleMedium: text.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        bodyMedium: text.bodyMedium?.copyWith(height: 1.4),
        bodySmall: text.bodySmall?.copyWith(height: 1.35),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: p.background,
        foregroundColor: p.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: p.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: p.brand,
          foregroundColor: p.onBrand,
          elevation: 0,
          minimumSize: const Size(48, 54),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: p.brand,
          foregroundColor: p.onBrand,
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: p.brand,
          minimumSize: const Size(48, 48),
          side: BorderSide(color: p.outline),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: p.brand,
          minimumSize: const Size(48, 48),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: p.surfaceRaised,
        hintStyle: TextStyle(color: p.textSecondary),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: p.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          borderSide: BorderSide(color: p.brand, width: 1.5),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: p.surfaceRaised,
        contentTextStyle: TextStyle(color: p.textPrimary),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        behavior: SnackBarBehavior.floating,
      ),
      bottomAppBarTheme: BottomAppBarThemeData(color: p.surface, elevation: 0),
      dividerTheme: DividerThemeData(color: p.outline, thickness: 1, space: 1),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.windows: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.linux: FadeForwardsPageTransitionsBuilder(),
        },
      ),
    );
  }
}
