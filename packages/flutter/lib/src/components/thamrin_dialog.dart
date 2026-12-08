import 'package:material_ui/material_ui.dart';

import '../generated/tokens.g.dart';
import '../theme_extensions.dart';
import 'thamrin_button.dart';

/// ADR-0009 compliant modal dialog with scrollable body and constraint-safe width.
class ThamrinDialog extends StatelessWidget {
  const ThamrinDialog({
    required this.title,
    required this.content,
    this.actions = const <Widget>[],
    this.icon,
    this.maxWidth = 480,
    super.key,
  });

  final String title;
  final Widget content;
  final List<Widget> actions;
  final Widget? icon;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final colors = context.thamrinColors;
    final spacing = context.thamrinSpacing;
    final radius = context.thamrinRadius;

    return Dialog(
      backgroundColor: colorScheme.surface,
      surfaceTintColor: Colors.transparent,
      insetPadding: EdgeInsets.all(spacing.md),
      shape: RoundedRectangleBorder(
        borderRadius: radius.boxBorderRadius,
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Padding(
              padding: EdgeInsets.fromLTRB(
                spacing.lg,
                spacing.md + spacing.xs,
                spacing.lg,
                spacing.sm + spacing.xs,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  if (icon != null) ...<Widget>[
                    icon!,
                    SizedBox(width: spacing.sm),
                  ],
                  Expanded(
                    child: Text(
                      title,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: ThamrinTokens.fontWeightSemiBold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Divider(height: 1, thickness: 1, color: colorScheme.outlineVariant),
            Flexible(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(spacing.lg),
                child: content,
              ),
            ),
            if (actions.isNotEmpty) ...<Widget>[
              Divider(
                height: 1,
                thickness: 1,
                color: colorScheme.outlineVariant,
              ),
              Container(
                color: colors.surfaceSubtle.withValues(alpha: 0.5),
                padding: EdgeInsets.symmetric(
                  horizontal: spacing.lg,
                  vertical: spacing.sm + spacing.xs,
                ),
                child: Wrap(
                  alignment: WrapAlignment.end,
                  spacing: spacing.sm,
                  runSpacing: spacing.sm,
                  children: actions,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Shows an ADR-0009 compliant [ThamrinDialog] or custom dialog widget.
Future<T?> showThamrinDialog<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool barrierDismissible = true,
}) {
  return showDialog<T>(
    context: context,
    barrierDismissible: barrierDismissible,
    builder: builder,
  );
}

/// Shows a standard confirmation dialog returning `true` on confirm, `false` on cancel,
/// or `null` when dismissed.
Future<bool?> showThamrinConfirmDialog({
  required BuildContext context,
  required String title,
  required String message,
  String confirmLabel = 'Confirm',
  String cancelLabel = 'Cancel',
  bool destructive = false,
  bool barrierDismissible = true,
}) {
  return showThamrinDialog<bool>(
    context: context,
    barrierDismissible: barrierDismissible,
    builder: (dialogContext) => ThamrinDialog(
      title: title,
      maxWidth: 420,
      content: Text(
        message,
        style: Theme.of(dialogContext).textTheme.bodyMedium,
      ),
      actions: <Widget>[
        ThamrinButton(
          label: cancelLabel,
          variant: ThamrinButtonVariant.ghost,
          size: ThamrinButtonSize.sm,
          onPressed: () => Navigator.of(dialogContext).pop(false),
        ),
        ThamrinButton(
          label: confirmLabel,
          variant: destructive
              ? ThamrinButtonVariant.destructive
              : ThamrinButtonVariant.primary,
          size: ThamrinButtonSize.sm,
          onPressed: () => Navigator.of(dialogContext).pop(true),
        ),
      ],
    ),
  );
}
