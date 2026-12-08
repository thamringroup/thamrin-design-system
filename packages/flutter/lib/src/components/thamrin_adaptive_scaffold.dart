import 'package:material_ui/material_ui.dart';

import '../breakpoints.dart';
import '../generated/tokens.g.dart';
import '../theme_extensions.dart';

/// Destination metadata for [ThamrinAdaptiveScaffold].
@immutable
class ThamrinNavDestination {
  const ThamrinNavDestination({
    required this.label,
    required this.icon,
    this.selectedIcon,
    this.badge,
  });

  final String label;
  final Widget icon;
  final Widget? selectedIcon;
  final Widget? badge;
}

/// Constraint-safe page header with optional leading widget, subtitle, actions, and bottom slot.
class ThamrinPageHeader extends StatelessWidget {
  const ThamrinPageHeader({
    required this.title,
    this.subtitle,
    this.leading,
    this.actions = const <Widget>[],
    this.bottom,
    this.padding,
    super.key,
  });

  final String title;
  final String? subtitle;
  final Widget? leading;
  final List<Widget> actions;
  final Widget? bottom;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final spacing = context.thamrinSpacing;

    return Container(
      width: double.infinity,
      padding:
          padding ??
          EdgeInsets.symmetric(
            horizontal: spacing.md,
            vertical: spacing.sm + spacing.xs,
          ),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        border: Border(bottom: BorderSide(color: colorScheme.outlineVariant)),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isCompact = ThamrinBreakpoints.fromConstraints(constraints)
              .isCompact;

          final titleBlock = Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              if (leading != null) ...<Widget>[
                leading!,
                SizedBox(width: spacing.sm),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      title,
                      style:
                          (isCompact
                                  ? theme.textTheme.titleLarge
                                  : theme.textTheme.headlineSmall)
                              ?.copyWith(
                                fontWeight: ThamrinTokens.fontWeightSemiBold,
                              ),
                    ),
                    if (subtitle != null) ...<Widget>[
                      SizedBox(height: spacing.xs / 2),
                      Text(
                        subtitle!,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurface.withValues(alpha: 0.7),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          );

          final actionsWrap = actions.isEmpty
              ? null
              : Wrap(
                  spacing: spacing.sm,
                  runSpacing: spacing.sm,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: actions,
                );

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              if (isCompact) ...<Widget>[
                titleBlock,
                if (actionsWrap != null) ...<Widget>[
                  SizedBox(height: spacing.sm),
                  actionsWrap,
                ],
              ] else
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Expanded(child: titleBlock),
                    if (actionsWrap != null) ...<Widget>[
                      SizedBox(width: spacing.md),
                      actionsWrap,
                    ],
                  ],
                ),
              if (bottom != null) ...<Widget>[
                SizedBox(height: spacing.sm),
                bottom!,
              ],
            ],
          );
        },
      ),
    );
  }
}

/// ADR-0009 adaptive navigation shell transitioning from bottom [NavigationBar]
/// on compact widths (`< 600dp`) to [NavigationRail] on medium/expanded widths (`>= 600dp`),
/// while preserving [body] widget state across breakpoint transitions.
class ThamrinAdaptiveScaffold extends StatelessWidget {
  const ThamrinAdaptiveScaffold({
    required this.destinations,
    required this.selectedIndex,
    required this.onDestinationSelected,
    required this.body,
    this.appBar,
    this.floatingActionButton,
    this.railLeading,
    this.railTrailing,
    this.extendRailOnExpanded = true,
    this.backgroundColor,
    super.key,
  }) : assert(
         destinations.length >= 2,
         'ThamrinAdaptiveScaffold requires at least 2 navigation destinations.',
       );

  static const ValueKey<String> _bodySlotKey = ValueKey<String>(
    'thamrin_adaptive_scaffold_body',
  );

  final List<ThamrinNavDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;
  final Widget body;
  final PreferredSizeWidget? appBar;
  final Widget? floatingActionButton;
  final Widget? railLeading;
  final Widget? railTrailing;
  final bool extendRailOnExpanded;
  final Color? backgroundColor;

  Widget _wrapBadge(Widget icon, Widget? badge) {
    if (badge == null) {
      return icon;
    }
    return Badge(label: badge, child: icon);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final sizeClass = ThamrinBreakpoints.fromConstraints(constraints);
        final isCompact = sizeClass.isCompact;
        final isExtended = sizeClass.isExpanded && extendRailOnExpanded;

        return Scaffold(
          backgroundColor: backgroundColor,
          appBar: appBar,
          floatingActionButton: floatingActionButton,
          bottomNavigationBar: isCompact
              ? NavigationBar(
                  selectedIndex: selectedIndex,
                  onDestinationSelected: onDestinationSelected,
                  destinations: destinations
                      .map(
                        (dest) => NavigationDestination(
                          icon: _wrapBadge(dest.icon, dest.badge),
                          selectedIcon: _wrapBadge(
                            dest.selectedIcon ?? dest.icon,
                            dest.badge,
                          ),
                          label: dest.label,
                        ),
                      )
                      .toList(),
                )
              : null,
          body: Row(
            children: <Widget>[
              if (!isCompact) ...<Widget>[
                NavigationRail(
                  selectedIndex: selectedIndex,
                  onDestinationSelected: onDestinationSelected,
                  extended: isExtended,
                  labelType: isExtended
                      ? NavigationRailLabelType.none
                      : NavigationRailLabelType.all,
                  leading: railLeading,
                  trailing: railTrailing,
                  destinations: destinations
                      .map(
                        (dest) => NavigationRailDestination(
                          icon: _wrapBadge(dest.icon, dest.badge),
                          selectedIcon: _wrapBadge(
                            dest.selectedIcon ?? dest.icon,
                            dest.badge,
                          ),
                          label: Text(dest.label),
                        ),
                      )
                      .toList(),
                ),
                VerticalDivider(
                  width: 1,
                  thickness: 1,
                  color: colorScheme.outlineVariant,
                ),
              ],
              Expanded(key: _bodySlotKey, child: body),
            ],
          ),
        );
      },
    );
  }
}
