import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:thamrin_theme/thamrin_theme.dart';

Widget _wrapWithTheme(
  Widget child, {
  ThamrinBrand brand = ThamrinBrand.thamrin,
}) {
  return MaterialApp(
    theme: ThamrinTheme.fromBrand(brand),
    home: Scaffold(body: child),
  );
}

class _StatefulCounterBody extends StatefulWidget {
  const _StatefulCounterBody();

  @override
  State<_StatefulCounterBody> createState() => _StatefulCounterBodyState();
}

class _StatefulCounterBodyState extends State<_StatefulCounterBody> {
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Text('Count: $_count'),
        ThamrinButton(
          label: 'Increment',
          onPressed: () => setState(() => _count++),
        ),
      ],
    );
  }
}

void main() {
  group('ThamrinButton', () {
    testWidgets('renders variants, handles tap, loading, and disabled states', (
      tester,
    ) async {
      var tapped = 0;

      await tester.pumpWidget(
        _wrapWithTheme(
          Column(
            children: <Widget>[
              ThamrinButton(label: 'Primary', onPressed: () => tapped++),
              ThamrinButton(
                label: 'Secondary',
                variant: ThamrinButtonVariant.secondary,
                size: ThamrinButtonSize.sm,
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
                size: ThamrinButtonSize.lg,
                fullWidth: true,
                onPressed: () {},
              ),
              ThamrinButton(
                label: 'Saving',
                loading: true,
                onPressed: () => tapped++,
              ),
              const ThamrinButton(label: 'Disabled'),
            ],
          ),
        ),
      );

      await tester.tap(find.text('Primary'));
      expect(tapped, 1);

      // Loading button shows spinner and ignores taps.
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await tester.tap(find.text('Saving'));
      expect(tapped, 1);

      // Disabled button resolves accessible onSurface disabled roles.
      final disabledButton = tester.widget<FilledButton>(
        find.ancestor(
          of: find.text('Disabled'),
          matching: find.byType(FilledButton),
        ),
      );
      const disabledStates = <WidgetState>{WidgetState.disabled};
      final onSurface = ThamrinTokens.thamrin.baseContent;
      expect(
        disabledButton.style?.backgroundColor?.resolve(disabledStates),
        onSurface.withValues(alpha: ThamrinButton.disabledContainerAlpha),
      );
      expect(
        disabledButton.style?.foregroundColor?.resolve(disabledStates),
        onSurface.withValues(alpha: ThamrinButton.disabledContentAlpha),
      );
    });
  });

  group('ThamrinTextField', () {
    testWidgets('supports label, hint, error, disabled, and readOnly states', (
      tester,
    ) async {
      final controller = TextEditingController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        _wrapWithTheme(
          Column(
            children: <Widget>[
              ThamrinTextField(
                controller: controller,
                label: 'Customer Name',
                hint: 'Enter name',
                helperText: 'Required for invoice',
                prefixIcon: const Icon(Icons.person),
                suffixIcon: const Icon(Icons.check),
              ),
              const ThamrinTextField(
                label: 'Error Field',
                errorText: 'Invalid code',
              ),
              const ThamrinTextField(
                label: 'Disabled Field',
                initialValue: 'Locked',
                enabled: false,
              ),
              const ThamrinTextField(
                label: 'ReadOnly Field',
                initialValue: 'Static',
                readOnly: true,
              ),
            ],
          ),
        ),
      );

      expect(find.text('Customer Name'), findsOneWidget);
      expect(find.text('Required for invoice'), findsOneWidget);
      expect(find.text('Invalid code'), findsOneWidget);

      await tester.enterText(
        find.widgetWithText(TextFormField, 'Customer Name'),
        'Budi',
      );
      expect(controller.text, 'Budi');

      // ReadOnly field ignores text input.
      await tester.enterText(
        find.widgetWithText(TextFormField, 'ReadOnly Field'),
        'Changed',
      );
      expect(find.text('Static'), findsOneWidget);
    });
  });

  group('ThamrinCard & ThamrinBadge', () {
    testWidgets('renders card header/body/footer, tap, and badge variants', (
      tester,
    ) async {
      var cardTapped = false;

      await tester.pumpWidget(
        _wrapWithTheme(
          ThamrinCard(
            title: 'Order #102',
            subtitle: 'Palembang',
            elevation: ThamrinCardElevation.md,
            headerTrailing: const ThamrinBadge(
              label: 'Approved',
              variant: ThamrinBadgeVariant.success,
              size: ThamrinBadgeSize.sm,
            ),
            footer: const Wrap(
              spacing: 8,
              children: <Widget>[
                ThamrinBadge(label: 'Info', variant: ThamrinBadgeVariant.info),
                ThamrinBadge(
                  label: 'Warn',
                  variant: ThamrinBadgeVariant.warning,
                  outlined: true,
                ),
                ThamrinBadge(label: 'Err', variant: ThamrinBadgeVariant.error),
              ],
            ),
            onTap: () => cardTapped = true,
            child: const Text('Card body'),
          ),
        ),
      );

      expect(find.text('Order #102'), findsOneWidget);
      expect(find.text('Palembang'), findsOneWidget);
      expect(find.text('Card body'), findsOneWidget);
      expect(find.text('Approved'), findsOneWidget);

      await tester.tap(find.text('Card body'));
      expect(cardTapped, isTrue);
    });
  });

  group('ThamrinEmptyState & ThamrinErrorState', () {
    testWidgets('renders empty and error states and triggers actions', (
      tester,
    ) async {
      var created = false;
      var retried = false;

      await tester.pumpWidget(
        _wrapWithTheme(
          SingleChildScrollView(
            child: Column(
              children: <Widget>[
                ThamrinEmptyState(
                  title: 'No Data',
                  description: 'Nothing here yet.',
                  actionLabel: 'Add Item',
                  onAction: () => created = true,
                ),
                ThamrinErrorState(
                  description: 'Network offline.',
                  onRetry: () => retried = true,
                ),
              ],
            ),
          ),
        ),
      );

      await tester.tap(find.text('Add Item'));
      await tester.tap(find.text('Retry'));
      expect(created, isTrue);
      expect(retried, isTrue);
    });
  });

  group('ThamrinDialog & showThamrinConfirmDialog', () {
    testWidgets(
      'renders scrollable dialog safely on narrow screen and returns bool',
      (tester) async {
        tester.view.physicalSize = const Size(320, 480);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        bool? result;

        await tester.pumpWidget(
          _wrapWithTheme(
            Builder(
              builder: (context) => ThamrinButton(
                label: 'Open Confirm',
                onPressed: () async {
                  result = await showThamrinConfirmDialog(
                    context: context,
                    title: 'Delete Record',
                    message: List<String>.filled(
                      20,
                      'Confirm long content line',
                    ).join(' '),
                    confirmLabel: 'Delete',
                    destructive: true,
                  );
                },
              ),
            ),
          ),
        );

        await tester.tap(find.text('Open Confirm'));
        await tester.pumpAndSettle();

        expect(find.text('Delete Record'), findsOneWidget);
        expect(tester.takeException(), isNull);

        await tester.tap(find.text('Delete'));
        await tester.pumpAndSettle();
        expect(result, isTrue);
      },
    );
  });

  group('ThamrinAdaptiveScaffold & ThamrinPageHeader', () {
    testWidgets(
      'switches NavigationBar (<600dp) to NavigationRail (>=600dp) while preserving state',
      (tester) async {
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        var selected = 0;

        Widget buildApp() {
          return MaterialApp(
            theme: ThamrinTheme.light(),
            home: StatefulBuilder(
              builder: (context, setState) => ThamrinAdaptiveScaffold(
                selectedIndex: selected,
                onDestinationSelected: (idx) => setState(() => selected = idx),
                destinations: const <ThamrinNavDestination>[
                  ThamrinNavDestination(
                    label: 'Home',
                    icon: Icon(Icons.home_outlined),
                  ),
                  ThamrinNavDestination(
                    label: 'Orders',
                    icon: Icon(Icons.list_alt),
                  ),
                ],
                body: const Column(
                  children: <Widget>[
                    ThamrinPageHeader(
                      title: 'Sales Inquiries',
                      subtitle: 'Active pipeline',
                      actions: <Widget>[
                        ThamrinBadge(
                          label: 'Live',
                          variant: ThamrinBadgeVariant.success,
                        ),
                      ],
                    ),
                    Expanded(child: _StatefulCounterBody()),
                  ],
                ),
              ),
            ),
          );
        }

        // 1. Compact (<600dp): NavigationBar visible, NavigationRail absent.
        tester.view.physicalSize = const Size(400, 800);
        await tester.pumpWidget(buildApp());
        expect(find.byType(NavigationBar), findsOneWidget);
        expect(find.byType(NavigationRail), findsNothing);
        expect(tester.takeException(), isNull);

        await tester.tap(find.text('Increment'));
        await tester.pump();
        expect(find.text('Count: 1'), findsOneWidget);

        // 2. Medium (600-839dp): NavigationRail (not extended) visible, state preserved.
        tester.view.physicalSize = const Size(700, 900);
        await tester.pumpWidget(buildApp());
        expect(find.byType(NavigationBar), findsNothing);
        final mediumRail = tester.widget<NavigationRail>(
          find.byType(NavigationRail),
        );
        expect(mediumRail.extended, isFalse);
        expect(find.text('Count: 1'), findsOneWidget);

        // 3. Expanded (>=840dp): NavigationRail extended, state preserved.
        tester.view.physicalSize = const Size(1024, 900);
        await tester.pumpWidget(buildApp());
        final expandedRail = tester.widget<NavigationRail>(
          find.byType(NavigationRail),
        );
        expect(expandedRail.extended, isTrue);
        expect(find.text('Count: 1'), findsOneWidget);

        // 4. Back to Compact: state still preserved.
        tester.view.physicalSize = const Size(360, 800);
        await tester.pumpWidget(buildApp());
        expect(find.byType(NavigationBar), findsOneWidget);
        expect(find.text('Count: 1'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
