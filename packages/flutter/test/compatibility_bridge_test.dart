// Exercises legacy `flutter/material.dart` widgets through the bridge.
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart' as legacy;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:thamrin_theme/thamrin_theme.dart';

Color? _iconColor(WidgetTester tester, Finder iconButton) {
  final richText = tester.widget<RichText>(
    find.descendant(of: iconButton, matching: find.byType(RichText)),
  );
  return richText.text.style?.color;
}

Widget _app(ThemeData theme, Widget home) {
  return MaterialApp(
    theme: theme,
    builder: (context, child) => ThamrinCompatibilityBridge(child: child!),
    home: home,
  );
}

void main() {
  group('ThamrinCompatibilityBridge', () {
    for (final (name, theme) in <(String, ThemeData)>[
      ('light', ThamrinTheme.light()),
      ('dark', ThamrinTheme.dark()),
      ('yamaha light', ThamrinTheme.light(brand: ThamrinBrand.yamaha)),
    ]) {
      testWidgets(
        '$name: material_ui IconButton variants keep M3 color roles',
        (tester) async {
          await tester.pumpWidget(
            _app(
              theme,
              Scaffold(
                body: Column(
                  children: <Widget>[
                    IconButton.filled(
                      key: const Key('filled'),
                      onPressed: () {},
                      icon: const Icon(Icons.close),
                    ),
                    IconButton.filledTonal(
                      key: const Key('tonal'),
                      onPressed: () {},
                      icon: const Icon(Icons.edit),
                    ),
                    IconButton(
                      key: const Key('standard'),
                      onPressed: () {},
                      icon: const Icon(Icons.more_vert),
                    ),
                  ],
                ),
              ),
            ),
          );

          final scheme = theme.colorScheme;
          expect(
            _iconColor(tester, find.byKey(const Key('filled'))),
            scheme.onPrimary,
          );
          expect(
            _iconColor(tester, find.byKey(const Key('tonal'))),
            scheme.onSecondaryContainer,
          );
          expect(
            _iconColor(tester, find.byKey(const Key('standard'))),
            scheme.onSurfaceVariant,
          );
        },
      );
    }

    testWidgets('legacy widgets resolve Thamrin component themes', (
      tester,
    ) async {
      final theme = ThamrinTheme.light();
      late legacy.ThemeData legacyTheme;

      await tester.pumpWidget(
        _app(
          theme,
          Scaffold(
            body: Builder(
              builder: (context) {
                legacyTheme = legacy.Theme.of(context);
                // Legacy ink/input widgets require a legacy Material ancestor.
                return legacy.Material(
                  type: legacy.MaterialType.transparency,
                  child: Column(
                    children: <Widget>[
                      legacy.ElevatedButton(
                        onPressed: () {},
                        child: const Text('Legacy elevated'),
                      ),
                      const legacy.TextField(
                        decoration: legacy.InputDecoration(labelText: 'Legacy'),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      );

      final scheme = theme.colorScheme;
      expect(legacyTheme.colorScheme.primary, scheme.primary);
      expect(legacyTheme.colorScheme.outline, scheme.outline);
      expect(legacyTheme.colorScheme.outlineVariant, scheme.outlineVariant);
      expect(
        legacyTheme.colorScheme.surfaceContainerHigh,
        scheme.surfaceContainerHigh,
      );
      expect(
        legacyTheme.scaffoldBackgroundColor,
        theme.scaffoldBackgroundColor,
      );
      expect(legacyTheme.disabledColor, theme.disabledColor);
      expect(legacyTheme.dialogTheme.backgroundColor, scheme.surface);
      expect(legacyTheme.dialogTheme.surfaceTintColor, Colors.transparent);
      expect(legacyTheme.appBarTheme.backgroundColor, scheme.surface);
      expect(legacyTheme.cardTheme.color, scheme.surface);
      expect(
        (legacyTheme.cardTheme.shape! as legacy.RoundedRectangleBorder)
            .side
            .color,
        scheme.outlineVariant,
      );
      expect(legacyTheme.textTheme.bodyMedium?.fontFamily, 'Inter');
      expect(
        identical(legacyTheme.iconTheme.color, theme.iconTheme.color),
        isTrue,
      );

      final enabled =
          legacyTheme.inputDecorationTheme.enabledBorder!
              as legacy.OutlineInputBorder;
      expect(enabled.borderSide.color, scheme.outline);
      expect(enabled.borderSide.width, 1.5);
      expect(
        enabled.borderRadius,
        BorderRadius.circular(ThamrinTokens.radiusField),
      );
      final focused =
          legacyTheme.inputDecorationTheme.focusedBorder!
              as legacy.OutlineInputBorder;
      expect(focused.borderSide.color, scheme.primary);
      expect(focused.borderSide.width, 2.0);

      const enabledStates = <WidgetState>{};
      expect(
        legacyTheme.elevatedButtonTheme.style?.backgroundColor?.resolve(
          enabledStates,
        ),
        scheme.surface,
      );
      expect(
        legacyTheme.textButtonTheme.style?.foregroundColor?.resolve(
          enabledStates,
        ),
        scheme.primary,
      );
      expect(
        legacyTheme.filledButtonTheme.style?.shape?.resolve(enabledStates),
        isA<RoundedRectangleBorder>(),
      );
      expect(legacyTheme.iconButtonTheme.style?.foregroundColor, isNull);

      final legacyMaterial = tester.widget<legacy.Material>(
        find
            .descendant(
              of: find.byType(legacy.ElevatedButton),
              matching: find.byType(legacy.Material),
            )
            .first,
      );
      expect(legacyMaterial.color, scheme.surface);
    });

    for (final brand in ThamrinBrand.values) {
      for (final theme in <ThemeData>[
        ThamrinTheme.light(brand: brand),
        ThamrinTheme.dark(brand: brand),
      ]) {
        final mode = theme.brightness.name;
        test('${brand.name} $mode: legacy input borders match modern', () {
          final legacyTheme = ThamrinCompatibilityBridge.legacyThemeOf(theme);
          final scheme = theme.colorScheme;
          final input = legacyTheme.inputDecorationTheme;
          expect(legacyTheme.colorScheme.outline, scheme.outline);
          for (final (border, color, width)
              in <(legacy.InputBorder?, Color, double)>[
                (input.border, scheme.outline, 1.5),
                (input.enabledBorder, scheme.outline, 1.5),
                (input.focusedBorder, scheme.primary, 2.0),
                (input.errorBorder, scheme.error, 1.5),
                (input.focusedErrorBorder, scheme.error, 2.0),
              ]) {
            final side = (border! as legacy.OutlineInputBorder).borderSide;
            expect(side.color, color);
            expect(side.width, width);
          }
        });
      }
    }

    test('legacyThemeOf caches per modern ThemeData instance', () {
      final theme = ThamrinTheme.light();
      expect(
        identical(
          ThamrinCompatibilityBridge.legacyThemeOf(theme),
          ThamrinCompatibilityBridge.legacyThemeOf(theme),
        ),
        isTrue,
      );
      expect(
        ThamrinCompatibilityBridge.legacyThemeOf(ThamrinTheme.dark())
            .colorScheme
            .brightness,
        Brightness.dark,
      );
    });
  });
}
