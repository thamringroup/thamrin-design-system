import 'package:material_ui/material_ui.dart';
import 'package:thamrin_theme/thamrin_theme.dart';

void main() {
  runApp(const ThamrinGalleryApp());
}

class ThamrinGalleryApp extends StatefulWidget {
  const ThamrinGalleryApp({super.key});

  @override
  State<ThamrinGalleryApp> createState() => _ThamrinGalleryAppState();
}

class _ThamrinGalleryAppState extends State<ThamrinGalleryApp> {
  ThamrinBrand _brand = ThamrinBrand.thamrin;
  int _selectedNav = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Thamrin Design System Gallery',
      debugShowCheckedModeBanner: false,
      theme: ThamrinTheme.fromBrand(_brand),
      home: ThamrinAdaptiveScaffold(
        selectedIndex: _selectedNav,
        onDestinationSelected: (index) => setState(() => _selectedNav = index),
        destinations: const <ThamrinNavDestination>[
          ThamrinNavDestination(
            label: 'Components',
            icon: Icon(Icons.widgets_outlined),
            selectedIcon: Icon(Icons.widgets),
          ),
          ThamrinNavDestination(
            label: 'States',
            icon: Icon(Icons.info_outline),
            selectedIcon: Icon(Icons.info),
          ),
        ],
        body: Column(
          children: <Widget>[
            ThamrinPageHeader(
              title: 'Thamrin Design System',
              subtitle: 'Phase 2 component preview (${_brand.name})',
              actions: <Widget>[
                DropdownButton<ThamrinBrand>(
                  value: _brand,
                  onChanged: (next) {
                    if (next != null) {
                      setState(() => _brand = next);
                    }
                  },
                  items: ThamrinBrand.values
                      .map(
                        (b) => DropdownMenuItem<ThamrinBrand>(
                          value: b,
                          child: Text(b.name),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
            Expanded(
              child: _selectedNav == 0
                  ? const _ComponentsPreviewTab()
                  : const _StatesPreviewTab(),
            ),
          ],
        ),
      ),
    );
  }
}

class _ComponentsPreviewTab extends StatefulWidget {
  const _ComponentsPreviewTab();

  @override
  State<_ComponentsPreviewTab> createState() => _ComponentsPreviewTabState();
}

class _ComponentsPreviewTabState extends State<_ComponentsPreviewTab> {
  final TextEditingController _nameController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.thamrinSpacing;

    return SingleChildScrollView(
      padding: EdgeInsets.all(spacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          ThamrinCard(
            title: 'Buttons',
            subtitle: 'Variants, sizes, loading, and disabled tokens',
            child: Wrap(
              spacing: spacing.sm,
              runSpacing: spacing.sm,
              children: <Widget>[
                ThamrinButton(label: 'Primary', onPressed: () {}),
                ThamrinButton(
                  label: 'Secondary',
                  variant: ThamrinButtonVariant.secondary,
                  onPressed: () {},
                ),
                ThamrinButton(
                  label: 'Outline',
                  variant: ThamrinButtonVariant.outline,
                  onPressed: () {},
                ),
                ThamrinButton(
                  label: 'Ghost',
                  variant: ThamrinButtonVariant.ghost,
                  onPressed: () {},
                ),
                ThamrinButton(
                  label: 'Delete',
                  variant: ThamrinButtonVariant.destructive,
                  onPressed: () async {
                    await showThamrinConfirmDialog(
                      context: context,
                      title: 'Confirm deletion',
                      message: 'Are you sure you want to delete this item?',
                      confirmLabel: 'Delete',
                      destructive: true,
                    );
                  },
                ),
                const ThamrinButton(label: 'Loading', loading: true),
                const ThamrinButton(label: 'Disabled'),
              ],
            ),
          ),
          SizedBox(height: spacing.md),
          ThamrinCard(
            title: 'Badges',
            child: Wrap(
              spacing: spacing.sm,
              runSpacing: spacing.sm,
              children: const <Widget>[
                ThamrinBadge(label: 'Neutral'),
                ThamrinBadge(label: 'Info', variant: ThamrinBadgeVariant.info),
                ThamrinBadge(
                  label: 'Success',
                  variant: ThamrinBadgeVariant.success,
                ),
                ThamrinBadge(
                  label: 'Warning',
                  variant: ThamrinBadgeVariant.warning,
                ),
                ThamrinBadge(
                  label: 'Error',
                  variant: ThamrinBadgeVariant.error,
                ),
              ],
            ),
          ),
          SizedBox(height: spacing.md),
          ThamrinCard(
            title: 'Text Fields',
            child: Column(
              children: <Widget>[
                ThamrinTextField(
                  controller: _nameController,
                  label: 'Customer Name',
                  hint: 'Enter full name',
                  helperText: 'Matches ID card',
                  prefixIcon: const Icon(Icons.person_outline),
                ),
                SizedBox(height: spacing.md),
                const ThamrinTextField(
                  label: 'Branch Code',
                  initialValue: 'PLG-01',
                  readOnly: true,
                ),
                SizedBox(height: spacing.md),
                const ThamrinTextField(
                  label: 'Disabled Field',
                  initialValue: 'Locked',
                  enabled: false,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatesPreviewTab extends StatelessWidget {
  const _StatesPreviewTab();

  @override
  Widget build(BuildContext context) {
    final spacing = context.thamrinSpacing;

    return SingleChildScrollView(
      padding: EdgeInsets.all(spacing.md),
      child: Column(
        children: <Widget>[
          ThamrinEmptyState(
            title: 'No inquiries found',
            description: 'Create a new inquiry to begin tracking prospects.',
            actionLabel: 'New Inquiry',
            onAction: () {},
          ),
          SizedBox(height: spacing.md),
          ThamrinErrorState(
            description: 'Unable to reach server. Please try again.',
            onRetry: () {},
          ),
        ],
      ),
    );
  }
}
