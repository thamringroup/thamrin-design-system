# ADR-0001: Standardize `ThamrinCompatibilityBridge` over `MaterialUiCompatibilityBridge`

- **Date:** 2026-12-08
- **Status:** Accepted

## Context

`material_ui` `1.12.0` ships `MaterialUiCompatibilityBridge` to wrap apps in a legacy `package:flutter/material.dart` `Theme` for third-party widgets that still import legacy Material. However, `MaterialUiCompatibilityBridge` omits `iconTheme` and component themes when constructing the legacy `ThemeData`.

Legacy `Theme` therefore installs `flutter/material`'s `final Color kDefaultIconDarkColor` (`#DD000000`) into the widgets-level `IconTheme`. Because `kDefaultIconDarkColor` is `final` (not `const`) in both libraries, `material_ui`'s `IconButton.themeStyleOf` check `identical(iconTheme.color, kDefaultIconDarkColor)` returns `false` and treats the ambient color as an explicit override. As a result:

- `IconButton.filled` paints `#DD000000` instead of `colorScheme.onPrimary`.
- Standard `IconButton` loses `colorScheme.onSurfaceVariant`.
- Third-party legacy widgets (such as `search_choices` and `month_picker_dialog`) lose Thamrin component themes (`appBarTheme`, `cardTheme`, `dialogTheme`, `inputDecorationTheme`, and button themes).

## Decision

Standardize `ThamrinCompatibilityBridge` and `ThamrinCompatibilityBridge.legacyThemeOf` in `thamrin_theme` (`v0.3.0+`) as the replacement for `MaterialUiCompatibilityBridge`:

1. Forward `modernTheme.iconTheme` directly onto the legacy `ThemeData` so the icon color object preserves identity across `identical()` checks.
2. Map Thamrin color scheme, text theme, and component themes (`appBarTheme`, `cardTheme`, `dialogTheme`, `inputDecorationTheme`, `filledButtonTheme`, `elevatedButtonTheme`, `outlinedButtonTheme`, `textButtonTheme`, `iconButtonTheme`) onto the legacy `ThemeData`, cached per modern `ThemeData` instance via `Expando`.
3. Provide legacy Material, Cupertino, and Widgets localization delegates by default.

## Alternatives Considered

- **Wait for an upstream `material_ui` release:** Blocks consumer apps on an external release schedule while leaving broken `IconButton.filled` contrast and unstyled legacy third-party widgets in production.
- **Override `IconButton` colors per callsite across apps:** Duplicated and error-prone across every Thamrin Flutter app, and still leaves third-party legacy widgets unstyled.

## Consequences

- `material_ui` `IconButton` variants (`filled`, `filledTonal`, `outlined`, standard) keep their Material 3 color roles below the bridge.
- Third-party legacy widgets render with Thamrin colors, fonts, borders, and component themes.
- `compatibility_bridge.dart` maintains an explicit mapping layer that should be updated when new component themes are added to `ThamrinTheme`.

## Revisit / Sunset Condition

Revisit or deprecate `ThamrinCompatibilityBridge` once upstream `material_ui` updates `MaterialUiCompatibilityBridge` to preserve `iconTheme` identity and map component themes, or once consumer apps no longer depend on legacy `flutter/material.dart` packages.

## References

- [thamringroup/thamrin-design-system#5](https://github.com/thamringroup/thamrin-design-system/pull/5)
- [`packages/flutter/lib/src/compatibility_bridge.dart`](../../packages/flutter/lib/src/compatibility_bridge.dart)
- [`packages/flutter/test/compatibility_bridge_test.dart`](../../packages/flutter/test/compatibility_bridge_test.dart)
