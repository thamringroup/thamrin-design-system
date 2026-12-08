# AGENTS.md — thamrin-design-system

Central Thamrin Group Design System repository (ADR-0012). Provides W3C design tokens, compiled platform theme packages, and Phase 2 shared UI components for **Web** (React + Tailwind CSS v4 + daisyUI 5) and **Flutter** (`material_ui` + ADR-0009 adaptive layouts).

## Scope

- **Phase 1 (Tokens + Themes):** Colors, typography (`Inter`), 4px spacing scale, radii, elevation, and ADR-0009 adaptive breakpoints (`<600`, `600–839`, `>=840`).
- **Phase 2 (Component Library):** Token-driven, accessible core components on Web (`@thamringroup/design-system/react`) and Flutter (`package:thamrin_theme/components.dart`, also re-exported from `package:thamrin_theme/thamrin_theme.dart`):
    - `ThamrinButton`
    - `ThamrinInput` (Web) / `ThamrinTextField` (Flutter)
    - `ThamrinCard`
    - `ThamrinBadge`
    - `ThamrinEmptyState`, `ThamrinErrorState`
    - `ThamrinDialog`, `ThamrinConfirmDialog` (Web) / `showThamrinDialog`, `showThamrinConfirmDialog` (Flutter)
    - `ThamrinPageHeader`, `ThamrinAppShell` (Web) / `ThamrinAdaptiveScaffold` (Flutter)

## Public-Repo Safety Rules

This repository (`thamringroup/thamrin-design-system`) is **public** so GitHub tag consumers (`pnpm` and `flutter pub get`) resolve without registry credentials.

- **Never commit** internal URLs/endpoints, credentials, secrets, `.env` files, or proprietary/licensed media assets (logos, imagery, font binaries).
- **Never invent brand colors.** Only encode verified brand hex values from Thamrin Group repositories or official brand guidelines. New brands must live in `tokens/brands/<brand>.json` and inherit un-overridden tokens from `tokens/brands/thamrin.json` and `tokens/core/`.

## Repository Layout

- `tokens/core/` — W3C Design Tokens JSON (`colors.json`, `typography.json`, `spacing.json`, `radius.json`, `elevation.json`, `breakpoints.json`)
- `tokens/brands/` — Brand semantic overrides (`thamrin.json` corporate baseline + verified brand overrides)
- `build/build-tokens.mjs` — Style Dictionary v4 compiler generating Web CSS/TS and Flutter Dart tokens
- `packages/web/` — Generated Web CSS (`dist/thamrin.css`, `dist/themes.css`, `dist/brands/*.css`), typed TypeScript tokens (`src/tokens.ts`, `dist/tokens.js`, `dist/tokens.d.ts`), and React components (`src/react/*`, compiled to `dist/react/*`)
- `packages/flutter/` — Flutter `thamrin_theme` package (`ThamrinTokens`, `ThamrinBreakpoints`, `ThamrinTheme`, `ThemeExtension`s, and Phase 2 widgets under `lib/src/components/`), plus `example/` gallery app
- `apps/storybook/` — Isolated Web Storybook (`@storybook/react-vite`) workspace catalog for design tokens and React components (never add Storybook packages to root `dependencies` or `peerDependencies`)
- `apps/widgetbook/` — Isolated Flutter `widgetbook` app for `thamrin_theme` tokens, brand themes, ADR-0009 viewports, and Phase 2 widgets (never add `widgetbook` to `packages/flutter/pubspec.yaml`)
- `tests/` — Vitest verification suite for Web tokens and React components

## Toolchain & Verification

- Use `pnpm` and **Biome** for JS/TS/CSS/JSON (`never` create `package-lock.json` or `yarn.lock`).
- Generated files under `packages/web/dist/` and `packages/flutter/lib/src/generated/` are **committed** so Git-tag consumers require no build step. Always re-run `pnpm build` after editing `tokens/` or `packages/web/src/`.

Run before opening a PR:

```bash
pnpm build
git diff --exit-code
pnpm lint
pnpm typecheck
pnpm test
pnpm build:storybook
```

For Flutter:

```bash
cd packages/flutter
flutter pub get
dart format --output=none --set-exit-if-changed .
dart analyze --fatal-infos
flutter test

cd ../../apps/widgetbook
flutter pub get
dart format --output=none --set-exit-if-changed .
dart analyze --fatal-infos
flutter test
flutter build web
```
