import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';

import 'breakpoints.dart';
import 'generated/tokens.g.dart';

/// Semantic brand & status colors exposed as a Flutter [ThemeExtension].
@immutable
class ThamrinSemanticColors extends ThemeExtension<ThamrinSemanticColors> {
  const ThamrinSemanticColors({
    required this.accent,
    required this.onAccent,
    required this.neutral,
    required this.onNeutral,
    required this.info,
    required this.onInfo,
    required this.success,
    required this.onSuccess,
    required this.warning,
    required this.onWarning,
    required this.error,
    required this.onError,
    required this.disabled,
    required this.surfaceSubtle,
    required this.surfaceMuted,
  });

  factory ThamrinSemanticColors.fromPalette(ThamrinPalette palette) {
    return ThamrinSemanticColors(
      accent: palette.accent,
      onAccent: palette.accentContent,
      neutral: palette.neutral,
      onNeutral: palette.neutralContent,
      info: palette.info,
      onInfo: palette.infoContent,
      success: palette.success,
      onSuccess: palette.successContent,
      warning: palette.warning,
      onWarning: palette.warningContent,
      error: palette.error,
      onError: palette.errorContent,
      disabled: palette.disabled,
      surfaceSubtle: palette.base200,
      surfaceMuted: palette.base300,
    );
  }

  final Color accent;
  final Color onAccent;
  final Color neutral;
  final Color onNeutral;
  final Color info;
  final Color onInfo;
  final Color success;
  final Color onSuccess;
  final Color warning;
  final Color onWarning;
  final Color error;
  final Color onError;
  final Color disabled;
  final Color surfaceSubtle;
  final Color surfaceMuted;

  @override
  ThamrinSemanticColors copyWith({
    Color? accent,
    Color? onAccent,
    Color? neutral,
    Color? onNeutral,
    Color? info,
    Color? onInfo,
    Color? success,
    Color? onSuccess,
    Color? warning,
    Color? onWarning,
    Color? error,
    Color? onError,
    Color? disabled,
    Color? surfaceSubtle,
    Color? surfaceMuted,
  }) {
    return ThamrinSemanticColors(
      accent: accent ?? this.accent,
      onAccent: onAccent ?? this.onAccent,
      neutral: neutral ?? this.neutral,
      onNeutral: onNeutral ?? this.onNeutral,
      info: info ?? this.info,
      onInfo: onInfo ?? this.onInfo,
      success: success ?? this.success,
      onSuccess: onSuccess ?? this.onSuccess,
      warning: warning ?? this.warning,
      onWarning: onWarning ?? this.onWarning,
      error: error ?? this.error,
      onError: onError ?? this.onError,
      disabled: disabled ?? this.disabled,
      surfaceSubtle: surfaceSubtle ?? this.surfaceSubtle,
      surfaceMuted: surfaceMuted ?? this.surfaceMuted,
    );
  }

  @override
  ThamrinSemanticColors lerp(
    covariant ThemeExtension<ThamrinSemanticColors>? other,
    double t,
  ) {
    if (other is! ThamrinSemanticColors) {
      return this;
    }
    return ThamrinSemanticColors(
      accent: Color.lerp(accent, other.accent, t) ?? accent,
      onAccent: Color.lerp(onAccent, other.onAccent, t) ?? onAccent,
      neutral: Color.lerp(neutral, other.neutral, t) ?? neutral,
      onNeutral: Color.lerp(onNeutral, other.onNeutral, t) ?? onNeutral,
      info: Color.lerp(info, other.info, t) ?? info,
      onInfo: Color.lerp(onInfo, other.onInfo, t) ?? onInfo,
      success: Color.lerp(success, other.success, t) ?? success,
      onSuccess: Color.lerp(onSuccess, other.onSuccess, t) ?? onSuccess,
      warning: Color.lerp(warning, other.warning, t) ?? warning,
      onWarning: Color.lerp(onWarning, other.onWarning, t) ?? onWarning,
      error: Color.lerp(error, other.error, t) ?? error,
      onError: Color.lerp(onError, other.onError, t) ?? onError,
      disabled: Color.lerp(disabled, other.disabled, t) ?? disabled,
      surfaceSubtle:
          Color.lerp(surfaceSubtle, other.surfaceSubtle, t) ?? surfaceSubtle,
      surfaceMuted:
          Color.lerp(surfaceMuted, other.surfaceMuted, t) ?? surfaceMuted,
    );
  }
}

/// Optional brand gradient tokens exposed as a Flutter [ThemeExtension].
@immutable
class ThamrinGradients extends ThemeExtension<ThamrinGradients> {
  const ThamrinGradients({this.brand});

  factory ThamrinGradients.fromPalette(ThamrinPalette palette) {
    return ThamrinGradients(brand: palette.brandGradient);
  }

  final LinearGradient? brand;

  @override
  ThamrinGradients copyWith({LinearGradient? brand, bool clearBrand = false}) {
    return ThamrinGradients(brand: clearBrand ? null : (brand ?? this.brand));
  }

  @override
  ThamrinGradients lerp(
    covariant ThemeExtension<ThamrinGradients>? other,
    double t,
  ) {
    if (other is! ThamrinGradients) {
      return this;
    }
    return ThamrinGradients(brand: LinearGradient.lerp(brand, other.brand, t));
  }
}

/// 4px-based semantic spacing scale exposed as a Flutter [ThemeExtension].
@immutable
class ThamrinSpacing extends ThemeExtension<ThamrinSpacing> {
  const ThamrinSpacing({
    required this.xs,
    required this.sm,
    required this.md,
    required this.lg,
    required this.xl,
    required this.xxl,
  });

  const ThamrinSpacing.standard()
    : xs = ThamrinTokens.spaceXs,
      sm = ThamrinTokens.spaceSm,
      md = ThamrinTokens.spaceMd,
      lg = ThamrinTokens.spaceLg,
      xl = ThamrinTokens.spaceXl,
      xxl = ThamrinTokens.spaceXxl;

  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double xl;
  final double xxl;

  @override
  ThamrinSpacing copyWith({
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? xl,
    double? xxl,
  }) {
    return ThamrinSpacing(
      xs: xs ?? this.xs,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      xl: xl ?? this.xl,
      xxl: xxl ?? this.xxl,
    );
  }

  @override
  ThamrinSpacing lerp(
    covariant ThemeExtension<ThamrinSpacing>? other,
    double t,
  ) {
    if (other is! ThamrinSpacing) {
      return this;
    }
    return ThamrinSpacing(
      xs: lerpDouble(xs, other.xs, t) ?? xs,
      sm: lerpDouble(sm, other.sm, t) ?? sm,
      md: lerpDouble(md, other.md, t) ?? md,
      lg: lerpDouble(lg, other.lg, t) ?? lg,
      xl: lerpDouble(xl, other.xl, t) ?? xl,
      xxl: lerpDouble(xxl, other.xxl, t) ?? xxl,
    );
  }
}

/// Border radius scale exposed as a Flutter [ThemeExtension].
@immutable
class ThamrinRadius extends ThemeExtension<ThamrinRadius> {
  const ThamrinRadius({
    required this.selector,
    required this.field,
    required this.box,
    required this.sm,
    required this.md,
    required this.lg,
    required this.full,
  });

  const ThamrinRadius.standard()
    : selector = ThamrinTokens.radiusSelector,
      field = ThamrinTokens.radiusField,
      box = ThamrinTokens.radiusBox,
      sm = ThamrinTokens.radiusSm,
      md = ThamrinTokens.radiusMd,
      lg = ThamrinTokens.radiusLg,
      full = ThamrinTokens.radiusFull;

  final double selector;
  final double field;
  final double box;
  final double sm;
  final double md;
  final double lg;
  final double full;

  BorderRadius get selectorBorderRadius => BorderRadius.circular(selector);
  BorderRadius get fieldBorderRadius => BorderRadius.circular(field);
  BorderRadius get boxBorderRadius => BorderRadius.circular(box);

  @override
  ThamrinRadius copyWith({
    double? selector,
    double? field,
    double? box,
    double? sm,
    double? md,
    double? lg,
    double? full,
  }) {
    return ThamrinRadius(
      selector: selector ?? this.selector,
      field: field ?? this.field,
      box: box ?? this.box,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      full: full ?? this.full,
    );
  }

  @override
  ThamrinRadius lerp(covariant ThemeExtension<ThamrinRadius>? other, double t) {
    if (other is! ThamrinRadius) {
      return this;
    }
    return ThamrinRadius(
      selector: lerpDouble(selector, other.selector, t) ?? selector,
      field: lerpDouble(field, other.field, t) ?? field,
      box: lerpDouble(box, other.box, t) ?? box,
      sm: lerpDouble(sm, other.sm, t) ?? sm,
      md: lerpDouble(md, other.md, t) ?? md,
      lg: lerpDouble(lg, other.lg, t) ?? lg,
      full: lerpDouble(full, other.full, t) ?? full,
    );
  }
}

/// Convenience [BuildContext] getters for Thamrin theme extensions and breakpoints.
extension ThamrinThemeContext on BuildContext {
  ThamrinSemanticColors get thamrinColors =>
      Theme.of(this).extension<ThamrinSemanticColors>() ??
      ThamrinSemanticColors.fromPalette(ThamrinTokens.thamrin);

  ThamrinSpacing get thamrinSpacing =>
      Theme.of(this).extension<ThamrinSpacing>() ??
      const ThamrinSpacing.standard();

  ThamrinRadius get thamrinRadius =>
      Theme.of(this).extension<ThamrinRadius>() ??
      const ThamrinRadius.standard();

  ThamrinWindowSizeClass get thamrinWindowSizeClass =>
      ThamrinBreakpoints.of(this);

  ThamrinGradients get thamrinGradients =>
      Theme.of(this).extension<ThamrinGradients>() ?? const ThamrinGradients();
}
