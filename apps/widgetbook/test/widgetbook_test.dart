import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:thamrin_theme/thamrin_theme.dart';
import 'package:thamrin_widgetbook/main.dart';
import 'package:widgetbook/widgetbook.dart';

void _setDesktopViewport(WidgetTester tester) {
  tester.view.devicePixelRatio = 1.0;
  tester.view.physicalSize = const Size(1440, 900);
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

Future<void> _selectTreeItem(
  WidgetTester tester,
  String label, {
  bool settle = true,
}) async {
  final finder = find.text(label).first;
  await tester.ensureVisible(finder);
  await tester.tap(finder);
  if (settle) {
    await tester.pumpAndSettle();
  } else {
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
  }
  expect(
    tester.takeException(),
    isNull,
    reason: 'Unexpected exception after selecting "$label"',
  );
}

Future<void> _selectThemeAddon(
  WidgetTester tester, {
  required String currentThemeLabel,
  required String nextThemeLabel,
}) async {
  await tester.tap(find.text(currentThemeLabel));
  await tester.pumpAndSettle();
  await tester.tap(find.text(nextThemeLabel).last);
  await tester.pumpAndSettle();
  expect(tester.takeException(), isNull);
}

Future<void> _selectViewportAddon(
  WidgetTester tester, {
  required String currentViewportLabel,
  required String nextViewportLabel,
}) async {
  await tester.tap(find.text(currentViewportLabel).last);
  await tester.pumpAndSettle();
  await tester.tap(find.text(nextViewportLabel).last);
  await tester.pumpAndSettle();
  expect(tester.takeException(), isNull);
}

void main() {
  testWidgets('ThamrinWidgetbookApp renders Foundations and Components tree', (
    tester,
  ) async {
    _setDesktopViewport(tester);

    await tester.pumpWidget(const ThamrinWidgetbookApp());
    await tester.pumpAndSettle();

    expect(find.text('Foundations'), findsOneWidget);
    expect(find.text('Design Tokens'), findsOneWidget);
    expect(find.text('Components'), findsOneWidget);
    expect(find.text('ThamrinButton'), findsOneWidget);
    expect(find.text('ThamrinTextField'), findsOneWidget);
    expect(find.text('ThamrinCard'), findsOneWidget);
    expect(find.text('ThamrinBadge'), findsOneWidget);
    expect(find.text('ThamrinEmptyState'), findsOneWidget);
    expect(find.text('ThamrinErrorState'), findsOneWidget);
    expect(find.text('ThamrinDialog'), findsOneWidget);
    expect(find.text('showThamrinConfirmDialog'), findsOneWidget);
    expect(find.text('ThamrinPageHeader'), findsOneWidget);
    expect(find.text('ThamrinAdaptiveScaffold'), findsOneWidget);
  });

  testWidgets('Widgetbook opens Design Tokens and switches themes', (
    tester,
  ) async {
    _setDesktopViewport(tester);

    await tester.pumpWidget(const ThamrinWidgetbookApp());
    await tester.pumpAndSettle();

    await _selectTreeItem(tester, 'Colors & Brand Palettes');

    expect(find.text('Active Theme Tokens'), findsOneWidget);
    expect(find.text('thamrin'), findsWidgets);
    expect(find.text('mypimclub'), findsOneWidget);

    // Open Addons tab, then switch theme to MyPIM Club (Dark).
    await tester.tap(find.text('Addons'));
    await tester.pumpAndSettle();
    await _selectThemeAddon(
      tester,
      currentThemeLabel: 'Thamrin (Light)',
      nextThemeLabel: 'MyPIM Club (Dark)',
    );

    expect(find.text('Brand Gradient'), findsOneWidget);
  });

  testWidgets(
    'Widgetbook renders all Foundations and Components use-cases cleanly',
    (tester) async {
      _setDesktopViewport(tester);

      await tester.pumpWidget(const ThamrinWidgetbookApp());
      await tester.pumpAndSettle();

      // Foundations -> Design Tokens
      await _selectTreeItem(tester, 'Colors & Brand Palettes');
      expect(find.text('Active Theme Tokens'), findsOneWidget);

      await _selectTreeItem(tester, 'Typography');
      expect(find.text('Font Scale'), findsOneWidget);
      expect(find.text('Font Weights'), findsOneWidget);

      await _selectTreeItem(tester, 'Spacing & Radius');
      expect(find.text('Semantic Spacing (4px Scale)'), findsOneWidget);
      expect(find.text('Border Radii'), findsOneWidget);

      await _selectTreeItem(tester, 'Elevation & Breakpoints');
      expect(find.text('Elevation Levels (dp)'), findsOneWidget);
      expect(find.text('ADR-0009 Window Size Class'), findsOneWidget);

      // Components -> ThamrinButton
      await _selectTreeItem(tester, 'Playground');
      final playgroundButton = find.widgetWithText(
        ThamrinButton,
        'Save Inquiry',
      );
      expect(playgroundButton, findsOneWidget);
      await tester.tap(playgroundButton);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      // All Variants & Sizes renders a loading CircularProgressIndicator, so
      // pump frames instead of waiting indefinitely for pumpAndSettle.
      await _selectTreeItem(tester, 'All Variants & Sizes', settle: false);
      expect(find.widgetWithText(ThamrinButton, 'primary'), findsOneWidget);
      expect(find.widgetWithText(ThamrinButton, 'Size md'), findsOneWidget);
      expect(find.widgetWithText(ThamrinButton, 'Loading'), findsOneWidget);
      expect(find.widgetWithText(ThamrinButton, 'Disabled'), findsOneWidget);

      // Components -> ThamrinTextField
      await _selectTreeItem(tester, 'ThamrinTextField');
      expect(
        find.widgetWithText(ThamrinTextField, 'Customer Name'),
        findsOneWidget,
      );
      expect(
        find.widgetWithText(ThamrinTextField, 'Branch Code (Read Only)'),
        findsOneWidget,
      );
      expect(
        find.widgetWithText(ThamrinTextField, 'Error State'),
        findsOneWidget,
      );
      expect(
        find.widgetWithText(ThamrinTextField, 'Disabled Field'),
        findsOneWidget,
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Customer Name'),
        'Budi Santoso',
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text('Budi Santoso'), findsOneWidget);

      // Components -> ThamrinCard
      await _selectTreeItem(tester, 'ThamrinCard');
      expect(find.text('Inquiry #INQ-2048'), findsOneWidget);
      expect(find.text('Interactive Card'), findsOneWidget);
      await tester.tap(find.text('Interactive Card'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      // Components -> ThamrinBadge
      await _selectTreeItem(tester, 'ThamrinBadge');
      expect(find.widgetWithText(ThamrinBadge, 'neutral'), findsOneWidget);
      expect(find.widgetWithText(ThamrinBadge, 'success'), findsOneWidget);
      expect(find.widgetWithText(ThamrinBadge, 'error'), findsOneWidget);

      // Components -> ThamrinEmptyState
      await _selectTreeItem(tester, 'ThamrinEmptyState');
      expect(
        find.widgetWithText(ThamrinEmptyState, 'No inquiries found'),
        findsOneWidget,
      );
      await tester.tap(find.widgetWithText(ThamrinButton, 'New Inquiry'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      // Components -> ThamrinErrorState
      await _selectTreeItem(tester, 'ThamrinErrorState');
      expect(
        find.widgetWithText(ThamrinErrorState, 'Failed to load inquiries'),
        findsOneWidget,
      );
      await tester.tap(find.widgetWithText(ThamrinButton, 'Retry'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      // Components -> ThamrinPageHeader
      await _selectTreeItem(tester, 'ThamrinPageHeader');
      expect(
        find.widgetWithText(ThamrinPageHeader, 'Sales Inquiries'),
        findsOneWidget,
      );
      await tester.tap(find.widgetWithText(ThamrinButton, 'Export'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      // Components -> ThamrinAdaptiveScaffold
      await _selectTreeItem(tester, 'ThamrinAdaptiveScaffold');
      expect(find.text('Thamrin Adaptive Shell'), findsOneWidget);
      await tester.tap(find.text('Increment'));
      await tester.pumpAndSettle();
      expect(find.text('Tab 0 · Counter preserved: 1'), findsOneWidget);
      await tester.tap(find.text('Inquiries'));
      await tester.pumpAndSettle();
      expect(find.text('Tab 1 · Counter preserved: 1'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'Widgetbook opens ThamrinDialog Modal Trigger with TextFields and zero localization errors',
    (tester) async {
      _setDesktopViewport(tester);

      await tester.pumpWidget(const ThamrinWidgetbookApp());
      await tester.pumpAndSettle();

      await _selectTreeItem(tester, 'ThamrinDialog');
      expect(find.text('Open ThamrinDialog'), findsOneWidget);

      await tester.tap(find.text('Open ThamrinDialog'));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.byType(ThamrinDialog), findsOneWidget);
      expect(find.text('Assign Sales Representative'), findsOneWidget);
      expect(find.byType(ThamrinTextField), findsNWidgets(2));
      expect(find.text('PIC Name'), findsOneWidget);
      expect(find.text('Branch Code'), findsOneWidget);
      expect(find.text('PLG-01'), findsOneWidget);
      expect(find.text('Cancel'), findsOneWidget);
      expect(find.text('Save'), findsOneWidget);

      await tester.enterText(
        find.widgetWithText(TextFormField, 'PIC Name'),
        'Siti Rahma',
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(
        find.descendant(
          of: find.byType(ThamrinDialog),
          matching: find.text('Siti Rahma'),
        ),
        findsOneWidget,
      );

      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byType(ThamrinDialog), findsNothing);

      // Re-open and dismiss via Cancel.
      await tester.tap(find.text('Open ThamrinDialog'));
      await tester.pumpAndSettle();
      expect(find.byType(ThamrinDialog), findsOneWidget);

      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byType(ThamrinDialog), findsNothing);
    },
  );

  testWidgets(
    'Widgetbook opens showThamrinConfirmDialog standard and destructive variants',
    (tester) async {
      _setDesktopViewport(tester);

      await tester.pumpWidget(const ThamrinWidgetbookApp());
      await tester.pumpAndSettle();

      await _selectTreeItem(tester, 'showThamrinConfirmDialog');

      await tester.tap(find.text('Open Standard Confirm'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byType(ThamrinDialog), findsOneWidget);
      expect(find.text('Submit Inquiry?'), findsOneWidget);

      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text('Outcome: cancelled (false)'), findsOneWidget);

      await tester.tap(find.text('Open Destructive Confirm'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byType(ThamrinDialog), findsOneWidget);
      expect(find.text('Delete Inquiry?'), findsOneWidget);

      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text('Outcome: confirmed (true)'), findsOneWidget);
    },
  );

  testWidgets(
    'Widgetbook ThamrinDialog inherits every selected ThemeAddon brand theme',
    (tester) async {
      _setDesktopViewport(tester);

      await tester.pumpWidget(const ThamrinWidgetbookApp());
      await tester.pumpAndSettle();

      await _selectTreeItem(tester, 'ThamrinDialog');
      await tester.tap(find.text('Addons'));
      await tester.pumpAndSettle();

      final brandCases = <(String, ThemeData)>[
        ('Thamrin (Light)', ThamrinTheme.light()),
        ('Yamaha (Light)', ThamrinTheme.light(brand: ThamrinBrand.yamaha)),
        ('Honda (Light)', ThamrinTheme.light(brand: ThamrinBrand.honda)),
        ('MyPIM Club (Dark)', ThamrinTheme.fromBrand(ThamrinBrand.mypimclub)),
      ];

      var currentThemeLabel = 'Thamrin (Light)';
      for (final (label, expectedTheme) in brandCases) {
        if (label != currentThemeLabel) {
          await _selectThemeAddon(
            tester,
            currentThemeLabel: currentThemeLabel,
            nextThemeLabel: label,
          );
          currentThemeLabel = label;
        }

        await tester.tap(find.text('Open ThamrinDialog'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);

        final dialogElement = tester.element(find.byType(ThamrinDialog));
        final resolvedTheme = Theme.of(dialogElement);
        expect(
          resolvedTheme.colorScheme.primary,
          expectedTheme.colorScheme.primary,
          reason: 'Dialog primary color should match $label',
        );
        expect(
          resolvedTheme.colorScheme.surface,
          expectedTheme.colorScheme.surface,
          reason: 'Dialog surface color should match $label',
        );
        expect(
          resolvedTheme.brightness,
          expectedTheme.brightness,
          reason: 'Dialog brightness should match $label',
        );

        await tester.tap(find.text('Cancel'));
        await tester.pumpAndSettle();
        expect(find.byType(ThamrinDialog), findsNothing);
      }
    },
  );

  testWidgets('Widgetbook dialogs render cleanly inside ViewportAddon presets', (
    tester,
  ) async {
    _setDesktopViewport(tester);

    await tester.pumpWidget(const ThamrinWidgetbookApp());
    await tester.pumpAndSettle();

    await _selectTreeItem(tester, 'ThamrinDialog');
    await tester.tap(find.text('Addons'));
    await tester.pumpAndSettle();

    var currentViewport = 'None';
    for (final viewportName in <String>[
      'Compact Phone (360x800)',
      'Medium Foldable (720x960)',
      'Expanded Tablet (1024x768)',
      'iPhone 13',
    ]) {
      await _selectViewportAddon(
        tester,
        currentViewportLabel: currentViewport,
        nextViewportLabel: viewportName,
      );
      currentViewport = viewportName;

      await tester.tap(find.text('Open ThamrinDialog'));
      await tester.pumpAndSettle();

      expect(
        tester.takeException(),
        isNull,
        reason: 'Dialog failed under viewport $viewportName',
      );
      expect(find.byType(ThamrinDialog), findsOneWidget);
      expect(find.text('Assign Sales Representative'), findsOneWidget);
      expect(find.byType(ThamrinTextField), findsNWidgets(2));
      if (viewportName == 'Compact Phone (360x800)') {
        // Verify dialog stays constrained inside the 360dp viewport rather than
        // escaping onto Widgetbook's outer desktop navigator.
        final dialogRect = tester.getRect(find.byType(ThamrinDialog));
        expect(dialogRect.width, lessThanOrEqualTo(360));
      }

      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byType(ThamrinDialog), findsNothing);
    }

    // Also verify showThamrinConfirmDialog under a constrained viewport.
    await _selectTreeItem(tester, 'showThamrinConfirmDialog');
    await tester.tap(find.text('Open Destructive Confirm'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('Delete Inquiry?'), findsOneWidget);

    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(find.text('Outcome: confirmed (true)'), findsOneWidget);
  });

  testWidgets(
    'Widgetbook renders ThamrinAdaptiveScaffold across ADR-0009 viewports',
    (tester) async {
      _setDesktopViewport(tester);

      await tester.pumpWidget(const ThamrinWidgetbookApp());
      await tester.pumpAndSettle();

      await _selectTreeItem(tester, 'ThamrinAdaptiveScaffold');

      expect(find.text('Thamrin Adaptive Shell'), findsOneWidget);

      // Open Addons tab, select Compact Phone (360x800) viewport and verify NavigationBar appears.
      await tester.tap(find.text('Addons'));
      await tester.pumpAndSettle();
      await _selectViewportAddon(
        tester,
        currentViewportLabel: 'None',
        nextViewportLabel: 'Compact Phone (360x800)',
      );

      expect(find.byType(NavigationBar), findsOneWidget);
      expect(find.byType(NavigationRail), findsNothing);
      expect(find.text('Window Size Class: compact'), findsOneWidget);

      // Switch to Medium Foldable (720x960) viewport and verify NavigationRail appears.
      await _selectViewportAddon(
        tester,
        currentViewportLabel: 'Compact Phone (360x800)',
        nextViewportLabel: 'Medium Foldable (720x960)',
      );

      expect(find.byType(NavigationRail), findsOneWidget);
      expect(find.byType(NavigationBar), findsNothing);
      expect(find.text('Window Size Class: medium'), findsOneWidget);

      // Switch to Expanded Tablet (1024x768) viewport and verify extended NavigationRail.
      await _selectViewportAddon(
        tester,
        currentViewportLabel: 'Medium Foldable (720x960)',
        nextViewportLabel: 'Expanded Tablet (1024x768)',
      );

      final expandedRail = tester.widget<NavigationRail>(
        find.byType(NavigationRail),
      );
      expect(expandedRail.extended, isTrue);
      expect(find.text('Window Size Class: expanded'), findsOneWidget);
    },
  );

  test('Widgetbook exports expected ADR-0009 adaptive viewport presets', () {
    final widths = ThamrinWidgetbookApp.adaptiveViewports
        .where((v) => v != Viewports.none)
        .map((v) => v.width)
        .toList();

    expect(widths.any((w) => w < ThamrinBreakpoints.mediumMin), isTrue);
    expect(
      widths.any(
        (w) =>
            w >= ThamrinBreakpoints.mediumMin &&
            w < ThamrinBreakpoints.expandedMin,
      ),
      isTrue,
    );
    expect(widths.any((w) => w >= ThamrinBreakpoints.expandedMin), isTrue);
  });
}
