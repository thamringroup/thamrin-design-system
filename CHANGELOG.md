# Changelog

All notable changes to this repository are documented here. Versions match the Git tags that consumers pin (`#vX.Y.Z` for pnpm, `ref: vX.Y.Z` for `flutter pub get`).

## 0.3.1 (Flutter `thamrin_theme`)

- Trimmed redundant doc and inline comments across `thamrin_theme` and its test suite; no runtime or API changes.
- Added [ADR-0001](docs/adr/0001-thamrin-compatibility-bridge.md) documenting `ThamrinCompatibilityBridge`.

## 0.3.0 (Flutter `thamrin_theme`)

Web packages are unchanged in this release.

### Added

- `ThamrinCompatibilityBridge` and `ThamrinCompatibilityBridge.legacyThemeOf(ThemeData)`, a replacement for `material_ui`'s `MaterialUiCompatibilityBridge`. It forwards the modern `iconTheme`, so `material_ui` `IconButton.filled` keeps `onPrimary` (instead of black87), and maps the Thamrin component themes to legacy `flutter/material` widgets.
- `ThemeData.dialogTheme`: `base-100` background, transparent surface tint, `radiusBox` shape with an `outlineVariant` hairline (matches `ThamrinDialog`).
- `ThemeData.textButtonTheme` (`primary` foreground, `radiusSelector` shape) and `ThemeData.iconButtonTheme` (circle shape only, Material 3 variant colors kept).
- `ThamrinButton.disabledContainerAlpha` and `ThamrinButton.disabledContentAlpha`.

### Changed

- `colorScheme.outline` keeps the Material 3 seeded outline (for example `#73777F` for `thamrin`), which meets WCAG >= 3:1 against all Thamrin surfaces. It was `base-300` (`#E4E6EB`, 1.25:1 on white and 1.02:1 on the seeded dialog surface).
- `colorScheme.outlineVariant` is `base-300` in light themes. Cards, `ThamrinCard`, `ThamrinDialog`, `ThamrinAdaptiveScaffold` / `ThamrinPageHeader`, and `ThamrinEmptyState` / `ThamrinErrorState` borders and dividers use `outlineVariant`. Text fields and `ThamrinButtonVariant.outline` keep `outline`.
- All `surfaceContainer*` roles are mapped in `light()` and `dark()`: `surfaceContainerLowest` and `surfaceContainerHigh` are `base-100`, `surfaceContainerLow` is `base-200`, `surfaceContainer` and `surfaceContainerHighest` are `base-300`. Stock dialogs no longer fall back to the seeded `#E7E8EE`.
- `inputDecorationTheme` borders: `outline` (1 dp) enabled, `primary` (2 dp) focused, `error` (1 dp / 2 dp focused) for errors, `onSurface` at 12% disabled.
- `elevatedButtonTheme`: `base-100` background, `primary` foreground, `outline` border. It no longer renders as a `base-200` chip that is nearly invisible on white.
- `ThamrinButton` disabled state: filled variants use `onSurface` at 12% with an `onSurface` 70% label (>= 4.5:1 for every brand and mode). It was a white label on `#A9A9A9` (2.35:1). Outline and ghost variants keep a transparent background with an `onSurface` 70% label and border.
- `ThamrinButton` loading state keeps the active variant colors, with the spinner in the active foreground. Taps stay blocked.

## 0.2.0

- Phase 2 Web and Flutter component library, Storybook, and Widgetbook catalogs.

## 0.1.0

- Phase 1 design tokens and Web / Flutter themes.
