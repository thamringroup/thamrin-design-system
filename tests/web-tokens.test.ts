import { existsSync, readFileSync } from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { describe, expect, it } from "vitest";
import {
    thamrinBreakpoints,
    thamrinRadius,
    thamrinSpacing,
    thamrinTheme,
    thamrinTokens,
    thamrinTypography,
} from "../packages/web/dist/tokens.js";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT_DIR = path.resolve(__dirname, "..");
const WEB_DIST_DIR = path.join(ROOT_DIR, "packages", "web", "dist");

function contrast(a: string, b: string): number {
    const luminance = (hex: string) => {
        const [r, g, bl] = [1, 3, 5].map((i) => {
            const c = Number.parseInt(hex.slice(i, i + 2), 16) / 255;
            return c <= 0.04045 ? c / 12.92 : ((c + 0.055) / 1.055) ** 2.4;
        });
        return 0.2126 * r + 0.7152 * g + 0.0722 * bl;
    };
    const [hi, lo] = [luminance(a), luminance(b)].sort((x, y) => y - x);
    return (hi + 0.05) / (lo + 0.05);
}

describe("Thamrin Web Design Tokens", () => {
    it("matches thamrin-web-template corporate palette and radii", () => {
        expect(thamrinTheme.name).toBe("thamrin");
        expect(thamrinTheme.colorScheme).toBe("light");
        expect(thamrinTheme.colors.primary).toBe("#0f6cbd");
        expect(thamrinTheme.colors.secondary).toBe("#12239e");
        expect(thamrinTheme.colors.accent).toBe("#118dff");
        expect(thamrinTheme.colors.neutral).toBe("#252423");
        expect(thamrinTheme.colors.base100).toBe("#ffffff");
        expect(thamrinTheme.colors.base200).toBe("#f4f5f7");
        expect(thamrinTheme.colors.base300).toBe("#e4e6eb");
        expect(thamrinTheme.colors.baseContent).toBe("#1f2937");
        expect(thamrinTheme.colors.info).toBe("#118dff");
        expect(thamrinTheme.colors.success).toBe("#107c10");
        expect(thamrinTheme.colors.warning).toBe("#d9b300");
        expect(thamrinTheme.colors.warningContent).toBe("#252423");
        expect(thamrinTheme.colors.error).toBe("#d13438");
        expect(thamrinTheme.colors.disabled).toBe("#a9a9a9");
        expect(thamrinTheme.fontFamily.stack[0]).toBe("Inter");
        expect(thamrinTheme.gradients.brand).toBeNull();

        expect(thamrinRadius.css.selector).toBe("0.25rem");
        expect(thamrinRadius.css.field).toBe("0.25rem");
        expect(thamrinRadius.css.box).toBe("0.5rem");
        expect(thamrinRadius.px.selector).toBe(4);
        expect(thamrinRadius.px.box).toBe(8);
    });

    it("encodes 4px spacing scale, Inter font stack, and ADR-0009 breakpoints", () => {
        expect(thamrinTypography.fontFamilyStack[0]).toBe("Inter");
        expect(thamrinSpacing.px).toEqual({
            xs: 4,
            sm: 8,
            md: 16,
            lg: 24,
            xl: 32,
            xxl: 48,
        });
        expect(thamrinBreakpoints).toEqual({
            compactMax: 599,
            mediumMin: 600,
            mediumMax: 839,
            expandedMin: 840,
        });
    });

    it("inherits corporate defaults into verified brand overrides", () => {
        const yamaha = thamrinTokens.brands.yamaha;
        expect(yamaha.colors.primary).toBe("#003f73");
        expect(yamaha.colors.secondary).toBe("#001f38");
        expect(yamaha.colors.accent).toBe("#eb1928");
        expect(yamaha.colors.success).toBe("#107c10");
        expect(yamaha.colors.base100).toBe("#ffffff");

        const honda = thamrinTokens.brands.honda;
        expect(honda.colors.primary).toBe("#e61b33");
        expect(honda.colors.secondary).toBe("#5a000b");
        expect(honda.colors.neutral).toBe("#240000");

        const mypimclub = thamrinTokens.brands.mypimclub;
        expect(mypimclub.colorScheme).toBe("dark");
        expect(mypimclub.colors.primary).toBe("#d6a44d");
        expect(mypimclub.colors.base100).toBe("#000000");
        expect(mypimclub.colors.base200).toBe("#22222c");
        expect(mypimclub.colors.disabled).toBe("#757575");
        expect(mypimclub.fontFamily.stack[0]).toBe("Poppins");
        expect(mypimclub.gradients.brand).toEqual({
            css: "linear-gradient(90deg, #d6a44d 33%, #edd185 67%)",
            colors: ["#d6a44d", "#edd185"],
            stops: [0.33, 0.67],
        });
    });

    it("derives a >= 5.5:1 field border for every brand", () => {
        expect(thamrinTheme.colors.fieldBorder).toBe("#4c545f");
        expect(thamrinTokens.brands.mypimclub.colors.fieldBorder).toBe("#b3b3b3");
        for (const [name, brand] of Object.entries(thamrinTokens.brands)) {
            const { fieldBorder, base100, base200 } = brand.colors;
            expect(contrast(fieldBorder, base100), `${name} vs base-100`).toBeGreaterThanOrEqual(5.5);
            expect(contrast(fieldBorder, base200), `${name} vs base-200`).toBeGreaterThanOrEqual(5.5);
        }
    });

    it("generates Tailwind v4 @theme and daisyUI 5 CSS outputs", () => {
        const thamrinCssPath = path.join(WEB_DIST_DIR, "thamrin.css");
        const themesCssPath = path.join(WEB_DIST_DIR, "themes.css");
        const yamahaCssPath = path.join(WEB_DIST_DIR, "brands", "yamaha.css");
        const mypimclubCssPath = path.join(WEB_DIST_DIR, "brands", "mypimclub.css");

        expect(existsSync(thamrinCssPath)).toBe(true);
        expect(existsSync(themesCssPath)).toBe(true);
        expect(existsSync(yamahaCssPath)).toBe(true);
        expect(existsSync(mypimclubCssPath)).toBe(true);

        const thamrinCss = readFileSync(thamrinCssPath, "utf8");
        expect(thamrinCss).toContain('@plugin "daisyui/theme"');
        expect(thamrinCss).toContain('name: "thamrin";');
        expect(thamrinCss).toContain("default: true;");
        expect(thamrinCss).toContain("--color-primary: #0f6cbd;");
        expect(thamrinCss).toContain("--color-disabled: #a9a9a9;");
        expect(thamrinCss).toContain("--color-field-border: #4c545f;");
        expect(thamrinCss).toContain("--radius-box: 0.5rem;");
        expect(thamrinCss).toContain("@theme {");
        expect(thamrinCss).toContain("--font-sans:");
        expect(thamrinCss).toContain("--breakpoint-medium: 600px;");
        expect(thamrinCss).toContain("--breakpoint-expanded: 840px;");

        const mypimclubCss = readFileSync(mypimclubCssPath, "utf8");
        expect(mypimclubCss).toContain("--color-disabled: #757575;");
        expect(mypimclubCss).toContain("--gradient-brand: linear-gradient(90deg, #d6a44d 33%, #edd185 67%);");
        expect(mypimclubCss).toContain('[data-theme="mypimclub"]');
        expect(mypimclubCss).toContain('"Poppins"');

        const themesCss = readFileSync(themesCssPath, "utf8");
        expect(themesCss).toContain('name: "thamrin";');
        expect(themesCss).toContain('name: "yamaha";');
        expect(themesCss).toContain('name: "honda";');
        expect(themesCss).toContain('name: "mypimclub";');
        expect(themesCss).toContain('[data-theme="mypimclub"]');
        expect(themesCss).toContain("--gradient-brand: linear-gradient(90deg, #d6a44d 33%, #edd185 67%);");
    });
});
