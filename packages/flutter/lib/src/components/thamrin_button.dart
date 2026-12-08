import 'package:material_ui/material_ui.dart';

import '../theme_extensions.dart';

/// Visual emphasis variants for [ThamrinButton].
enum ThamrinButtonVariant { primary, secondary, outline, ghost, destructive }

/// Size presets for [ThamrinButton].
enum ThamrinButtonSize { sm, md, lg }

/// Token-driven Material 3 action button supporting loading and disabled states.
///
/// * Disabled filled variants paint an `onSurface` 12% container with an
///   `onSurface` 70% label, which keeps the label at WCAG >= 4.5:1 against the
///   container for every Thamrin brand in light and dark mode.
/// * Loading keeps the active variant colors (the spinner uses the active
///   foreground) so a loading primary action still reads as primary. Taps,
///   long presses, and keyboard activation are blocked while loading.
class ThamrinButton extends StatelessWidget {
  const ThamrinButton({
    this.label,
    this.child,
    this.onPressed,
    this.variant = ThamrinButtonVariant.primary,
    this.size = ThamrinButtonSize.md,
    this.loading = false,
    this.fullWidth = false,
    this.leadingIcon,
    this.trailingIcon,
    this.semanticLabel,
    super.key,
  }) : assert(
         label != null || child != null,
         'Either label or child must be provided to ThamrinButton.',
       );

  final String? label;
  final Widget? child;
  final VoidCallback? onPressed;
  final ThamrinButtonVariant variant;
  final ThamrinButtonSize size;
  final bool loading;
  final bool fullWidth;
  final Widget? leadingIcon;
  final Widget? trailingIcon;
  final String? semanticLabel;

  /// Alpha of `colorScheme.onSurface` used for disabled filled containers.
  static const double disabledContainerAlpha = 0.12;

  /// Alpha of `colorScheme.onSurface` used for disabled labels, icons, and
  /// outline borders.
  static const double disabledContentAlpha = 0.7;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final colors = context.thamrinColors;
    final disabledContainer = colorScheme.onSurface.withValues(
      alpha: disabledContainerAlpha,
    );
    final disabledContent = colorScheme.onSurface.withValues(
      alpha: disabledContentAlpha,
    );
    final spacing = context.thamrinSpacing;
    final radius = context.thamrinRadius;

    final effectiveOnPressed = loading ? null : onPressed;
    final (
      double minHeight,
      EdgeInsetsGeometry padding,
      double fontSize,
    ) = switch (size) {
      ThamrinButtonSize.sm => (
        36.0,
        EdgeInsets.symmetric(horizontal: spacing.sm + spacing.xs, vertical: 6),
        13.0,
      ),
      ThamrinButtonSize.md => (
        44.0,
        EdgeInsets.symmetric(horizontal: spacing.md, vertical: 10),
        14.0,
      ),
      ThamrinButtonSize.lg => (
        52.0,
        EdgeInsets.symmetric(horizontal: spacing.lg, vertical: 14),
        16.0,
      ),
    };

    final (
      Color activeBg,
      Color activeFg,
      BorderSide? borderSide,
    ) = switch (variant) {
      ThamrinButtonVariant.primary => (
        colorScheme.primary,
        colorScheme.onPrimary,
        null,
      ),
      ThamrinButtonVariant.secondary => (
        colorScheme.secondary,
        colorScheme.onSecondary,
        null,
      ),
      ThamrinButtonVariant.destructive => (colors.error, colors.onError, null),
      ThamrinButtonVariant.outline => (
        Colors.transparent,
        colorScheme.primary,
        BorderSide(color: colorScheme.outline),
      ),
      ThamrinButtonVariant.ghost => (
        Colors.transparent,
        colorScheme.primary,
        null,
      ),
    };

    final isFilled =
        variant == ThamrinButtonVariant.primary ||
        variant == ThamrinButtonVariant.secondary ||
        variant == ThamrinButtonVariant.destructive;

    // While loading, the button is non-interactive (`onPressed: null`) but
    // keeps its active colors instead of the disabled palette.
    bool isDisabled(Set<WidgetState> states) =>
        !loading && states.contains(WidgetState.disabled);

    final baseStyle = ButtonStyle(
      elevation: const WidgetStatePropertyAll<double>(0),
      minimumSize: WidgetStatePropertyAll<Size>(
        Size(fullWidth ? double.infinity : 0, minHeight),
      ),
      padding: WidgetStatePropertyAll<EdgeInsetsGeometry>(padding),
      shape: WidgetStatePropertyAll<OutlinedBorder>(
        RoundedRectangleBorder(borderRadius: radius.selectorBorderRadius),
      ),
      textStyle: WidgetStatePropertyAll<TextStyle>(
        TextStyle(fontSize: fontSize, fontWeight: FontWeight.w600),
      ),
      backgroundColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (isDisabled(states)) {
          return isFilled ? disabledContainer : Colors.transparent;
        }
        return activeBg;
      }),
      foregroundColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (isDisabled(states)) {
          return disabledContent;
        }
        return activeFg;
      }),
      iconColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (isDisabled(states)) {
          return disabledContent;
        }
        return activeFg;
      }),
      side: borderSide == null
          ? null
          : WidgetStateProperty.resolveWith<BorderSide>((states) {
              if (isDisabled(states)) {
                return BorderSide(color: disabledContent);
              }
              return borderSide;
            }),
    );

    final spinnerColor = activeFg;
    final contentChild =
        child ?? Text(label!, overflow: TextOverflow.ellipsis, softWrap: false);

    final buttonContent = Row(
      mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        if (loading) ...<Widget>[
          SizedBox.square(
            dimension: 16,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(spinnerColor),
            ),
          ),
          SizedBox(width: spacing.sm),
        ] else if (leadingIcon != null) ...<Widget>[
          leadingIcon!,
          SizedBox(width: spacing.sm),
        ],
        Flexible(child: contentChild),
        if (!loading && trailingIcon != null) ...<Widget>[
          SizedBox(width: spacing.sm),
          trailingIcon!,
        ],
      ],
    );

    final Widget button = switch (variant) {
      ThamrinButtonVariant.primary ||
      ThamrinButtonVariant.secondary ||
      ThamrinButtonVariant.destructive => FilledButton(
        style: baseStyle,
        onPressed: effectiveOnPressed,
        child: buttonContent,
      ),
      ThamrinButtonVariant.outline => OutlinedButton(
        style: baseStyle,
        onPressed: effectiveOnPressed,
        child: buttonContent,
      ),
      ThamrinButtonVariant.ghost => TextButton(
        style: baseStyle,
        onPressed: effectiveOnPressed,
        child: buttonContent,
      ),
    };

    return Semantics(
      button: true,
      enabled: effectiveOnPressed != null,
      label: semanticLabel ?? label,
      child: button,
    );
  }
}
