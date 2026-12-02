import 'package:material_ui/material_ui.dart';
import 'package:thamrin_theme/thamrin_theme.dart';
import 'package:widgetbook/widgetbook.dart';

WidgetbookFolder buildTokensFolder() {
  return WidgetbookFolder(
    name: 'Foundations',
    children: <WidgetbookNode>[
      WidgetbookComponent(
        name: 'Design Tokens',
        useCases: <WidgetbookUseCase>[
          WidgetbookUseCase(
            name: 'Colors & Brand Palettes',
            builder: (context) => const _TokenColorsPage(),
          ),
          WidgetbookUseCase(
            name: 'Typography',
            builder: (context) => const _TokenTypographyPage(),
          ),
          WidgetbookUseCase(
            name: 'Spacing & Radius',
            builder: (context) => const _TokenSpacingRadiusPage(),
          ),
          WidgetbookUseCase(
            name: 'Elevation & Breakpoints',
            builder: (context) => const _TokenElevationBreakpointsPage(),
          ),
        ],
      ),
    ],
  );
}

class _TokenPageFrame extends StatelessWidget {
  const _TokenPageFrame({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final spacing = context.thamrinSpacing;
    final theme = Theme.of(context);

    return SizedBox.expand(
      child: ColoredBox(
        color: theme.scaffoldBackgroundColor,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(spacing.md),
          child: child,
        ),
      ),
    );
  }
}

class _TokenColorsPage extends StatelessWidget {
  const _TokenColorsPage();

  @override
  Widget build(BuildContext context) {
    final spacing = context.thamrinSpacing;
    final colors = context.thamrinColors;
    final gradients = context.thamrinGradients;
    final scheme = Theme.of(context).colorScheme;

    return _TokenPageFrame(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          ThamrinCard(
            title: 'Active Theme Tokens',
            subtitle: 'Resolved from Theme.of(context) and ThemeExtensions',
            child: Wrap(
              spacing: spacing.sm,
              runSpacing: spacing.sm,
              children: <Widget>[
                _ColorChip(label: 'primary', color: scheme.primary),
                _ColorChip(label: 'secondary', color: scheme.secondary),
                _ColorChip(label: 'tertiary/accent', color: colors.accent),
                _ColorChip(label: 'surface', color: scheme.surface),
                _ColorChip(label: 'surfaceSubtle', color: colors.surfaceSubtle),
                _ColorChip(label: 'surfaceMuted', color: colors.surfaceMuted),
                _ColorChip(label: 'info', color: colors.info),
                _ColorChip(label: 'success', color: colors.success),
                _ColorChip(label: 'warning', color: colors.warning),
                _ColorChip(label: 'error', color: colors.error),
                _ColorChip(label: 'disabled', color: colors.disabled),
              ],
            ),
          ),
          if (gradients.brand != null) ...<Widget>[
            SizedBox(height: spacing.md),
            ThamrinCard(
              title: 'Brand Gradient',
              child: Container(
                height: 36,
                decoration: BoxDecoration(
                  gradient: gradients.brand,
                  borderRadius: context.thamrinRadius.fieldBorderRadius,
                ),
              ),
            ),
          ],
          SizedBox(height: spacing.md),
          for (final brand in ThamrinBrand.values) ...<Widget>[
            _BrandPaletteCard(brand: brand),
            SizedBox(height: spacing.md),
          ],
        ],
      ),
    );
  }
}

class _BrandPaletteCard extends StatelessWidget {
  const _BrandPaletteCard({required this.brand});

  final ThamrinBrand brand;

  @override
  Widget build(BuildContext context) {
    final palette = ThamrinTokens.paletteFor(brand);
    final spacing = context.thamrinSpacing;

    return ThamrinCard(
      title: brand.name,
      subtitle:
          '${palette.isDark ? 'dark' : 'light'} · font: ${palette.fontFamily}',
      headerTrailing: ThamrinBadge(
        label: palette.isDark ? 'dark' : 'light',
        variant: palette.isDark
            ? ThamrinBadgeVariant.warning
            : ThamrinBadgeVariant.info,
        size: ThamrinBadgeSize.sm,
      ),
      child: Wrap(
        spacing: spacing.sm,
        runSpacing: spacing.sm,
        children: <Widget>[
          _ColorChip(label: 'primary', color: palette.primary),
          _ColorChip(label: 'secondary', color: palette.secondary),
          _ColorChip(label: 'accent', color: palette.accent),
          _ColorChip(label: 'neutral', color: palette.neutral),
          _ColorChip(label: 'base100', color: palette.base100),
          _ColorChip(label: 'base200', color: palette.base200),
          _ColorChip(label: 'disabled', color: palette.disabled),
        ],
      ),
    );
  }
}

class _ColorChip extends StatelessWidget {
  const _ColorChip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final radius = context.thamrinRadius;
    final spacing = context.thamrinSpacing;
    final outline = Theme.of(context).colorScheme.outline;
    final hex =
        '#${color.toARGB32().toRadixString(16).padLeft(8, '0').toUpperCase().substring(2)}';

    return Container(
      width: 148,
      padding: EdgeInsets.all(spacing.sm),
      decoration: BoxDecoration(
        borderRadius: radius.fieldBorderRadius,
        border: Border.all(color: outline),
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: color,
              borderRadius: radius.selectorBorderRadius,
              border: Border.all(color: outline),
            ),
          ),
          SizedBox(width: spacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelMedium,
                ),
                Text(
                  hex,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface
                        .withValues(alpha: 0.65),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TokenTypographyPage extends StatelessWidget {
  const _TokenTypographyPage();

  @override
  Widget build(BuildContext context) {
    final spacing = context.thamrinSpacing;
    final sizes = <(String, double)>[
      ('xs', ThamrinTokens.fontSizeXs),
      ('sm', ThamrinTokens.fontSizeSm),
      ('base', ThamrinTokens.fontSizeBase),
      ('lg', ThamrinTokens.fontSizeLg),
      ('xl', ThamrinTokens.fontSizeXl),
      ('2xl', ThamrinTokens.fontSize2xl),
      ('3xl', ThamrinTokens.fontSize3xl),
    ];

    final weights = <(String, FontWeight)>[
      ('regular (400)', ThamrinTokens.fontWeightRegular),
      ('medium (500)', ThamrinTokens.fontWeightMedium),
      ('semibold (600)', ThamrinTokens.fontWeightSemiBold),
      ('bold (700)', ThamrinTokens.fontWeightBold),
    ];

    return _TokenPageFrame(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          ThamrinCard(
            title: 'Font Scale',
            subtitle: 'Default sans: ${ThamrinTokens.fontFamilySans}',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                for (final (name, size) in sizes) ...<Widget>[
                  Text(
                    'Thamrin ($name · ${size.toInt()}dp)',
                    style: TextStyle(
                      fontSize: size,
                      fontWeight: ThamrinTokens.fontWeightMedium,
                    ),
                  ),
                  SizedBox(height: spacing.xs),
                ],
              ],
            ),
          ),
          SizedBox(height: spacing.md),
          ThamrinCard(
            title: 'Font Weights',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                for (final (label, weight) in weights) ...<Widget>[
                  Text(
                    'Sample weight: $label',
                    style: TextStyle(
                      fontSize: ThamrinTokens.fontSizeBase,
                      fontWeight: weight,
                    ),
                  ),
                  SizedBox(height: spacing.xs),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TokenSpacingRadiusPage extends StatelessWidget {
  const _TokenSpacingRadiusPage();

  @override
  Widget build(BuildContext context) {
    final spacing = context.thamrinSpacing;
    final primary = Theme.of(context).colorScheme.primary;
    final outline = Theme.of(context).colorScheme.outline;

    final spacingScale = <(String, double)>[
      ('xs', spacing.xs),
      ('sm', spacing.sm),
      ('md', spacing.md),
      ('lg', spacing.lg),
      ('xl', spacing.xl),
      ('xxl', spacing.xxl),
    ];

    final radii = <(String, double)>[
      ('selector', context.thamrinRadius.selector),
      ('field', context.thamrinRadius.field),
      ('box', context.thamrinRadius.box),
      ('lg', ThamrinTokens.radiusLg),
    ];

    return _TokenPageFrame(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          ThamrinCard(
            title: 'Semantic Spacing (4px Scale)',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                for (final (name, value) in spacingScale) ...<Widget>[
                  Row(
                    children: <Widget>[
                      SizedBox(width: 48, child: Text(name)),
                      Container(
                        width: value,
                        height: 16,
                        decoration: BoxDecoration(
                          color: primary,
                          borderRadius:
                              context.thamrinRadius.selectorBorderRadius,
                        ),
                      ),
                      SizedBox(width: spacing.sm),
                      Text('${value.toInt()}dp'),
                    ],
                  ),
                  SizedBox(height: spacing.sm),
                ],
              ],
            ),
          ),
          SizedBox(height: spacing.md),
          ThamrinCard(
            title: 'Border Radii',
            child: Wrap(
              spacing: spacing.md,
              runSpacing: spacing.md,
              children: <Widget>[
                for (final (name, radiusValue) in radii)
                  Container(
                    width: 108,
                    height: 72,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: context.thamrinColors.surfaceSubtle,
                      borderRadius: BorderRadius.circular(radiusValue),
                      border: Border.all(color: outline),
                    ),
                    child: Text('$name\n${radiusValue.toInt()}dp'),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TokenElevationBreakpointsPage extends StatelessWidget {
  const _TokenElevationBreakpointsPage();

  @override
  Widget build(BuildContext context) {
    final spacing = context.thamrinSpacing;

    return _TokenPageFrame(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          ThamrinCard(
            title: 'Elevation Levels (dp)',
            child: Wrap(
              spacing: spacing.md,
              runSpacing: spacing.md,
              children: const <Widget>[
                SizedBox(
                  width: 140,
                  child: ThamrinCard(
                    title: 'none (0dp)',
                    elevation: ThamrinCardElevation.none,
                    child: Text('Flat border'),
                  ),
                ),
                SizedBox(
                  width: 140,
                  child: ThamrinCard(
                    title: 'sm (1dp)',
                    elevation: ThamrinCardElevation.sm,
                    child: Text('Subtle lift'),
                  ),
                ),
                SizedBox(
                  width: 140,
                  child: ThamrinCard(
                    title: 'md (3dp)',
                    elevation: ThamrinCardElevation.md,
                    child: Text('Raised card'),
                  ),
                ),
                SizedBox(
                  width: 140,
                  child: ThamrinCard(
                    title: 'lg (6dp)',
                    elevation: ThamrinCardElevation.lg,
                    child: Text('Modal surface'),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: spacing.md),
          ThamrinCard(
            title: 'ADR-0009 Window Size Class',
            subtitle:
                'Resize the Viewport addon to test breakpoint transitions',
            child: LayoutBuilder(
              builder: (context, constraints) {
                final sizeClass = ThamrinBreakpoints.fromConstraints(
                  constraints,
                );
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    ThamrinBadge(
                      label:
                          'Current: ${sizeClass.name} (${constraints.maxWidth.toStringAsFixed(0)}dp)',
                      variant: ThamrinBadgeVariant.info,
                    ),
                    SizedBox(height: spacing.sm),
                    Text(
                      'Compact < ${ThamrinBreakpoints.mediumMin.toInt()}dp · '
                      'Medium ${ThamrinBreakpoints.mediumMin.toInt()}–${ThamrinBreakpoints.mediumMax.toInt()}dp · '
                      'Expanded >= ${ThamrinBreakpoints.expandedMin.toInt()}dp',
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
