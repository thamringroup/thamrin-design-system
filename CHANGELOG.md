# Changelog

All notable changes to this repository are documented here. Versions match the Git tags that consumers pin (`#vX.Y.Z` for pnpm, `ref: vX.Y.Z` for `flutter pub get`).

## 0.3.2

Text field borders were hard to see on low-end showroom LCDs and for older users.

### Flutter (`thamrin_theme`)

- `colorScheme.outline` is now `ThamrinTheme.fieldBorder(palette)`: `base-content` mixed into `base-100` (80% light, 70% dark). Light themes use `#4C545F` (7.7:1 on `base-100`, 7.0:1 on `base-200`); every brand and mode is >= 6:1 on all surfaces. It was the Material 3 seeded outline (`#73777F`, 4.5:1). `ThamrinButtonVariant.outline`, `OutlinedButton`, and the `elevatedButtonTheme` border pick it up too.
- `inputDecorationTheme` and `ThamrinTextField` borders are 1.5 dp unfocused (was 1 dp) and 2 dp focused (`ThamrinTextField` was 1.5 dp). `ThamrinCompatibilityBridge` forwards both to legacy `flutter/material` text fields.
- Cards, dialogs, page headers, and state views keep the `outlineVariant` hairline.

### Web

- New `--color-field-border` theme variable and `colors.fieldBorder` TypeScript token, using the same formula (`#4c545f` for light brands, `#b3b3b3` for `mypimclub`).
- `ThamrinInput` uses a 1.5px `--color-field-border` border instead of daisyUI's 20% `base-content` border. Focus, error, and disabled colors are unchanged.
- Package versions bumped to `0.3.2` to match the Git tag.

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
