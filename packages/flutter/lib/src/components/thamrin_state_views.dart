import 'package:material_ui/material_ui.dart';

import '../generated/tokens.g.dart';
import '../theme_extensions.dart';
import 'thamrin_button.dart';

class _ThamrinStateView extends StatelessWidget {
  const _ThamrinStateView({
    required this.icon,
    required this.iconBackground,
    required this.iconColor,
    required this.title,
    this.description,
    this.actions = const <Widget>[],
    this.borderColor,
    this.liveRegion = false,
  });

  final Widget icon;
  final Color iconBackground;
  final Color iconColor;
  final String title;
  final String? description;
  final List<Widget> actions;
  final Color? borderColor;
  final bool liveRegion;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final spacing = context.thamrinSpacing;
    final radius = context.thamrinRadius;

    return Semantics(
      liveRegion: liveRegion,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: colorScheme.surface,
              borderRadius: radius.boxBorderRadius,
              border: Border.all(
                color: borderColor ?? colorScheme.outlineVariant,
              ),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: spacing.lg,
                vertical: spacing.xl,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: iconBackground,
                      shape: BoxShape.circle,
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(spacing.md),
                      child: IconTheme(
                        data: IconThemeData(size: 28, color: iconColor),
                        child: icon,
                      ),
                    ),
                  ),
                  SizedBox(height: spacing.md),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: ThamrinTokens.fontWeightSemiBold,
                    ),
                  ),
                  if (description != null) ...<Widget>[
                    SizedBox(height: spacing.xs),
                    Text(
                      description!,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurface.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                  if (actions.isNotEmpty) ...<Widget>[
                    SizedBox(height: spacing.md),
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: spacing.sm,
                      runSpacing: spacing.sm,
                      children: actions,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Token-driven empty state view with icon, title, description, and optional actions.
class ThamrinEmptyState extends StatelessWidget {
  const ThamrinEmptyState({
    required this.title,
    this.icon,
    this.description,
    this.actionLabel,
    this.onAction,
    this.action,
    this.secondaryAction,
    super.key,
  });

  final Widget? icon;
  final String title;
  final String? description;
  final String? actionLabel;
  final VoidCallback? onAction;
  final Widget? action;
  final Widget? secondaryAction;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final colors = context.thamrinColors;

    final primaryAction =
        action ??
        (actionLabel != null && onAction != null
            ? ThamrinButton(
                label: actionLabel,
                size: ThamrinButtonSize.sm,
                onPressed: onAction,
              )
            : null);

    return _ThamrinStateView(
      icon: icon ?? const Icon(Icons.inbox_outlined),
      iconBackground: colors.surfaceSubtle,
      iconColor: colorScheme.onSurface.withValues(alpha: 0.65),
      title: title,
      description: description,
      actions: <Widget>[?primaryAction, ?secondaryAction],
    );
  }
}

/// Token-driven error state view with semantic error styling and optional retry action.
class ThamrinErrorState extends StatelessWidget {
  const ThamrinErrorState({
    this.icon,
    this.title = 'Something went wrong',
    this.description,
    this.retryLabel = 'Retry',
    this.onRetry,
    this.action,
    super.key,
  });

  final Widget? icon;
  final String title;
  final String? description;
  final String retryLabel;
  final VoidCallback? onRetry;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final colors = context.thamrinColors;

    final retryAction =
        action ??
        (onRetry != null
            ? ThamrinButton(
                label: retryLabel,
                size: ThamrinButtonSize.sm,
                variant: ThamrinButtonVariant.outline,
                onPressed: onRetry,
              )
            : null);

    return _ThamrinStateView(
      icon: icon ?? const Icon(Icons.error_outline),
      iconBackground: colors.error.withValues(alpha: 0.12),
      iconColor: colors.error,
      borderColor: colors.error.withValues(alpha: 0.35),
      title: title,
      description: description,
      actions: <Widget>[?retryAction],
      liveRegion: true,
    );
  }
}
