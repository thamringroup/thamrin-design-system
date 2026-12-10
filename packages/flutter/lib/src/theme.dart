import 'package:material_ui/material_ui.dart';

import 'generated/tokens.g.dart';
import 'theme_extensions.dart';

/// Factory for Thamrin Group Material 3 [ThemeData] configurations.
abstract final class ThamrinTheme {
  /// Builds the idiomatic Material 3 [ThemeData] for [brand] using its native brightness.
  static ThemeData fromBrand(
    ThamrinBrand brand, {
    PageTransitionsTheme? pageTransitionsTheme,
    String? fontFamily,
  }) {
    final palette = ThamrinTokens.paletteFor(brand);
    return palette.isDark
        ? dark(
            brand: brand,
            pageTransitionsTheme: pageTransitionsTheme,
            fontFamily: fontFamily,
          )
        : light(
            brand: brand,
            pageTransitionsTheme: pageTransitionsTheme,
            fontFamily: fontFamily,
          );
  }

  /// Builds a light Material 3 [ThemeData] for [brand].
  static ThemeData light({
    ThamrinBrand brand = ThamrinBrand.thamrin,
    PageTransitionsTheme? pageTransitionsTheme,
    String? fontFamily,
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
            disabled: raw.disabled,
            fontFamily: raw.fontFamily,
            fontFamilyFallback: raw.fontFamilyFallback,
            brandGradient: raw.brandGradient,
          )
        : raw;

    final seedScheme = ColorScheme.fromSeed(
      seedColor: palette.primary,
      brightness: Brightness.light,
    );
    final colorScheme = _applyPalette(seedScheme, palette).copyWith(
      // base-300 hairlines for cards/dialogs; outline stays the strong field border.
      outlineVariant: palette.base300,
    );

    return _buildThemeData(
      colorScheme: colorScheme,
      palette: palette,
      brightness: Brightness.light,
      pageTransitionsTheme: pageTransitionsTheme,
      fontFamily: fontFamily,
    );
  }

  /// Builds a dark Material 3 [ThemeData] for [brand].
  static ThemeData dark({
    ThamrinBrand brand = ThamrinBrand.mypimclub,
    PageTransitionsTheme? pageTransitionsTheme,
    String? fontFamily,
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
            disabled: raw.disabled,
            fontFamily: raw.fontFamily,
            fontFamilyFallback: raw.fontFamilyFallback,
            brandGradient: raw.brandGradient,
          );

    // Keep seeded outlineVariant: dark palettes can have base200 == base300.
    final colorScheme = _applyPalette(seedScheme, palette);

    return _buildThemeData(
      colorScheme: colorScheme,
      palette: palette,
      brightness: Brightness.dark,
      pageTransitionsTheme: pageTransitionsTheme,
      fontFamily: fontFamily,
    );
  }

  /// Text field and outline-button border: base-content mixed into base-100
  /// (80% light, 70% dark), >= 6:1 on every Thamrin surface. Matches the
  /// web `--color-field-border` token.
  static Color fieldBorder(ThamrinPalette palette) {
    return Color.lerp(
      palette.base100,
      palette.baseContent,
      palette.isDark ? 0.7 : 0.8,
    )!;
  }

  static ColorScheme _applyPalette(
    ColorScheme seedScheme,
    ThamrinPalette palette,
  ) {
    return seedScheme.copyWith(
      primary: palette.primary,
      onPrimary: palette.primaryContent,
      secondary: palette.secondary,
      onSecondary: palette.secondaryContent,
      tertiary: palette.accent,
      onTertiary: palette.accentContent,
      surface: palette.base100,
      onSurface: palette.baseContent,
      surfaceContainerLowest: palette.base100,
      surfaceContainerLow: palette.base200,
      surfaceContainer: palette.base300,
      // Dialogs/menus use surfaceContainerHigh; keep them on base-100.
      surfaceContainerHigh: palette.base100,
      surfaceContainerHighest: palette.base300,
      outline: fieldBorder(palette),
      error: palette.error,
      onError: palette.errorContent,
    );
  }

  static ThemeData _buildThemeData({
    required ColorScheme colorScheme,
    required ThamrinPalette palette,
    required Brightness brightness,
    PageTransitionsTheme? pageTransitionsTheme,
    String? fontFamily,
  }) {
    final resolvedFontFamily = fontFamily ?? palette.fontFamily;
    final baseTheme = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      fontFamily: resolvedFontFamily,
      fontFamilyFallback: palette.fontFamilyFallback,
    );

    final selectorShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(ThamrinTokens.radiusSelector),
    );
    OutlineInputBorder inputBorder(Color color, {double width = 1.5}) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(ThamrinTokens.radiusField),
        borderSide: BorderSide(color: color, width: width),
      );
    }

    return baseTheme.copyWith(
      scaffoldBackgroundColor: palette.base100,
      disabledColor: palette.disabled,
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
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: palette.base100,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ThamrinTokens.radiusBox),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: inputBorder(colorScheme.outline),
        enabledBorder: inputBorder(colorScheme.outline),
        focusedBorder: inputBorder(colorScheme.primary, width: 2),
        errorBorder: inputBorder(colorScheme.error),
        focusedErrorBorder: inputBorder(colorScheme.error, width: 2),
        disabledBorder: inputBorder(
          colorScheme.onSurface.withValues(alpha: 0.12),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(shape: selectorShape),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style:
            ElevatedButton.styleFrom(
              backgroundColor: colorScheme.surface,
              foregroundColor: colorScheme.primary,
              shape: selectorShape,
            ).copyWith(
              side: WidgetStateProperty.resolveWith<BorderSide>(
                (states) => BorderSide(
                  color: states.contains(WidgetState.disabled)
                      ? colorScheme.onSurface.withValues(alpha: 0.12)
                      : colorScheme.outline,
                ),
              ),
            ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(shape: selectorShape),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colorScheme.primary,
          shape: selectorShape,
        ),
      ),
      // Shape only so IconButton variants keep their Material 3 color roles.
      iconButtonTheme: const IconButtonThemeData(
        style: ButtonStyle(
          shape: WidgetStatePropertyAll<OutlinedBorder>(CircleBorder()),
        ),
      ),
      extensions: <ThemeExtension<dynamic>>[
        ThamrinSemanticColors.fromPalette(palette),
        const ThamrinSpacing.standard(),
        const ThamrinRadius.standard(),
        ThamrinGradients.fromPalette(palette),
      ],
    );
  }
}
