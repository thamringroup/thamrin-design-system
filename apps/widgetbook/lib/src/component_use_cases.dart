import 'package:material_ui/material_ui.dart';
import 'package:thamrin_theme/thamrin_theme.dart';
import 'package:widgetbook/widgetbook.dart';

WidgetbookFolder buildComponentsFolder() {
  return WidgetbookFolder(
    name: 'Components',
    children: <WidgetbookNode>[
      WidgetbookComponent(
        name: 'ThamrinButton',
        useCases: <WidgetbookUseCase>[
          WidgetbookUseCase(
            name: 'Playground',
            builder: (context) {
              final label = context.knobs.string(
                label: 'Label',
                initialValue: 'Save Inquiry',
              );
              final variant = context.knobs.object.dropdown(
                label: 'Variant',
                options: ThamrinButtonVariant.values,
                labelBuilder: (value) => value.name,
              );
              final size = context.knobs.object.dropdown(
                label: 'Size',
                options: ThamrinButtonSize.values,
                initialOption: ThamrinButtonSize.md,
                labelBuilder: (value) => value.name,
              );
              final loading = context.knobs.boolean(
                label: 'Loading',
                initialValue: false,
              );
              final disabled = context.knobs.boolean(
                label: 'Disabled',
                initialValue: false,
              );
              final fullWidth = context.knobs.boolean(
                label: 'Full Width',
                initialValue: false,
              );

              return _PreviewCanvas(
                child: ThamrinButton(
                  label: label,
                  variant: variant,
                  size: size,
                  loading: loading,
                  fullWidth: fullWidth,
                  onPressed: disabled ? null : () {},
                ),
              );
            },
          ),
          WidgetbookUseCase(
            name: 'All Variants & Sizes',
            builder: (context) {
              final spacing = context.thamrinSpacing;
              return _PreviewCanvas(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Wrap(
                      spacing: spacing.sm,
                      runSpacing: spacing.sm,
                      children: <Widget>[
                        for (final variant in ThamrinButtonVariant.values)
                          ThamrinButton(
                            label: variant.name,
                            variant: variant,
                            onPressed: () {},
                          ),
                      ],
                    ),
                    SizedBox(height: spacing.md),
                    Wrap(
                      spacing: spacing.sm,
                      runSpacing: spacing.sm,
                      children: <Widget>[
                        for (final size in ThamrinButtonSize.values)
                          ThamrinButton(
                            label: 'Size ${size.name}',
                            size: size,
                            onPressed: () {},
                          ),
                        const ThamrinButton(label: 'Loading', loading: true),
                        const ThamrinButton(label: 'Disabled'),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      WidgetbookComponent(
        name: 'ThamrinTextField',
        useCases: <WidgetbookUseCase>[
          WidgetbookUseCase(
            name: 'States & Playground',
            builder: (context) {
              final spacing = context.thamrinSpacing;
              final label = context.knobs.string(
                label: 'Label',
                initialValue: 'Customer Name',
              );
              final hint = context.knobs.string(
                label: 'Hint',
                initialValue: 'Enter full legal name',
              );
              final errorText = context.knobs.stringOrNull(label: 'Error Text');
              final enabled = context.knobs.boolean(
                label: 'Enabled',
                initialValue: true,
              );
              final readOnly = context.knobs.boolean(
                label: 'Read Only',
                initialValue: false,
              );

              return _PreviewCanvas(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    ThamrinTextField(
                      label: label,
                      hint: hint,
                      helperText: 'Matches ID card',
                      errorText: errorText,
                      enabled: enabled,
                      readOnly: readOnly,
                      prefixIcon: const Icon(Icons.person_outline),
                    ),
                    SizedBox(height: spacing.md),
                    const ThamrinTextField(
                      label: 'Branch Code (Read Only)',
                      initialValue: 'PLG-01',
                      readOnly: true,
                    ),
                    SizedBox(height: spacing.md),
                    const ThamrinTextField(
                      label: 'Error State',
                      initialValue: 'invalid-email',
                      errorText: 'Enter a valid corporate email address',
                    ),
                    SizedBox(height: spacing.md),
                    const ThamrinTextField(
                      label: 'Disabled Field',
                      initialValue: 'Locked',
                      enabled: false,
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      WidgetbookComponent(
        name: 'ThamrinCard',
        useCases: <WidgetbookUseCase>[
          WidgetbookUseCase(
            name: 'Elevations & Slots',
            builder: (context) {
              final spacing = context.thamrinSpacing;
              final elevation = context.knobs.object.dropdown(
                label: 'Elevation',
                options: ThamrinCardElevation.values,
                initialOption: ThamrinCardElevation.sm,
                labelBuilder: (value) => value.name,
              );

              return _PreviewCanvas(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    ThamrinCard(
                      title: 'Inquiry #INQ-2048',
                      subtitle: 'Palembang Main Dealer',
                      elevation: elevation,
                      headerTrailing: const ThamrinBadge(
                        label: 'Active',
                        variant: ThamrinBadgeVariant.success,
                      ),
                      footer: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: <Widget>[
                          ThamrinButton(
                            label: 'Follow Up',
                            size: ThamrinButtonSize.sm,
                            onPressed: () {},
                          ),
                        ],
                      ),
                      child: const Text(
                        'Prospect requested financing simulation for 24-month corporate tenure.',
                      ),
                    ),
                    SizedBox(height: spacing.md),
                    ThamrinCard(
                      title: 'Interactive Card',
                      subtitle: 'Tap to inspect',
                      elevation: ThamrinCardElevation.md,
                      onTap: () {},
                      child: const Text(
                        'Includes InkWell ripple and button semantics.',
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      WidgetbookComponent(
        name: 'ThamrinBadge',
        useCases: <WidgetbookUseCase>[
          WidgetbookUseCase(
            name: 'Variants & Sizes',
            builder: (context) {
              final spacing = context.thamrinSpacing;
              final outlined = context.knobs.boolean(
                label: 'Outlined',
                initialValue: false,
              );
              final size = context.knobs.object.dropdown(
                label: 'Size',
                options: ThamrinBadgeSize.values,
                initialOption: ThamrinBadgeSize.md,
                labelBuilder: (value) => value.name,
              );

              return _PreviewCanvas(
                child: Wrap(
                  spacing: spacing.sm,
                  runSpacing: spacing.sm,
                  children: <Widget>[
                    for (final variant in ThamrinBadgeVariant.values)
                      ThamrinBadge(
                        label: variant.name,
                        variant: variant,
                        size: size,
                        outlined: outlined,
                        leadingIcon: Icons.circle,
                      ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      WidgetbookComponent(
        name: 'ThamrinEmptyState',
        useCases: <WidgetbookUseCase>[
          WidgetbookUseCase(
            name: 'Default',
            builder: (context) => _PreviewCanvas(
              child: ThamrinEmptyState(
                title: context.knobs.string(
                  label: 'Title',
                  initialValue: 'No inquiries found',
                ),
                description: context.knobs.string(
                  label: 'Description',
                  initialValue: 'Create a new inquiry to begin tracking customer prospects.',
                ),
                actionLabel: 'New Inquiry',
                onAction: () {},
                secondaryAction: ThamrinButton(
                  label: 'Reset Filters',
                  variant: ThamrinButtonVariant.outline,
                  size: ThamrinButtonSize.sm,
                  onPressed: () {},
                ),
              ),
            ),
          ),
        ],
      ),
      WidgetbookComponent(
        name: 'ThamrinErrorState',
        useCases: <WidgetbookUseCase>[
          WidgetbookUseCase(
            name: 'Default',
            builder: (context) => _PreviewCanvas(
              child: ThamrinErrorState(
                title: context.knobs.string(
                  label: 'Title',
                  initialValue: 'Failed to load inquiries',
                ),
                description: context.knobs.string(
                  label: 'Description',
                  initialValue: 'Unable to reach server. Check your connection and retry.',
                ),
                retryLabel: 'Retry',
                onRetry: () {},
              ),
            ),
          ),
        ],
      ),
      WidgetbookComponent(
        name: 'ThamrinDialog',
        useCases: <WidgetbookUseCase>[
          WidgetbookUseCase(
            name: 'Modal Trigger',
            builder: (context) => const _DialogPreview(),
          ),
        ],
      ),
      WidgetbookComponent(
        name: 'showThamrinConfirmDialog',
        useCases: <WidgetbookUseCase>[
          WidgetbookUseCase(
            name: 'Confirmation Trigger',
            builder: (context) => const _ConfirmDialogPreview(),
          ),
        ],
      ),
      WidgetbookComponent(
        name: 'ThamrinPageHeader',
        useCases: <WidgetbookUseCase>[
          WidgetbookUseCase(
            name: 'Responsive Header',
            builder: (context) => _PreviewCanvas(
              padding: EdgeInsets.zero,
              child: ThamrinPageHeader(
                title: context.knobs.string(
                  label: 'Title',
                  initialValue: 'Sales Inquiries',
                ),
                subtitle: context.knobs.string(
                  label: 'Subtitle',
                  initialValue: 'Active pipeline across branches',
                ),
                leading: const ThamrinBadge(
                  label: 'PLG-01',
                  variant: ThamrinBadgeVariant.info,
                ),
                actions: <Widget>[
                  ThamrinButton(
                    label: 'Export',
                    variant: ThamrinButtonVariant.outline,
                    size: ThamrinButtonSize.sm,
                    onPressed: () {},
                  ),
                  ThamrinButton(
                    label: 'New Inquiry',
                    size: ThamrinButtonSize.sm,
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      WidgetbookComponent(
        name: 'ThamrinAdaptiveScaffold',
        useCases: <WidgetbookUseCase>[
          WidgetbookUseCase(
            name: 'Adaptive Shell (ADR-0009)',
            builder: (context) => const _AdaptiveScaffoldPreview(),
          ),
        ],
      ),
    ],
  );
}

class _PreviewCanvas extends StatelessWidget {
  const _PreviewCanvas({required this.child, this.padding});

  final Widget child;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final spacing = context.thamrinSpacing;
    final theme = Theme.of(context);

    return SizedBox.expand(
      child: ColoredBox(
        color: theme.scaffoldBackgroundColor,
        child: SingleChildScrollView(
          padding: padding ?? EdgeInsets.all(spacing.md),
          child: child,
        ),
      ),
    );
  }
}

class _DialogPreview extends StatelessWidget {
  const _DialogPreview();

  @override
  Widget build(BuildContext context) {
    return _PreviewCanvas(
      child: Center(
        child: ThamrinButton(
          label: 'Open ThamrinDialog',
          onPressed: () => showThamrinDialog<void>(
            context: context,
            useRootNavigator: false,
            builder: (dialogContext) => ThamrinDialog(
              icon: const Icon(Icons.assignment_ind_outlined),
              title: 'Assign Sales Representative',
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  const ThamrinTextField(
                    label: 'PIC Name',
                    hint: 'Andi Wijaya',
                  ),
                  SizedBox(height: dialogContext.thamrinSpacing.md),
                  const ThamrinTextField(
                    label: 'Branch Code',
                    initialValue: 'PLG-01',
                    readOnly: true,
                  ),
                ],
              ),
              actions: <Widget>[
                ThamrinButton(
                  label: 'Cancel',
                  variant: ThamrinButtonVariant.ghost,
                  size: ThamrinButtonSize.sm,
                  onPressed: () => Navigator.of(dialogContext).pop(),
                ),
                ThamrinButton(
                  label: 'Save',
                  size: ThamrinButtonSize.sm,
                  onPressed: () => Navigator.of(dialogContext).pop(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ConfirmDialogPreview extends StatefulWidget {
  const _ConfirmDialogPreview();

  @override
  State<_ConfirmDialogPreview> createState() => _ConfirmDialogPreviewState();
}

class _ConfirmDialogPreviewState extends State<_ConfirmDialogPreview> {
  String _lastOutcome = 'No confirmation triggered yet';

  Future<void> _openConfirm({required bool destructive}) async {
    final confirmed = await showThamrinConfirmDialog(
      context: context,
      useRootNavigator: false,
      title: destructive ? 'Delete Inquiry?' : 'Submit Inquiry?',
      message: destructive
          ? 'This action permanently removes the inquiry record.'
          : 'Proceed with sending this inquiry to the branch manager?',
      confirmLabel: destructive ? 'Delete' : 'Submit',
      destructive: destructive,
    );
    if (!mounted) {
      return;
    }
    setState(() {
      _lastOutcome = switch (confirmed) {
        true => 'Outcome: confirmed (true)',
        false => 'Outcome: cancelled (false)',
        null => 'Outcome: dismissed (null)',
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.thamrinSpacing;

    return _PreviewCanvas(
      child: Column(
        children: <Widget>[
          Wrap(
            spacing: spacing.sm,
            runSpacing: spacing.sm,
            children: <Widget>[
              ThamrinButton(
                label: 'Open Standard Confirm',
                onPressed: () => _openConfirm(destructive: false),
              ),
              ThamrinButton(
                label: 'Open Destructive Confirm',
                variant: ThamrinButtonVariant.destructive,
                onPressed: () => _openConfirm(destructive: true),
              ),
            ],
          ),
          SizedBox(height: spacing.md),
          Text(_lastOutcome),
        ],
      ),
    );
  }
}

class _AdaptiveScaffoldPreview extends StatefulWidget {
  const _AdaptiveScaffoldPreview();

  @override
  State<_AdaptiveScaffoldPreview> createState() =>
      _AdaptiveScaffoldPreviewState();
}

class _AdaptiveScaffoldPreviewState extends State<_AdaptiveScaffoldPreview> {
  int _selectedIndex = 0;
  int _counter = 0;

  @override
  Widget build(BuildContext context) {
    final spacing = context.thamrinSpacing;

    return ThamrinAdaptiveScaffold(
      selectedIndex: _selectedIndex,
      onDestinationSelected: (index) => setState(() => _selectedIndex = index),
      destinations: const <ThamrinNavDestination>[
        ThamrinNavDestination(
          label: 'Overview',
          icon: Icon(Icons.dashboard_outlined),
          selectedIcon: Icon(Icons.dashboard),
        ),
        ThamrinNavDestination(
          label: 'Inquiries',
          icon: Icon(Icons.list_alt_outlined),
          selectedIcon: Icon(Icons.list_alt),
          badge: Text('12'),
        ),
        ThamrinNavDestination(
          label: 'Branches',
          icon: Icon(Icons.store_outlined),
          selectedIcon: Icon(Icons.store),
        ),
      ],
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          ThamrinPageHeader(
            title: 'Thamrin Adaptive Shell',
            subtitle: 'Tab $_selectedIndex · Counter preserved: $_counter',
            actions: <Widget>[
              ThamrinButton(
                label: 'Increment',
                size: ThamrinButtonSize.sm,
                onPressed: () => setState(() => _counter++),
              ),
            ],
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(spacing.md),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final sizeClass = context.thamrinWindowSizeClass;
                  return ThamrinCard(
                    title: 'Window Size Class: ${sizeClass.name}',
                    subtitle:
                        'Viewport: ${MediaQuery.sizeOf(context).width.toStringAsFixed(0)}dp · Body: ${constraints.maxWidth.toStringAsFixed(0)}dp',
                    child: const Text(
                      'Uses NavigationBar on Compact (<600dp), compact NavigationRail on Medium (600–839dp), and extended NavigationRail on Expanded (>=840dp).',
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
