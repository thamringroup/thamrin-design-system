import 'package:material_ui/material_ui.dart';

import '../generated/tokens.g.dart';
import '../theme_extensions.dart';

/// Semantic tone variants for [ThamrinBadge].
enum ThamrinBadgeVariant { neutral, info, success, warning, error }

/// Size presets for [ThamrinBadge].
enum ThamrinBadgeSize { sm, md }

/// Semantic status chip/badge backed by [ThamrinSemanticColors] and selector radius tokens.
class ThamrinBadge extends StatelessWidget {
  const ThamrinBadge({
    required this.label,
    this.variant = ThamrinBadgeVariant.neutral,
    this.size = ThamrinBadgeSize.md,
    this.outlined = false,
    this.leadingIcon,
    super.key,
  });

  final String label;
  final ThamrinBadgeVariant variant;
  final ThamrinBadgeSize size;
  final bool outlined;
  final IconData? leadingIcon;

  @override
  Widget build(BuildContext context) {
    final colors = context.thamrinColors;
    final spacing = context.thamrinSpacing;
    final radius = context.thamrinRadius;

    final (Color bgColor, Color fgColor) = switch (variant) {
      ThamrinBadgeVariant.neutral => (colors.neutral, colors.onNeutral),
      ThamrinBadgeVariant.info => (colors.info, colors.onInfo),
      ThamrinBadgeVariant.success => (colors.success, colors.onSuccess),
      ThamrinBadgeVariant.warning => (colors.warning, colors.onWarning),
      ThamrinBadgeVariant.error => (colors.error, colors.onError),
    };

    final (
      EdgeInsetsGeometry padding,
      double fontSize,
      double iconSize,
    ) = switch (size) {
      ThamrinBadgeSize.sm => (
        EdgeInsets.symmetric(horizontal: spacing.sm, vertical: spacing.xs / 2),
        ThamrinTokens.fontSizeXs,
        12.0,
      ),
      ThamrinBadgeSize.md => (
        EdgeInsets.symmetric(
          horizontal: spacing.sm + spacing.xs,
          vertical: spacing.xs,
        ),
        13.0,
        14.0,
      ),
    };

    final resolvedBg = outlined ? Colors.transparent : bgColor;
    final resolvedFg = outlined ? bgColor : fgColor;

    return Semantics(
      label: label,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: resolvedBg,
          borderRadius: radius.selectorBorderRadius,
          border: outlined ? Border.all(color: bgColor) : null,
        ),
        child: Padding(
          padding: padding,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              if (leadingIcon != null) ...<Widget>[
                Icon(leadingIcon, size: iconSize, color: resolvedFg),
                SizedBox(width: spacing.xs),
              ],
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: resolvedFg,
                    fontSize: fontSize,
                    fontWeight: ThamrinTokens.fontWeightMedium,
                    height: 1.2,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
