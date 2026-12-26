import 'package:material_ui/material_ui.dart';

/// Semantic colors. The raw brand constants are brightness-agnostic;
/// anything drawn as text or an icon MUST go through [AppColors.correct],
/// [AppColors.wrong] or [AppColors.warning], which return a shade that
/// meets WCAG AA (>= 4.5:1) against the current theme's surfaces.
class AppColors {
  static const Color seed = Color(0xFF0284C7); // sky
  static const Color ocean = Color(0xFF075985);
  static const Color deepOcean = Color(0xFF0C4A6E);
  static const Color sky = Color(0xFF38BDF8);
  static const Color paleSky = Color(0xFFE0F2FE);
  static const Color brick = Color(0xFFC2410C); // light brick red accent
  static const Color paleBrick = Color(0xFFFFEDD5);

  // Light-theme shades: AA on surface (#F7F9FE) and cards.
  static const Color _correctLight = Color(0xFF1B7340); // 5.6:1 / 5.0:1
  static const Color _wrongLight = Color(0xFFB3261E); //   6.2:1 / 5.6:1
  static const Color _warningLight = Color(0xFF7A4E00); // 6.8:1 / 6.1:1

  // Dark-theme shades: AA on dark surface and cards.
  static const Color _correctDark = Color(0xFF7BD89B); // 10.7:1
  static const Color _wrongDark = Color(0xFFF2B8B5); //   10.8:1
  static const Color _warningDark = Color(0xFFF2C66D); // 11.5:1

  static bool _isLight(BuildContext context) =>
      Theme.of(context).brightness == Brightness.light;

  static Color correct(BuildContext context) =>
      _isLight(context) ? _correctLight : _correctDark;
  static Color wrong(BuildContext context) =>
      _isLight(context) ? _wrongLight : _wrongDark;
  static Color warning(BuildContext context) =>
      _isLight(context) ? _warningLight : _warningDark;

  /// Translucent fill behind a correct/wrong choice tile. Alpha only,
  /// drawn under regular onSurface text, so it carries no contrast duty.
  static Color correctFill(BuildContext context) =>
      correct(context).withValues(alpha: 0.12);
  static Color wrongFill(BuildContext context) =>
      wrong(context).withValues(alpha: 0.12);
}

class AppTheme {
  static ThemeData build(Brightness brightness) {
    final base = ColorScheme.fromSeed(
      seedColor: AppColors.seed,
      secondary: AppColors.brick,
      brightness: brightness,
    );
    final scheme = brightness == Brightness.light
        ? base.copyWith(
            primary: AppColors.ocean,
            onPrimary: Colors.white,
            secondary: AppColors.brick,
            onSecondary: Colors.white,
            tertiary: AppColors.sky,
            surface: const Color(0xFFF7FCFF),
            surfaceContainerLow: Colors.white,
            surfaceContainerHighest: AppColors.paleSky,
            primaryContainer: AppColors.paleSky,
            onPrimaryContainer: AppColors.deepOcean,
            secondaryContainer: AppColors.paleBrick,
            onSecondaryContainer: const Color(0xFF7C2D12),
          )
        : base.copyWith(
            primary: AppColors.sky,
            secondary: const Color(0xFFFDBA74),
            surface: const Color(0xFF082F49),
            surfaceContainerLow: const Color(0xFF0C4A6E),
            surfaceContainerHighest: const Color(0xFF155E75),
          );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      // Name the family the app already draws with. With no fontFamily at all
      // the widget tree has no family to resolve, so the Flutter test binding
      // falls back to Ahem: every glyph a solid block, and the store captures
      // were composed with bars where the labels should be. Roboto is Android's
      // own default and iOS falls back to the system face, so the device is
      // unchanged; the harness already loads Roboto, so captures now render.
      fontFamily: 'Roboto',
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: scheme.surfaceContainerLow,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(28),
            topRight: Radius.circular(12),
            bottomLeft: Radius.circular(12),
            bottomRight: Radius.circular(28),
          ),
        ),
      ),
      appBarTheme: AppBarTheme(
        centerTitle: false,
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: scheme.surfaceContainerLow,
        indicatorColor: scheme.primaryContainer,
        height: 62,
        labelTextStyle: WidgetStateProperty.all(
          const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
        ),
      ),
      scaffoldBackgroundColor: scheme.surface,
      // Large, bold, easy-to-read text (owner rule: simple step-by-step
      // UX with big fonts, in English, Arabic and Turkish alike).
      textTheme: const TextTheme(
        headlineSmall: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        titleMedium: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        titleSmall: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        bodyLarge: TextStyle(fontSize: 17, height: 1.45),
        bodyMedium: TextStyle(fontSize: 16, height: 1.4),
        labelLarge: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, 52),
          textStyle:
              const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(999)),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}
