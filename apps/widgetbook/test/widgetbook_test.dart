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

    await tester.tap(find.text('Colors & Brand Palettes'));
    await tester.pumpAndSettle();

    expect(find.text('Active Theme Tokens'), findsOneWidget);
    expect(find.text('thamrin'), findsWidgets);
    expect(find.text('mypimclub'), findsOneWidget);

    // Open Addons tab, then switch theme to MyPIM Club (Dark).
    await tester.tap(find.text('Addons'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Thamrin (Light)'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('MyPIM Club (Dark)').last);
    await tester.pumpAndSettle();

    expect(find.text('Brand Gradient'), findsOneWidget);
  });

  testWidgets(
    'Widgetbook renders ThamrinAdaptiveScaffold across ADR-0009 viewports',
    (tester) async {
      _setDesktopViewport(tester);

      await tester.pumpWidget(const ThamrinWidgetbookApp());
      await tester.pumpAndSettle();

      await tester.tap(find.text('ThamrinAdaptiveScaffold'));
      await tester.pumpAndSettle();

      expect(find.text('Thamrin Adaptive Shell'), findsOneWidget);

      // Open Addons tab, select Compact Phone (360x800) viewport and verify NavigationBar appears.
      await tester.tap(find.text('Addons'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('None'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Compact Phone (360x800)').last);
      await tester.pumpAndSettle();

      expect(find.byType(NavigationBar), findsOneWidget);
      expect(find.byType(NavigationRail), findsNothing);
      expect(find.text('Window Size Class: compact'), findsOneWidget);

      // Switch to Medium Foldable (720x960) viewport and verify NavigationRail appears.
      await tester.tap(find.text('Compact Phone (360x800)').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Medium Foldable (720x960)').last);
      await tester.pumpAndSettle();

      expect(find.byType(NavigationRail), findsOneWidget);
      expect(find.byType(NavigationBar), findsNothing);
      expect(find.text('Window Size Class: medium'), findsOneWidget);

      // Switch to Expanded Tablet (1024x768) viewport and verify extended NavigationRail.
      await tester.tap(find.text('Medium Foldable (720x960)').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Expanded Tablet (1024x768)').last);
      await tester.pumpAndSettle();

      final expandedRail = tester.widget<NavigationRail>(
        find.byType(NavigationRail),
      );
      expect(expandedRail.extended, isTrue);
      expect(find.text('Window Size Class: expanded'), findsOneWidget);
    },
  );

  testWidgets('Widgetbook opens ThamrinDialog and showThamrinConfirmDialog', (
    tester,
  ) async {
    _setDesktopViewport(tester);

    await tester.pumpWidget(const ThamrinWidgetbookApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('showThamrinConfirmDialog'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Open Destructive Confirm'));
    await tester.pumpAndSettle();

    expect(find.byType(ThamrinDialog), findsOneWidget);
    expect(find.text('Delete Inquiry?'), findsOneWidget);

    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();

    expect(find.text('Outcome: confirmed (true)'), findsOneWidget);
  });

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
