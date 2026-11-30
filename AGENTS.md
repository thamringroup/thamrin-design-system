# AGENTS.md — thamrin-design-system

Central Thamrin Group Design System repository (ADR-0012). Provides W3C design tokens and compiled platform theme packages for Web (Tailwind CSS v4 + daisyUI 5) and Flutter (Material 3).

## Scope (Phase 1)

- **Tokens + Theme only:** Colors, typography (`Inter`), 4px spacing scale, radii, elevation, and ADR-0009 adaptive breakpoints (`<600`, `600–839`, `>=840`).
- **Out of scope:** Cross-platform runtime UI component libraries. Web apps use idiomatic TSX + Tailwind v4 / daisyUI 5 utility classes; Flutter apps use idiomatic Material 3 widgets.

## Public-Repo Safety Rules

This repository (`thamringroup/thamrin-design-system`) is **public** so GitHub tag consumers (`pnpm` and `flutter pub get`) resolve without registry credentials.

- **Never commit** internal URLs/endpoints, credentials, secrets, `.env` files, or proprietary/licensed media assets (logos, imagery, font binaries).
- **Never invent brand colors.** Only encode verified brand hex values from Thamrin Group repositories or official brand guidelines. New brands must live in `tokens/brands/<brand>.json` and inherit un-overridden tokens from `tokens/brands/thamrin.json` and `tokens/core/`.

## Repository Layout

- `tokens/core/` — W3C Design Tokens JSON (`colors.json`, `typography.json`, `spacing.json`, `radius.json`, `elevation.json`, `breakpoints.json`)
- `tokens/brands/` — Brand semantic overrides (`thamrin.json` corporate baseline + verified brand overrides)
- `build/build-tokens.mjs` — Style Dictionary v4 compiler generating Web CSS/TS and Flutter Dart tokens
- `packages/web/` — Generated Web CSS (`dist/thamrin.css`, `dist/themes.css`, `dist/brands/*.css`) and typed TypeScript tokens (`src/tokens.ts`, `dist/tokens.js`, `dist/tokens.d.ts`)
- `packages/flutter/` — Flutter `thamrin_theme` package (`ThamrinTokens`, `ThamrinBreakpoints`, `ThamrinTheme`, and `ThemeExtension`s)
- `tests/` — Vitest verification suite for Web token outputs

## Toolchain & Verification

- Use `pnpm` and **Biome** for JS/TS/CSS/JSON (`never` create `package-lock.json` or `yarn.lock`).
- Generated files under `packages/web/` and `packages/flutter/lib/src/generated/` are **committed** so Git-tag consumers require no build step. Always re-run `pnpm build` after editing `tokens/`.

Run before opening a PR:

```bash
pnpm build
git diff --exit-code
pnpm lint
pnpm typecheck
pnpm test
```

For Flutter:

```bash
cd packages/flutter
flutter pub get
dart format --output=none --set-exit-if-changed .
dart analyze --fatal-infos
flutter test
```
