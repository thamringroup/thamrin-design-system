// ADR: docs/adr/0001-thamrin-compatibility-bridge.md
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart' as legacy;
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:material_ui/material_ui.dart' as modern;

/// Themes legacy `flutter/material.dart` widgets from the ambient `material_ui` theme.
class ThamrinCompatibilityBridge extends StatelessWidget {
  const ThamrinCompatibilityBridge({
    required this.child,
    this.delegates,
    super.key,
  });

  final Widget child;
  final List<LocalizationsDelegate<dynamic>>? delegates;

  static final Expando<legacy.ThemeData> _cache = Expando<legacy.ThemeData>(
    'ThamrinCompatibilityBridge.legacyThemeOf',
  );

  /// Maps a `material_ui` [modern.ThemeData] to a legacy `flutter/material.dart` `ThemeData`.
  static legacy.ThemeData legacyThemeOf(modern.ThemeData theme) {
    return _cache[theme] ??= _mapTheme(theme);
  }

  @override
  Widget build(BuildContext context) {
    return legacy.Theme(
      data: legacyThemeOf(modern.Theme.of(context)),
      child: Localizations.override(
        context: context,
        delegates:
            delegates ??
            const <LocalizationsDelegate<dynamic>>[
              GlobalCupertinoLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
            ],
        child: child,
      ),
    );
  }

  static legacy.ThemeData _mapTheme(modern.ThemeData theme) {
    final scheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    return legacy.ThemeData(
      useMaterial3: true,
      platform: theme.platform,
      visualDensity: _visualDensity(theme.visualDensity),
      colorScheme: legacy.ColorScheme(
        brightness: scheme.brightness,
        primary: scheme.primary,
        onPrimary: scheme.onPrimary,
        primaryContainer: scheme.primaryContainer,
        onPrimaryContainer: scheme.onPrimaryContainer,
        primaryFixed: scheme.primaryFixed,
        primaryFixedDim: scheme.primaryFixedDim,
        onPrimaryFixed: scheme.onPrimaryFixed,
        onPrimaryFixedVariant: scheme.onPrimaryFixedVariant,
        secondary: scheme.secondary,
        onSecondary: scheme.onSecondary,
        secondaryContainer: scheme.secondaryContainer,
        onSecondaryContainer: scheme.onSecondaryContainer,
        secondaryFixed: scheme.secondaryFixed,
        secondaryFixedDim: scheme.secondaryFixedDim,
        onSecondaryFixed: scheme.onSecondaryFixed,
        onSecondaryFixedVariant: scheme.onSecondaryFixedVariant,
        tertiary: scheme.tertiary,
        onTertiary: scheme.onTertiary,
        tertiaryContainer: scheme.tertiaryContainer,
        onTertiaryContainer: scheme.onTertiaryContainer,
        tertiaryFixed: scheme.tertiaryFixed,
        tertiaryFixedDim: scheme.tertiaryFixedDim,
        onTertiaryFixed: scheme.onTertiaryFixed,
        onTertiaryFixedVariant: scheme.onTertiaryFixedVariant,
        error: scheme.error,
        onError: scheme.onError,
        errorContainer: scheme.errorContainer,
        onErrorContainer: scheme.onErrorContainer,
        surface: scheme.surface,
        onSurface: scheme.onSurface,
        surfaceDim: scheme.surfaceDim,
        surfaceBright: scheme.surfaceBright,
        surfaceContainerLowest: scheme.surfaceContainerLowest,
        surfaceContainerLow: scheme.surfaceContainerLow,
        surfaceContainer: scheme.surfaceContainer,
        surfaceContainerHigh: scheme.surfaceContainerHigh,
        surfaceContainerHighest: scheme.surfaceContainerHighest,
        onSurfaceVariant: scheme.onSurfaceVariant,
        outline: scheme.outline,
        outlineVariant: scheme.outlineVariant,
        shadow: scheme.shadow,
        scrim: scheme.scrim,
        inverseSurface: scheme.inverseSurface,
        onInverseSurface: scheme.onInverseSurface,
        inversePrimary: scheme.inversePrimary,
        surfaceTint: scheme.surfaceTint,
      ),
      textTheme: legacy.TextTheme(
        displayLarge: textTheme.displayLarge,
        displayMedium: textTheme.displayMedium,
        displaySmall: textTheme.displaySmall,
        headlineLarge: textTheme.headlineLarge,
        headlineMedium: textTheme.headlineMedium,
        headlineSmall: textTheme.headlineSmall,
        titleLarge: textTheme.titleLarge,
        titleMedium: textTheme.titleMedium,
        titleSmall: textTheme.titleSmall,
        bodyLarge: textTheme.bodyLarge,
        bodyMedium: textTheme.bodyMedium,
        bodySmall: textTheme.bodySmall,
        labelLarge: textTheme.labelLarge,
        labelMedium: textTheme.labelMedium,
        labelSmall: textTheme.labelSmall,
      ),
      // Preserve identity: material_ui IconButton checks icon color via identical().
      iconTheme: theme.iconTheme,
      scaffoldBackgroundColor: theme.scaffoldBackgroundColor,
      canvasColor: theme.canvasColor,
      cardColor: theme.cardColor,
      dividerColor: theme.dividerColor,
      disabledColor: theme.disabledColor,
      appBarTheme: _appBarTheme(theme.appBarTheme),
      cardTheme: _cardTheme(theme.cardTheme),
      dialogTheme: _dialogTheme(theme.dialogTheme),
      inputDecorationTheme: _inputDecorationTheme(theme.inputDecorationTheme),
      filledButtonTheme: legacy.FilledButtonThemeData(
        style: _buttonStyle(theme.filledButtonTheme.style),
      ),
      elevatedButtonTheme: legacy.ElevatedButtonThemeData(
        style: _buttonStyle(theme.elevatedButtonTheme.style),
      ),
      outlinedButtonTheme: legacy.OutlinedButtonThemeData(
        style: _buttonStyle(theme.outlinedButtonTheme.style),
      ),
      textButtonTheme: legacy.TextButtonThemeData(
        style: _buttonStyle(theme.textButtonTheme.style),
      ),
      iconButtonTheme: legacy.IconButtonThemeData(
        style: _buttonStyle(theme.iconButtonTheme.style),
      ),
    );
  }

  static legacy.VisualDensity? _visualDensity(modern.VisualDensity? density) {
    if (density == null) {
      return null;
    }
    return legacy.VisualDensity(
      horizontal: density.horizontal,
      vertical: density.vertical,
    );
  }

  static legacy.ButtonStyle? _buttonStyle(modern.ButtonStyle? style) {
    if (style == null) {
      return null;
    }
    return legacy.ButtonStyle(
      textStyle: style.textStyle,
      backgroundColor: style.backgroundColor,
      foregroundColor: style.foregroundColor,
      overlayColor: style.overlayColor,
      shadowColor: style.shadowColor,
      surfaceTintColor: style.surfaceTintColor,
      elevation: style.elevation,
      padding: style.padding,
      minimumSize: style.minimumSize,
      fixedSize: style.fixedSize,
      maximumSize: style.maximumSize,
      iconColor: style.iconColor,
      iconSize: style.iconSize,
      iconAlignment: style.iconAlignment == null
          ? null
          : legacy.IconAlignment.values.byName(style.iconAlignment!.name),
      side: style.side,
      shape: style.shape,
      mouseCursor: style.mouseCursor,
      visualDensity: _visualDensity(style.visualDensity),
      tapTargetSize: style.tapTargetSize == null
          ? null
          : legacy.MaterialTapTargetSize.values.byName(
              style.tapTargetSize!.name,
            ),
      animationDuration: style.animationDuration,
      enableFeedback: style.enableFeedback,
      alignment: style.alignment,
      backgroundBuilder: style.backgroundBuilder,
      foregroundBuilder: style.foregroundBuilder,
    );
  }

  static legacy.AppBarThemeData _appBarTheme(modern.AppBarThemeData theme) {
    return legacy.AppBarThemeData(
      backgroundColor: theme.backgroundColor,
      foregroundColor: theme.foregroundColor,
      elevation: theme.elevation,
      scrolledUnderElevation: theme.scrolledUnderElevation,
      shadowColor: theme.shadowColor,
      surfaceTintColor: theme.surfaceTintColor,
      shape: theme.shape,
      iconTheme: theme.iconTheme,
      actionsIconTheme: theme.actionsIconTheme,
      centerTitle: theme.centerTitle,
      titleSpacing: theme.titleSpacing,
      leadingWidth: theme.leadingWidth,
      toolbarHeight: theme.toolbarHeight,
      toolbarTextStyle: theme.toolbarTextStyle,
      titleTextStyle: theme.titleTextStyle,
      systemOverlayStyle: theme.systemOverlayStyle,
      actionsPadding: theme.actionsPadding,
    );
  }

  static legacy.CardThemeData _cardTheme(modern.CardThemeData theme) {
    return legacy.CardThemeData(
      clipBehavior: theme.clipBehavior,
      color: theme.color,
      shadowColor: theme.shadowColor,
      surfaceTintColor: theme.surfaceTintColor,
      elevation: theme.elevation,
      margin: theme.margin,
      shape: theme.shape,
    );
  }

  static legacy.DialogThemeData _dialogTheme(modern.DialogThemeData theme) {
    return legacy.DialogThemeData(
      backgroundColor: theme.backgroundColor,
      elevation: theme.elevation,
      shadowColor: theme.shadowColor,
      surfaceTintColor: theme.surfaceTintColor,
      shape: theme.shape,
      alignment: theme.alignment,
      iconColor: theme.iconColor,
      titleTextStyle: theme.titleTextStyle,
      contentTextStyle: theme.contentTextStyle,
      actionsPadding: theme.actionsPadding,
      barrierColor: theme.barrierColor,
      insetPadding: theme.insetPadding,
      clipBehavior: theme.clipBehavior,
      constraints: theme.constraints,
    );
  }

  static legacy.InputDecorationThemeData _inputDecorationTheme(
    modern.InputDecorationThemeData theme,
  ) {
    return legacy.InputDecorationThemeData(
      labelStyle: theme.labelStyle,
      floatingLabelStyle: theme.floatingLabelStyle,
      helperStyle: theme.helperStyle,
      helperMaxLines: theme.helperMaxLines,
      hintStyle: theme.hintStyle,
      hintFadeDuration: theme.hintFadeDuration,
      hintMaxLines: theme.hintMaxLines,
      errorStyle: theme.errorStyle,
      errorMaxLines: theme.errorMaxLines,
      floatingLabelBehavior: legacy.FloatingLabelBehavior.values.byName(
        theme.floatingLabelBehavior.name,
      ),
      floatingLabelAlignment:
          theme.floatingLabelAlignment == modern.FloatingLabelAlignment.center
          ? legacy.FloatingLabelAlignment.center
          : legacy.FloatingLabelAlignment.start,
      isDense: theme.isDense,
      contentPadding: theme.contentPadding,
      isCollapsed: theme.isCollapsed,
      iconColor: theme.iconColor,
      prefixStyle: theme.prefixStyle,
      prefixIconColor: theme.prefixIconColor,
      prefixIconConstraints: theme.prefixIconConstraints,
      suffixStyle: theme.suffixStyle,
      suffixIconColor: theme.suffixIconColor,
      suffixIconConstraints: theme.suffixIconConstraints,
      counterStyle: theme.counterStyle,
      filled: theme.filled,
      fillColor: theme.fillColor,
      activeIndicatorBorder: theme.activeIndicatorBorder,
      outlineBorder: theme.outlineBorder,
      focusColor: theme.focusColor,
      hoverColor: theme.hoverColor,
      errorBorder: _inputBorder(theme.errorBorder),
      focusedBorder: _inputBorder(theme.focusedBorder),
      focusedErrorBorder: _inputBorder(theme.focusedErrorBorder),
      disabledBorder: _inputBorder(theme.disabledBorder),
      enabledBorder: _inputBorder(theme.enabledBorder),
      border: _inputBorder(theme.border),
      alignLabelWithHint: theme.alignLabelWithHint,
      constraints: theme.constraints,
      visualDensity: _visualDensity(theme.visualDensity),
    );
  }

  static legacy.InputBorder? _inputBorder(modern.InputBorder? border) {
    if (border == null) {
      return null;
    }
    if (border is modern.OutlineInputBorder) {
      return legacy.OutlineInputBorder(
        borderSide: border.borderSide,
        borderRadius: border.borderRadius,
        gapPadding: border.gapPadding,
      );
    }
    if (border is modern.UnderlineInputBorder) {
      return legacy.UnderlineInputBorder(
        borderSide: border.borderSide,
        borderRadius: border.borderRadius,
      );
    }
    if (identical(border, modern.InputBorder.none) ||
        border.borderSide == BorderSide.none) {
      return legacy.InputBorder.none;
    }
    return null;
  }
}
