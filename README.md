# thamrin-design-system

Thamrin Group Design System (ADR-0012): single source of truth for **colors, typography, spacing, radii, elevation, and ADR-0009 adaptive breakpoints**, compiled from W3C Design Tokens (`tokens/`) via Style Dictionary v4 for **Web** (Tailwind CSS v4 + daisyUI 5) and **Flutter** (Material 3).

> Phase 1 delivers **tokens and themes only** (no cross-platform runtime UI component library).

---

## Web Usage (React Router / Tailwind CSS v4 + daisyUI 5)

### Install

Install directly from a pinned Git tag:

```bash
pnpm add github:thamringroup/thamrin-design-system#v0.1.0
```

### CSS Setup (`app/styles/app.css`)

Default corporate `thamrin` theme:

```css
@import "tailwindcss";
@import "@thamringroup/design-system/thamrin.css";

@plugin "daisyui" {
    themes: thamrin --default;
    logs: false;
}
```

Multi-brand setup (e.g., corporate `thamrin` + `yamaha` override):

```css
@import "tailwindcss";
@import "@thamringroup/design-system/themes.css";

@plugin "daisyui" {
    themes:
        thamrin --default,
        yamaha,
        honda,
        mypimclub;
    logs: false;
}
```

### TypeScript Tokens (Charts, Canvas, SVG)

```ts
import {
    thamrinBreakpoints,
    thamrinRadius,
    thamrinSpacing,
    thamrinTheme,
    thamrinTokens,
} from "@thamringroup/design-system";

const primaryColor = thamrinTheme.colors.primary; // "#0f6cbd"
const mediumBreakpointPx = thamrinBreakpoints.mediumMin; // 600
```

---

## Flutter Usage (`thamrin_theme`)

### Install (`pubspec.yaml`)

Reference the `packages/flutter` subdirectory from a pinned Git tag:

```yaml
dependencies:
    thamrin_theme:
        git:
            url: https://github.com/thamringroup/thamrin-design-system.git
            ref: v0.1.0
            path: packages/flutter
```

### Theme & Extensions Setup

```dart
import 'package:material_ui/material_ui.dart';
import 'package:thamrin_theme/thamrin_theme.dart';

final corporateTheme = ThamrinTheme.light();
final yamahaTheme = ThamrinTheme.light(brand: ThamrinBrand.yamaha);
final mypimclubTheme = ThamrinTheme.fromBrand(
  ThamrinBrand.mypimclub,
  // Optional override when using google_fonts (no google_fonts dependency in thamrin_theme):
  // fontFamily: GoogleFonts.poppins().fontFamily,
);
```

Inside widgets, access `ThemeExtension` tokens and ADR-0009 window size classes via `BuildContext` extensions:

```dart
final spacing = context.thamrinSpacing;     // xs: 4, sm: 8, md: 16, lg: 24, xl: 32, xxl: 48
final radius = context.thamrinRadius;       // selector: 4, field: 4, box: 8
final colors = context.thamrinColors;       // accent, info, success, warning, error, disabled
final gradients = context.thamrinGradients; // optional brand gradient (e.g. mypimclub gold)
final sizeClass = context.thamrinWindowSizeClass; // compact (<600), medium (600-839), expanded (>=840)
```

---

## Multi-Brand Overrides

Core tokens live in `tokens/core/` and the corporate baseline lives in `tokens/brands/thamrin.json`. Brand files under `tokens/brands/<brand>.json` only override verified brand tokens and inherit spacing, typography, radii, elevation, breakpoints, and un-overridden semantic colors automatically.

Included verified brands:

- `thamrin` — Corporate default (`#0f6cbd` primary, `#12239e` secondary, `#118dff` accent, light)
- `yamaha` — Yamaha Thamrin (`#003f73` primary, `#001f38` secondary, `#eb1928` accent, light)
- `honda` — Honda Thamrin (`#e61b33` primary, `#5a000b` secondary, `#240000` neutral, light)
- `mypimclub` — MyPIM Club (`#d6a44d` primary gold, `#ce9811` secondary, `#edd185` accent, dark)

To add a new brand (e.g., `jaecoo` or `hino` once verified):

1. Add verified primitive colors to `tokens/core/colors.json`.
2. Create `tokens/brands/<brand>.json` overriding only `theme.meta` and the verified `theme.color` keys.
3. Run `pnpm build` and commit the generated Web and Flutter outputs.

---

## Development

```bash
pnpm install
pnpm build
pnpm lint
pnpm typecheck
pnpm test
```

Flutter checks:

```bash
cd packages/flutter
flutter pub get
dart analyze --fatal-infos
flutter test
```
