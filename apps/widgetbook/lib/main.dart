import 'package:material_ui/material_ui.dart' as mui;
import 'package:thamrin_theme/thamrin_theme.dart';
import 'package:widgetbook/widgetbook.dart';

import 'src/component_use_cases.dart';
import 'src/tokens_use_cases.dart';

void main() {
  mui.runApp(const ThamrinWidgetbookApp());
}

/// Catalog application showcasing [thamrin_theme] tokens and Phase 2 widgets
/// across all verified brands and ADR-0009 adaptive viewports.
class ThamrinWidgetbookApp extends mui.StatelessWidget {
  const ThamrinWidgetbookApp({super.key});

  /// Preset ADR-0009 viewports covering Compact (<600dp), Medium (600–839dp),
  /// and Expanded (>=840dp) breakpoints.
  static final List<ViewportData> adaptiveViewports = <ViewportData>[
    Viewports.none,
    const ViewportData(
      name: 'Compact Phone (360x800)',
      width: 360,
      height: 800,
      pixelRatio: 3,
      platform: mui.TargetPlatform.android,
    ),
    const ViewportData(
      name: 'Medium Foldable (720x960)',
      width: 720,
      height: 960,
      pixelRatio: 2.5,
      platform: mui.TargetPlatform.android,
    ),
    const ViewportData(
      name: 'Expanded Tablet (1024x768)',
      width: 1024,
      height: 768,
      pixelRatio: 2,
      platform: mui.TargetPlatform.android,
    ),
    IosViewports.iPhone13,
    IosViewports.iPadAir4,
  ];

  @override
  mui.Widget build(mui.BuildContext context) {
    return Widgetbook(
      appBuilder: (context, child) {
        return mui.MaterialApp(
          debugShowCheckedModeBanner: false,
          home: mui.Material(child: child),
        );
      },
      directories: <WidgetbookNode>[
        buildTokensFolder(),
        buildComponentsFolder(),
      ],
      addons: <WidgetbookAddon<dynamic>>[
        ThemeAddon<mui.ThemeData>(
          themes: <WidgetbookTheme<mui.ThemeData>>[
            WidgetbookTheme<mui.ThemeData>(
              name: 'Thamrin (Light)',
              data: ThamrinTheme.light(),
            ),
            WidgetbookTheme<mui.ThemeData>(
              name: 'Yamaha (Light)',
              data: ThamrinTheme.light(brand: ThamrinBrand.yamaha),
            ),
            WidgetbookTheme<mui.ThemeData>(
              name: 'Honda (Light)',
              data: ThamrinTheme.light(brand: ThamrinBrand.honda),
            ),
            WidgetbookTheme<mui.ThemeData>(
              name: 'MyPIM Club (Dark)',
              data: ThamrinTheme.fromBrand(ThamrinBrand.mypimclub),
            ),
          ],
          themeBuilder: (context, theme, child) {
            return mui.Theme(
              data: theme,
              child: mui.ColoredBox(
                color: theme.scaffoldBackgroundColor,
                child: mui.DefaultTextStyle(
                  style: theme.textTheme.bodyMedium ?? const mui.TextStyle(),
                  child: child,
                ),
              ),
            );
          },
        ),
        ViewportAddon(adaptiveViewports),
        TextScaleAddon(min: 0.85, max: 2.0),
      ],
    );
  }
}
