import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:thamrin_theme/thamrin_theme.dart';

double _contrast(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final lighter = la > lb ? la : lb;
  final darker = la > lb ? lb : la;
  return (lighter + 0.05) / (darker + 0.05);
}

final List<(String, ThemeData)> _allThemes = <(String, ThemeData)>[
  for (final brand in ThamrinBrand.values) ...<(String, ThemeData)>[
    ('${brand.name} light', ThamrinTheme.light(brand: brand)),
    ('${brand.name} dark', ThamrinTheme.dark(brand: brand)),
  ],
];

Matcher _atLeast(double ratio, String reason) =>
    isA<double>().having((r) => r >= ratio, reason, isTrue);

void main() {
  group('ColorScheme outline contrast (WCAG 1.4.11)', () {
    for (final (name, theme) in _allThemes) {
      test('$name: outline >= 6:1 on every surface it borders', () {
        final scheme = theme.colorScheme;
        final dialogBg = theme.dialogTheme.backgroundColor!;
        final surfaces = <String, Color>{
          'surface': scheme.surface,
          'surfaceContainerLowest': scheme.surfaceContainerLowest,
          'surfaceContainerLow': scheme.surfaceContainerLow,
          'surfaceContainer': scheme.surfaceContainer,
          'surfaceContainerHigh': scheme.surfaceContainerHigh,
          'dialogTheme.backgroundColor': dialogBg,
        };
        for (final MapEntry(key: label, value: surface) in surfaces.entries) {
          expect(
            _contrast(scheme.outline, surface),
            _atLeast(6.0, 'outline vs $label'),
            reason: '$name outline ${scheme.outline} vs $label $surface',
          );
        }
      });

      test('$name: outlineVariant is a visible hairline distinct from '
          'outline', () {
        final scheme = theme.colorScheme;
        expect(scheme.outlineVariant, isNot(scheme.outline));
        expect(scheme.outlineVariant, isNot(scheme.surface));
        expect(
          _contrast(scheme.outlineVariant, scheme.surface),
          _atLeast(1.2, 'outlineVariant vs surface'),
        );
        expect(
          _contrast(scheme.outlineVariant, scheme.surfaceContainerLow),
          _atLeast(1.1, 'outlineVariant vs surfaceContainerLow'),
        );
      });
    }

    test('light themes map outlineVariant to base-300 and outline to the '
        'web --color-field-border', () {
      for (final brand in ThamrinBrand.values) {
        final scheme = ThamrinTheme.light(brand: brand).colorScheme;
        expect(
          scheme.outlineVariant,
          const Color(0xFFE4E6EB),
          reason: brand.name,
        );
        expect(scheme.outline.toARGB32(), 0xFF4C545F, reason: brand.name);
      }
      final pim = ThamrinTheme.fromBrand(ThamrinBrand.mypimclub).colorScheme;
      expect(pim.outline.toARGB32(), 0xFFB3B3B3);
    });
  });

  group('Surface containers', () {
    for (final (name, theme) in _allThemes) {
      test('$name: every surfaceContainer role maps to a Thamrin base', () {
        final scheme = theme.colorScheme;
        final colors = theme.extension<ThamrinSemanticColors>()!;
        expect(scheme.surfaceContainerLowest, scheme.surface);
        expect(scheme.surfaceContainerLow, colors.surfaceSubtle);
        expect(scheme.surfaceContainer, colors.surfaceMuted);
        expect(scheme.surfaceContainerHigh, scheme.surface);
        expect(scheme.surfaceContainerHighest, colors.surfaceMuted);
      });
    }

    test('light surfaceContainerHigh is base-100, not seeded #E7E8EE', () {
      final scheme = ThamrinTheme.light().colorScheme;
      expect(scheme.surfaceContainerHigh, const Color(0xFFFFFFFF));
      expect(scheme.surfaceContainerHigh, isNot(const Color(0xFFE7E8EE)));
    });
  });

  group('dialogTheme', () {
    for (final (name, theme) in _allThemes) {
      test('$name: matches ThamrinDialog surface and hairline', () {
        final dialogTheme = theme.dialogTheme;
        expect(dialogTheme.backgroundColor, theme.colorScheme.surface);
        expect(dialogTheme.backgroundColor, theme.scaffoldBackgroundColor);
        expect(dialogTheme.surfaceTintColor, Colors.transparent);
        final shape = dialogTheme.shape! as RoundedRectangleBorder;
        expect(shape.borderRadius, BorderRadius.circular(8));
        expect(shape.side.color, theme.colorScheme.outlineVariant);
      });
    }

    testWidgets('stock AlertDialog renders on base-100', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThamrinTheme.light(),
          home: const Scaffold(
            body: AlertDialog(
              title: Text('Edit'),
              content: TextField(
                decoration: InputDecoration(labelText: 'Amount'),
              ),
            ),
          ),
        ),
      );
      final material = tester.widget<Material>(
        find
            .descendant(
              of: find.byType(AlertDialog),
              matching: find.byType(Material),
            )
            .first,
      );
      expect(material.color, const Color(0xFFFFFFFF));
    });
  });

  group('inputDecorationTheme', () {
    for (final (name, theme) in _allThemes) {
      test('$name: enabled border uses accessible outline, states use M3 '
          'roles', () {
        final scheme = theme.colorScheme;
        final input = theme.inputDecorationTheme;
        final radius = BorderRadius.circular(ThamrinTokens.radiusField);

        final enabled = input.enabledBorder! as OutlineInputBorder;
        expect(enabled.borderSide.color, scheme.outline);
        expect(enabled.borderSide.width, 1.5);
        expect(enabled.borderRadius, radius);
        for (final surface in <Color>[
          scheme.surface,
          scheme.surfaceContainerLow,
          scheme.surfaceContainerHigh,
          theme.dialogTheme.backgroundColor!,
        ]) {
          expect(
            _contrast(enabled.borderSide.color, surface),
            _atLeast(6.0, 'enabledBorder vs $surface'),
          );
        }

        final border = input.border! as OutlineInputBorder;
        expect(border.borderSide.color, scheme.outline);
        expect(border.borderSide.width, 1.5);
        expect(border.borderRadius, radius);

        final focused = input.focusedBorder! as OutlineInputBorder;
        expect(focused.borderSide.color, scheme.primary);
        expect(focused.borderSide.width, 2.0);

        final error = input.errorBorder! as OutlineInputBorder;
        expect(error.borderSide.color, scheme.error);
        expect(error.borderSide.width, 1.5);
        final focusedError = input.focusedErrorBorder! as OutlineInputBorder;
        expect(focusedError.borderSide.color, scheme.error);
        expect(focusedError.borderSide.width, 2.0);

        final disabled = input.disabledBorder! as OutlineInputBorder;
        expect(
          disabled.borderSide.color,
          scheme.onSurface.withValues(alpha: 0.12),
        );
      });
    }

    for (final (name, theme) in _allThemes) {
      testWidgets('$name: ThamrinTextField uses 1.5 dp outline borders', (
        tester,
      ) async {
        final scheme = theme.colorScheme;
        await tester.pumpWidget(
          MaterialApp(
            theme: theme,
            home: const Scaffold(body: ThamrinTextField(label: 'Name')),
          ),
        );
        final decoration = tester
            .widget<TextField>(find.byType(TextField))
            .decoration!;
        for (final (border, color, width) in <(InputBorder?, Color, double)>[
          (decoration.border, scheme.outline, 1.5),
          (decoration.enabledBorder, scheme.outline, 1.5),
          (decoration.focusedBorder, scheme.primary, 2.0),
          (decoration.errorBorder, scheme.error, 1.5),
          (decoration.focusedErrorBorder, scheme.error, 2.0),
        ]) {
          final side = (border! as OutlineInputBorder).borderSide;
          expect(side.color, color);
          expect(side.width, width);
        }
      });
    }
  });

  group('Button themes', () {
    for (final (name, theme) in _allThemes) {
      test('$name: text, icon, and elevated button themes', () {
        final scheme = theme.colorScheme;
        const enabled = <WidgetState>{};
        const disabled = <WidgetState>{WidgetState.disabled};

        final text = theme.textButtonTheme.style!;
        expect(text.foregroundColor?.resolve(enabled), scheme.primary);
        expect(text.shape?.resolve(enabled), isA<RoundedRectangleBorder>());

        final icon = theme.iconButtonTheme.style!;
        expect(icon.foregroundColor, isNull);
        expect(icon.backgroundColor, isNull);
        expect(icon.iconColor, isNull);
        expect(icon.shape?.resolve(enabled), isA<CircleBorder>());

        final elevated = theme.elevatedButtonTheme.style!;
        final elevatedBg = elevated.backgroundColor!.resolve(enabled)!;
        expect(elevatedBg, scheme.surface);
        expect(elevated.foregroundColor?.resolve(enabled), scheme.primary);
        final side = elevated.side!.resolve(enabled)!;
        expect(side.color, scheme.outline);
        expect(_contrast(side.color, scheme.surface), _atLeast(6.0, 'side'));
        expect(
          elevated.side!.resolve(disabled)!.color,
          scheme.onSurface.withValues(alpha: 0.12),
        );
      });
    }
  });

  group('ThamrinButton disabled and loading colors', () {
    Future<ButtonStyle> pumpStyle(
      WidgetTester tester,
      ThemeData theme,
      ThamrinButton button,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          home: Scaffold(body: Center(child: button)),
        ),
      );
      final buttonFinder = find.byWidgetPredicate(
        (w) => w is FilledButton || w is OutlinedButton || w is TextButton,
      );
      return (tester.widget(buttonFinder) as ButtonStyleButton).style!;
    }

    const disabledStates = <WidgetState>{WidgetState.disabled};

    for (final (name, theme) in _allThemes) {
      testWidgets('$name: disabled filled label is legible (>= 4.5:1)', (
        tester,
      ) async {
        final scheme = theme.colorScheme;
        for (final variant in <ThamrinButtonVariant>[
          ThamrinButtonVariant.primary,
          ThamrinButtonVariant.secondary,
          ThamrinButtonVariant.destructive,
        ]) {
          final style = await pumpStyle(
            tester,
            theme,
            ThamrinButton(label: 'Disabled', variant: variant),
          );
          final bg = style.backgroundColor!.resolve(disabledStates)!;
          final fg = style.foregroundColor!.resolve(disabledStates)!;
          expect(bg, isNot(Colors.white));
          expect(fg, isNot(scheme.surface));
          final paintedBg = Color.alphaBlend(bg, scheme.surface);
          final paintedFg = Color.alphaBlend(fg, paintedBg);
          expect(
            _contrast(paintedFg, paintedBg),
            _atLeast(4.5, '${variant.name} disabled label'),
            reason: '$name ${variant.name}: $paintedFg on $paintedBg',
          );
        }
      });

      testWidgets('$name: disabled outline/ghost keep transparent background '
          'and >= 3:1 border/label', (tester) async {
        final scheme = theme.colorScheme;
        for (final variant in <ThamrinButtonVariant>[
          ThamrinButtonVariant.outline,
          ThamrinButtonVariant.ghost,
        ]) {
          final style = await pumpStyle(
            tester,
            theme,
            ThamrinButton(label: 'Disabled', variant: variant),
          );
          expect(
            style.backgroundColor!.resolve(disabledStates),
            Colors.transparent,
          );
          final fg = Color.alphaBlend(
            style.foregroundColor!.resolve(disabledStates)!,
            scheme.surface,
          );
          expect(
            _contrast(fg, scheme.surface),
            _atLeast(4.5, '${variant.name} disabled label'),
          );
          if (variant == ThamrinButtonVariant.outline) {
            final side = style.side!.resolve(disabledStates)!;
            expect(
              _contrast(
                Color.alphaBlend(side.color, scheme.surface),
                scheme.surface,
              ),
              _atLeast(3.0, 'outline disabled border'),
            );
            final enabledSide = style.side!.resolve(<WidgetState>{})!;
            expect(enabledSide.color, scheme.outline);
          }
        }
      });

      testWidgets(
        '$name: loading primary keeps primary colors and blocks taps',
        (tester) async {
          final scheme = theme.colorScheme;
          var taps = 0;
          final style = await pumpStyle(
            tester,
            theme,
            ThamrinButton(
              label: 'Saving',
              loading: true,
              onPressed: () => taps++,
            ),
          );

          final filled = tester.widget<FilledButton>(find.byType(FilledButton));
          expect(filled.onPressed, isNull);
          expect(filled.onLongPress, isNull);

          expect(
            style.backgroundColor!.resolve(disabledStates),
            scheme.primary,
          );
          expect(
            style.foregroundColor!.resolve(disabledStates),
            scheme.onPrimary,
          );

          final spinner = tester.widget<CircularProgressIndicator>(
            find.byType(CircularProgressIndicator),
          );
          expect(
            (spinner.valueColor! as AlwaysStoppedAnimation<Color?>).value,
            scheme.onPrimary,
          );

          final material = tester.widget<Material>(
            find
                .descendant(
                  of: find.byType(FilledButton),
                  matching: find.byType(Material),
                )
                .first,
          );
          expect(material.color, scheme.primary);

          await tester.tap(find.text('Saving'));
          await tester.pump();
          expect(taps, 0);
        },
      );
    }

    testWidgets('loading outline button spinner uses active foreground', (
      tester,
    ) async {
      final theme = ThamrinTheme.light();
      await pumpStyle(
        tester,
        theme,
        ThamrinButton(
          label: 'Saving',
          variant: ThamrinButtonVariant.outline,
          loading: true,
          onPressed: () {},
        ),
      );
      final spinner = tester.widget<CircularProgressIndicator>(
        find.byType(CircularProgressIndicator),
      );
      expect(
        (spinner.valueColor! as AlwaysStoppedAnimation<Color?>).value,
        theme.colorScheme.primary,
      );
    });
  });

  group('Decorative hairlines use outlineVariant', () {
    testWidgets('ThamrinCard and ThamrinDialog borders and dividers', (
      tester,
    ) async {
      final theme = ThamrinTheme.light();
      final variant = theme.colorScheme.outlineVariant;
      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          home: const Scaffold(
            body: Column(
              children: <Widget>[
                ThamrinCard(
                  title: 'Card',
                  footer: Text('Footer'),
                  child: Text('Body'),
                ),
                Expanded(
                  child: ThamrinDialog(
                    title: 'Dialog',
                    content: Text('Content'),
                    actions: <Widget>[Text('Action')],
                  ),
                ),
              ],
            ),
          ),
        ),
      );

      final card = tester.widget<Card>(find.byType(Card));
      expect((card.shape! as RoundedRectangleBorder).side.color, variant);

      final dialog = tester.widget<Dialog>(find.byType(Dialog));
      expect((dialog.shape! as RoundedRectangleBorder).side.color, variant);

      final dividers = tester.widgetList<Divider>(find.byType(Divider));
      expect(dividers, isNotEmpty);
      for (final divider in dividers) {
        expect(divider.color, variant);
      }
    });
  });
}
