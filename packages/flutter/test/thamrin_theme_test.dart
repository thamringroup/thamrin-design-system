import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:thamrin_theme/thamrin_theme.dart';

void main() {
  group('ThamrinTokens', () {
    test('matches corporate Thamrin baseline colors and radii', () {
      const palette = ThamrinTokens.thamrin;
      expect(palette.isDark, isFalse);
      expect(palette.primary, const Color(0xFF0F6CBD));
      expect(palette.secondary, const Color(0xFF12239E));
      expect(palette.accent, const Color(0xFF118DFF));
      expect(palette.neutral, const Color(0xFF252423));
      expect(palette.base100, const Color(0xFFFFFFFF));
      expect(palette.base200, const Color(0xFFF4F5F7));
      expect(palette.base300, const Color(0xFFE4E6EB));
      expect(palette.baseContent, const Color(0xFF1F2937));
      expect(palette.success, const Color(0xFF107C10));
      expect(palette.warning, const Color(0xFFD9B300));
      expect(palette.warningContent, const Color(0xFF252423));
      expect(palette.error, const Color(0xFFD13438));

      expect(ThamrinTokens.fontFamilySans, 'Inter');
      expect(ThamrinTokens.radiusSelector, 4.0);
      expect(ThamrinTokens.radiusField, 4.0);
      expect(ThamrinTokens.radiusBox, 8.0);
      expect(ThamrinTokens.spaceXs, 4.0);
      expect(ThamrinTokens.spaceMd, 16.0);
      expect(ThamrinTokens.spaceXl, 32.0);
    });

    test(
      'resolves verified brand overrides with inherited semantic defaults',
      () {
        final yamaha = ThamrinTokens.paletteFor(ThamrinBrand.yamaha);
        expect(yamaha.primary, const Color(0xFF003F73));
        expect(yamaha.secondary, const Color(0xFF001F38));
        expect(yamaha.accent, const Color(0xFFEB1928));
        expect(yamaha.success, const Color(0xFF107C10));

        final honda = ThamrinTokens.paletteFor(ThamrinBrand.honda);
        expect(honda.primary, const Color(0xFFE61B33));
        expect(honda.secondary, const Color(0xFF5A000B));
        expect(honda.neutral, const Color(0xFF240000));

        final mypimclub = ThamrinTokens.paletteFor(ThamrinBrand.mypimclub);
        expect(mypimclub.isDark, isTrue);
        expect(mypimclub.primary, const Color(0xFFD6A44D));
        expect(mypimclub.base100, const Color(0xFF000000));
        expect(mypimclub.base200, const Color(0xFF22222C));
      },
    );
  });

  group('ThamrinBreakpoints', () {
    test('classifies ADR-0009 compact, medium, and expanded widths', () {
      expect(ThamrinBreakpoints.fromWidth(360), ThamrinWindowSizeClass.compact);
      expect(ThamrinBreakpoints.fromWidth(599), ThamrinWindowSizeClass.compact);
      expect(ThamrinBreakpoints.fromWidth(600), ThamrinWindowSizeClass.medium);
      expect(ThamrinBreakpoints.fromWidth(839), ThamrinWindowSizeClass.medium);
      expect(
        ThamrinBreakpoints.fromWidth(840),
        ThamrinWindowSizeClass.expanded,
      );
      expect(
        ThamrinBreakpoints.fromWidth(1280),
        ThamrinWindowSizeClass.expanded,
      );

      expect(ThamrinWindowSizeClass.compact.isCompact, isTrue);
      expect(ThamrinWindowSizeClass.medium.isMedium, isTrue);
      expect(ThamrinWindowSizeClass.expanded.isExpanded, isTrue);
    });
  });

  group('ThamrinTheme & ThemeExtensions', () {
    test('light() configures Material 3 ThemeData and ThemeExtensions', () {
      final theme = ThamrinTheme.light();
      expect(theme.useMaterial3, isTrue);
      expect(theme.brightness, Brightness.light);
      expect(theme.colorScheme.primary, const Color(0xFF0F6CBD));
      expect(theme.colorScheme.secondary, const Color(0xFF12239E));
      expect(theme.colorScheme.surface, const Color(0xFFFFFFFF));

      final colors = theme.extension<ThamrinSemanticColors>();
      final spacing = theme.extension<ThamrinSpacing>();
      final radius = theme.extension<ThamrinRadius>();

      expect(colors, isNotNull);
      expect(colors!.success, const Color(0xFF107C10));
      expect(colors.warning, const Color(0xFFD9B300));
      expect(colors.error, const Color(0xFFD13438));

      expect(spacing, isNotNull);
      expect(spacing!.xs, 4.0);
      expect(spacing.sm, 8.0);
      expect(spacing.md, 16.0);
      expect(spacing.lg, 24.0);
      expect(spacing.xl, 32.0);
      expect(spacing.xxl, 48.0);

      expect(radius, isNotNull);
      expect(radius!.selector, 4.0);
      expect(radius.field, 4.0);
      expect(radius.box, 8.0);
      expect(radius.boxBorderRadius, BorderRadius.circular(8.0));
    });

    test('fromBrand() selects native brightness for dark-first brand', () {
      final mypimTheme = ThamrinTheme.fromBrand(ThamrinBrand.mypimclub);
      expect(mypimTheme.brightness, Brightness.dark);
      expect(mypimTheme.colorScheme.primary, const Color(0xFFD6A44D));
      expect(mypimTheme.scaffoldBackgroundColor, const Color(0xFF000000));

      final mypimLight = ThamrinTheme.light(brand: ThamrinBrand.mypimclub);
      expect(mypimLight.brightness, Brightness.light);
      expect(mypimLight.colorScheme.primary, const Color(0xFFD6A44D));
      expect(mypimLight.colorScheme.surface, const Color(0xFFFFFFFF));
    });

    testWidgets(
      'BuildContext extensions resolve theme tokens and breakpoints',
      (tester) async {
        late ThamrinSemanticColors resolvedColors;
        late ThamrinSpacing resolvedSpacing;
        late ThamrinRadius resolvedRadius;
        late ThamrinWindowSizeClass resolvedSize;

        tester.view.physicalSize = const Size(700, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(
          MaterialApp(
            theme: ThamrinTheme.light(brand: ThamrinBrand.yamaha),
            home: Builder(
              builder: (context) {
                resolvedColors = context.thamrinColors;
                resolvedSpacing = context.thamrinSpacing;
                resolvedRadius = context.thamrinRadius;
                resolvedSize = context.thamrinWindowSizeClass;
                return const SizedBox.shrink();
              },
            ),
          ),
        );

        expect(resolvedColors.accent, const Color(0xFFEB1928));
        expect(resolvedSpacing.md, 16.0);
        expect(resolvedRadius.box, 8.0);
        expect(resolvedSize, ThamrinWindowSizeClass.medium);
      },
    );
  });
}
