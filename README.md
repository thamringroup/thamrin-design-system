# thamrin-design-system

Thamrin Group Design System (ADR-0012): single source of truth for **colors, typography, spacing, radii, elevation, ADR-0009 adaptive breakpoints, and shared UI components**, compiled from W3C Design Tokens (`tokens/`) via Style Dictionary v4 for **Web** (React + Tailwind CSS v4 + daisyUI 5) and **Flutter** (`material_ui` + ADR-0009).

---

## Web Usage (React Router / Tailwind CSS v4 + daisyUI 5)

### Install

Install directly from a pinned Git tag:

```bash
pnpm add github:thamringroup/thamrin-design-system#v0.3.2
```

> `react` and `react-dom` (`^18.0.0 || ^19.0.0`) are optional `peerDependencies`. CSS-only and TypeScript-token-only consumers do not need React installed.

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

### React Components (`@thamringroup/design-system/react`)

Available components:

- `ThamrinButton` — `primary`, `secondary`, `outline`, `ghost`, `error`/`destructive` variants; `sm`/`md`/`lg` sizes; `loading` spinner and semantic `--color-disabled` support
- `ThamrinInput` — label, hint, accessible `role="alert"` error, `prefix`/`suffix` adornments, `disabled` and `readOnly` states
- `ThamrinCard` — token-backed radius/elevation, header (`title`, `subtitle`, `actions`), `footer`, and keyboard-accessible interactive variant
- `ThamrinBadge` — `neutral`, `info`, `success`, `warning`, `error` semantic variants with `sm`/`md` sizes and `outline` mode
- `ThamrinEmptyState`, `ThamrinErrorState` — icon, title, description, primary/retry actions
- `ThamrinDialog`, `ThamrinConfirmDialog` — accessible modal dialogs (`Escape`/backdrop dismissal, scrollable body)
- `ThamrinPageHeader`, `ThamrinAppShell` — responsive shell using ADR-0009 `expanded:` (`840px`) drawer breakpoint and custom `renderNavLink` support for React Router

```tsx
import {
    ThamrinAppShell,
    ThamrinBadge,
    ThamrinButton,
    ThamrinCard,
    ThamrinConfirmDialog,
    ThamrinInput,
    ThamrinPageHeader,
} from "@thamringroup/design-system/react";

export function ExamplePage() {
    return (
        <ThamrinAppShell
            brand="Thamrin Portal"
            navItems={[{ id: "home", label: "Dashboard", href: "/", active: true }]}
        >
            <ThamrinPageHeader
                title="Sales Inquiries"
                subtitle="Active pipeline"
                actions={<ThamrinButton size="sm">New Inquiry</ThamrinButton>}
            />
            <ThamrinCard title="Lead Details" actions={<ThamrinBadge variant="success">Active</ThamrinBadge>}>
                <ThamrinInput label="Customer Name" placeholder="Enter full name" />
            </ThamrinCard>
        </ThamrinAppShell>
    );
}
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
            ref: v0.3.2
            path: packages/flutter
```

> **Compatibility note (`package:material_ui` vs `package:flutter/material.dart`):** `thamrin_theme` targets Dart `>=3.13.0 <4.0.0`, Flutter `>=3.47.0`, and `material_ui: >=1.10.0 <2.0.0`. Apps already using `package:material_ui/material_ui.dart` (such as `salesinquiries`) adopt `thamrin_theme` directly. Apps still importing `package:flutter/material.dart` (such as `driver`) must migrate UI imports to `package:material_ui/material_ui.dart` (and wrap any remaining legacy third-party widgets in `ThamrinCompatibilityBridge`, see below) because `ThemeData` and `MaterialApp` from `material_ui` are distinct from legacy `flutter/material.dart`.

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

### Color Roles & Contrast

- `colorScheme.outline` is the field border: `base-content` mixed into `base-100` (80% light, 70% dark; `#4C545F` in light mode), exposed as `ThamrinTheme.fieldBorder(palette)` and the web `--color-field-border` token. It is >= 6:1 against `surface`, every `surfaceContainer*` role, and `dialogTheme.backgroundColor` for every brand in light and dark mode. Use it for interactive control borders (text fields, outline buttons).
- `colorScheme.outlineVariant` is the decorative hairline (`base-300` / `#E4E6EB` in light mode, seeded in dark mode). Use it for card, dialog, and header borders and dividers.
- `surfaceContainerLowest` and `surfaceContainerHigh` map to `base-100`, `surfaceContainerLow` to `base-200`, `surfaceContainer` and `surfaceContainerHighest` to `base-300`. Stock `AlertDialog`, `SimpleDialog`, and date pickers render on `base-100`, like `ThamrinDialog`.
- `inputDecorationTheme` and `ThamrinTextField` use `outline` (1.5 dp) unfocused, `primary` (2 dp) focused, `error` (1.5 dp / 2 dp focused) for errors, and a muted disabled border.

### Legacy `flutter/material` Widgets (`ThamrinCompatibilityBridge`)

Use `ThamrinCompatibilityBridge` instead of `material_ui`'s `MaterialUiCompatibilityBridge`:

```dart
MaterialApp(
  theme: ThamrinTheme.light(),
  builder: (context, child) => ThamrinCompatibilityBridge(child: child!),
  home: const HomePage(),
);
```

The bridge maps the Thamrin `ThemeData` (color scheme, text theme, icon theme, and the app bar, card, dialog, input, filled/elevated/outlined/text/icon button themes) to a legacy `ThemeData`. It also forwards the modern `iconTheme`, which keeps `material_ui` `IconButton.filled` on `onPrimary` (with `MaterialUiCompatibilityBridge` it renders black87). `ThamrinCompatibilityBridge.legacyThemeOf(theme)` returns the mapped legacy `ThemeData` directly (see [ADR-0001](docs/adr/0001-thamrin-compatibility-bridge.md)).

### Flutter Components (`package:thamrin_theme/components.dart`)

Phase 2 widgets are available from `package:thamrin_theme/components.dart` (and re-exported by `package:thamrin_theme/thamrin_theme.dart`):

- `ThamrinButton` (`ThamrinButtonVariant`, `ThamrinButtonSize`)
- `ThamrinTextField`
- `ThamrinCard` (`ThamrinCardElevation`)
- `ThamrinBadge` (`ThamrinBadgeVariant`, `ThamrinBadgeSize`)
- `ThamrinEmptyState`, `ThamrinErrorState`
- `ThamrinDialog`, `showThamrinDialog`, `showThamrinConfirmDialog` (ADR-0009 constraint-safe scrollable dialogs)
- `ThamrinPageHeader`, `ThamrinNavDestination`, `ThamrinAdaptiveScaffold` (ADR-0009 `LayoutBuilder` switch from `NavigationBar` `<600dp` to `NavigationRail` `>=600dp`, preserving body widget state)

```dart
import 'package:material_ui/material_ui.dart';
import 'package:thamrin_theme/components.dart';
import 'package:thamrin_theme/thamrin_theme.dart';

Widget buildShell(BuildContext context, int index, ValueChanged<int> onSelect) {
  return ThamrinAdaptiveScaffold(
    selectedIndex: index,
    onDestinationSelected: onSelect,
    destinations: const <ThamrinNavDestination>[
      ThamrinNavDestination(label: 'Home', icon: Icon(Icons.home_outlined)),
      ThamrinNavDestination(label: 'Orders', icon: Icon(Icons.list_alt)),
    ],
    body: Column(
      children: <Widget>[
        const ThamrinPageHeader(
          title: 'Sales Inquiries',
          subtitle: 'Active pipeline',
          actions: <Widget>[
            ThamrinBadge(label: 'Live', variant: ThamrinBadgeVariant.success),
          ],
        ),
        Expanded(
          child: Center(
            child: ThamrinButton(
              label: 'Confirm Action',
              onPressed: () => showThamrinConfirmDialog(
                context: context,
                title: 'Confirm',
                message: 'Proceed with submission?',
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
```

A lightweight preview gallery app lives under [`packages/flutter/example/`](packages/flutter/example/lib/main.dart).

---

## Interactive Catalogs (Storybook & Widgetbook)

Both catalogs live in isolated workspace apps (`apps/storybook/` and `apps/widgetbook/`) so consumer installs (`@thamringroup/design-system` and `thamrin_theme`) remain free of catalog dependencies.

### Web Storybook (`apps/storybook/`)

Includes a brand toolbar switcher (`thamrin`, `yamaha`, `honda`, `mypimclub`), W3C design token docs, and interactive stories for all Phase 2 React components:

```bash
pnpm storybook          # Start local Storybook dev server on http://localhost:6006
pnpm build:storybook    # Build static Storybook to apps/storybook/storybook-static/
```

### Flutter Widgetbook (`apps/widgetbook/`)

Showcases `thamrin_theme` tokens and all Phase 2 widgets across all 4 brand themes, ADR-0009 adaptive viewports (`<600dp`, `600–839dp`, `>=840dp`), and text scaling. Flutter Web support is configured under `apps/widgetbook/web/`:

```bash
cd apps/widgetbook
flutter pub get
flutter run -d chrome   # Start local Widgetbook on Flutter Web (or: fvm flutter run -d chrome)
flutter build web       # Build static Widgetbook bundle to apps/widgetbook/build/web/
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
pnpm build:storybook
```

Flutter checks:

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
