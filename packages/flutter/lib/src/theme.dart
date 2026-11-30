import 'package:material_ui/material_ui.dart';

import 'generated/tokens.g.dart';
import 'theme_extensions.dart';

/// Factory for Thamrin Group Material 3 [ThemeData] configurations.
abstract final class ThamrinTheme {
  /// Builds the idiomatic Material 3 [ThemeData] for [brand] using its native brightness.
  static ThemeData fromBrand(
    ThamrinBrand brand, {
    PageTransitionsTheme? pageTransitionsTheme,
  }) {
    final palette = ThamrinTokens.paletteFor(brand);
    return palette.isDark
        ? dark(brand: brand, pageTransitionsTheme: pageTransitionsTheme)
        : light(brand: brand, pageTransitionsTheme: pageTransitionsTheme);
  }

  /// Builds a light Material 3 [ThemeData] for [brand].
  ///
  /// For dark-native brands (such as [ThamrinBrand.mypimclub]), light corporate
  /// neutral surfaces from [ThamrinTokens.thamrin] are preserved while retaining
  /// the brand's primary, secondary, and accent colors.
  static ThemeData light({
    ThamrinBrand brand = ThamrinBrand.thamrin,
    PageTransitionsTheme? pageTransitionsTheme,
  }) {
    final raw = ThamrinTokens.paletteFor(brand);
    final base = ThamrinTokens.thamrin;
    final palette = raw.isDark
        ? ThamrinPalette(
            isDark: false,
            base100: base.base100,
            base200: base.base200,
            base300: base.base300,
            baseContent: base.baseContent,
            primary: raw.primary,
            primaryContent: raw.primaryContent,
            secondary: raw.secondary,
            secondaryContent: raw.secondaryContent,
            accent: raw.accent,
            accentContent: raw.accentContent,
            neutral: base.neutral,
            neutralContent: base.neutralContent,
            info: raw.info,
            infoContent: raw.infoContent,
            success: raw.success,
            successContent: raw.successContent,
            warning: raw.warning,
            warningContent: raw.warningContent,
            error: raw.error,
            errorContent: raw.errorContent,
          )
        : raw;

    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: palette.primary,
          brightness: Brightness.light,
        ).copyWith(
          primary: palette.primary,
          onPrimary: palette.primaryContent,
          secondary: palette.secondary,
          onSecondary: palette.secondaryContent,
          tertiary: palette.accent,
          onTertiary: palette.accentContent,
          surface: palette.base100,
          onSurface: palette.baseContent,
          surfaceContainerLow: palette.base200,
          surfaceContainer: palette.base300,
          error: palette.error,
          onError: palette.errorContent,
          outline: palette.base300,
        );

    return _buildThemeData(
      colorScheme: colorScheme,
      palette: palette,
      brightness: Brightness.light,
      pageTransitionsTheme: pageTransitionsTheme,
    );
  }

  /// Builds a dark Material 3 [ThemeData] for [brand].
  static ThemeData dark({
    ThamrinBrand brand = ThamrinBrand.mypimclub,
    PageTransitionsTheme? pageTransitionsTheme,
  }) {
    final raw = ThamrinTokens.paletteFor(brand);
    final seedScheme = ColorScheme.fromSeed(
      seedColor: raw.primary,
      brightness: Brightness.dark,
    );

    final palette = raw.isDark
        ? raw
        : ThamrinPalette(
            isDark: true,
            base100: seedScheme.surface,
            base200: seedScheme.surfaceContainerLow,
            base300: seedScheme.surfaceContainer,
            baseContent: seedScheme.onSurface,
            primary: raw.primary,
            primaryContent: raw.primaryContent,
            secondary: raw.secondary,
            secondaryContent: raw.secondaryContent,
            accent: raw.accent,
            accentContent: raw.accentContent,
            neutral: raw.neutral,
            neutralContent: raw.neutralContent,
            info: raw.info,
            infoContent: raw.infoContent,
            success: raw.success,
            successContent: raw.successContent,
            warning: raw.warning,
            warningContent: raw.warningContent,
            error: raw.error,
            errorContent: raw.errorContent,
          );

    final colorScheme = seedScheme.copyWith(
      primary: palette.primary,
      onPrimary: palette.primaryContent,
      secondary: palette.secondary,
      onSecondary: palette.secondaryContent,
      tertiary: palette.accent,
      onTertiary: palette.accentContent,
      surface: palette.base100,
      onSurface: palette.baseContent,
      surfaceContainerLow: palette.base200,
      surfaceContainer: palette.base300,
      error: palette.error,
      onError: palette.errorContent,
    );

    return _buildThemeData(
      colorScheme: colorScheme,
      palette: palette,
      brightness: Brightness.dark,
      pageTransitionsTheme: pageTransitionsTheme,
    );
  }

  static ThemeData _buildThemeData({
    required ColorScheme colorScheme,
    required ThamrinPalette palette,
    required Brightness brightness,
    PageTransitionsTheme? pageTransitionsTheme,
  }) {
    final baseTheme = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      fontFamily: ThamrinTokens.fontFamilySans,
      fontFamilyFallback: ThamrinTokens.fontFamilyFallback,
    );

    return baseTheme.copyWith(
      scaffoldBackgroundColor: palette.base100,
      pageTransitionsTheme: pageTransitionsTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: palette.base100,
        foregroundColor: palette.baseContent,
        surfaceTintColor: Colors.transparent,
        elevation: ThamrinTokens.elevationNone,
      ),
      cardTheme: CardThemeData(
        color: palette.base100,
        elevation: ThamrinTokens.elevationNone,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ThamrinTokens.radiusBox),
          side: BorderSide(color: palette.base300),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ThamrinTokens.radiusField),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ThamrinTokens.radiusField),
          borderSide: BorderSide(color: palette.base300),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(ThamrinTokens.radiusSelector),
          ),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(ThamrinTokens.radiusSelector),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(ThamrinTokens.radiusSelector),
          ),
        ),
      ),
      extensions: <ThemeExtension<dynamic>>[
        ThamrinSemanticColors.fromPalette(palette),
        const ThamrinSpacing.standard(),
        const ThamrinRadius.standard(),
      ],
    );
  }
}
