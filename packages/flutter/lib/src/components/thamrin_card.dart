import 'package:material_ui/material_ui.dart';

import '../generated/tokens.g.dart';
import '../theme_extensions.dart';

/// Elevation levels mapped to [ThamrinTokens] elevation dp values.
enum ThamrinCardElevation { none, sm, md, lg }

/// Token-driven surface container with optional header, subtitle, footer, and tap behavior.
class ThamrinCard extends StatelessWidget {
  const ThamrinCard({
    this.title,
    this.subtitle,
    this.headerTrailing,
    this.header,
    this.child,
    this.footer,
    this.padding,
    this.elevation = ThamrinCardElevation.none,
    this.onTap,
    this.borderColor,
    super.key,
  });

  final String? title;
  final String? subtitle;
  final Widget? headerTrailing;
  final Widget? header;
  final Widget? child;
  final Widget? footer;
  final EdgeInsetsGeometry? padding;
  final ThamrinCardElevation elevation;
  final VoidCallback? onTap;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final colors = context.thamrinColors;
    final spacing = context.thamrinSpacing;
    final radius = context.thamrinRadius;

    final resolvedElevation = switch (elevation) {
      ThamrinCardElevation.none => ThamrinTokens.elevationNone,
      ThamrinCardElevation.sm => ThamrinTokens.elevationSm,
      ThamrinCardElevation.md => ThamrinTokens.elevationMd,
      ThamrinCardElevation.lg => ThamrinTokens.elevationLg,
    };

    final hasHeader =
        header != null ||
        title != null ||
        subtitle != null ||
        headerTrailing != null;

    final headerWidget =
        header ??
        (hasHeader
            ? Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: spacing.md,
                  vertical: spacing.sm + spacing.xs,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          if (title != null)
                            Text(
                              title!,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: ThamrinTokens.fontWeightSemiBold,
                              ),
                            ),
                          if (subtitle != null) ...<Widget>[
                            SizedBox(height: spacing.xs / 2),
                            Text(
                              subtitle!,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurface.withValues(
                                  alpha: 0.7,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    if (headerTrailing != null) ...<Widget>[
                      SizedBox(width: spacing.sm),
                      headerTrailing!,
                    ],
                  ],
                ),
              )
            : null);

    final bodyContent = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        if (headerWidget != null) ...<Widget>[
          headerWidget,
          if (child != null || footer != null)
            Divider(height: 1, thickness: 1, color: colorScheme.outlineVariant),
        ],
        if (child != null)
          Padding(padding: padding ?? EdgeInsets.all(spacing.md), child: child),
        if (footer != null) ...<Widget>[
          Divider(height: 1, thickness: 1, color: colorScheme.outlineVariant),
          Container(
            color: colors.surfaceSubtle.withValues(alpha: 0.5),
            padding: EdgeInsets.symmetric(
              horizontal: spacing.md,
              vertical: spacing.sm + spacing.xs,
            ),
            child: footer,
          ),
        ],
      ],
    );

    final boxRadius = radius.boxBorderRadius;

    return Card(
      margin: EdgeInsets.zero,
      elevation: resolvedElevation,
      color: colorScheme.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: boxRadius,
        side: BorderSide(color: borderColor ?? colorScheme.outlineVariant),
      ),
      child: onTap == null
          ? bodyContent
          : Semantics(
              button: true,
              child: InkWell(
                onTap: onTap,
                borderRadius: boxRadius,
                child: bodyContent,
              ),
            ),
    );
  }
}
