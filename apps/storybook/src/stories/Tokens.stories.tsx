import type { Meta, StoryObj } from "@storybook/react-vite";
import {
    type ThamrinBrandName,
    thamrinBreakpoints,
    thamrinElevation,
    thamrinRadius,
    thamrinSpacing,
    thamrinTokens,
    thamrinTypography,
} from "@thamringroup/design-system";
import { ThamrinBadge, ThamrinCard } from "@thamringroup/design-system/react";

function TokensOverviewShowcase() {
    return (
        <div className="flex flex-col gap-6">
            <div>
                <h1 className="m-0 font-bold text-2xl">Thamrin Design Tokens</h1>
                <p className="mt-1 mb-0 text-base-content/70 text-sm">
                    W3C design tokens compiled via Style Dictionary v4 for Web (Tailwind CSS v4 + daisyUI 5) and
                    Flutter.
                </p>
            </div>
            <ColorsSection />
            <TypographySection />
            <SpacingSection />
            <RadiusAndElevationSection />
            <BreakpointsSection />
        </div>
    );
}

const BRAND_KEYS: readonly ThamrinBrandName[] = ["thamrin", "yamaha", "honda", "mypimclub"];

function ColorsSection() {
    return (
        <div className="flex flex-col gap-4">
            <h2 className="m-0 font-semibold text-lg">Brand & Semantic Color Palettes</h2>
            <div className="grid grid-cols-1 gap-4 expanded:grid-cols-2">
                {BRAND_KEYS.map((brandKey) => {
                    const brand = thamrinTokens.brands[brandKey];
                    const swatches = [
                        { label: "primary", hex: brand.colors.primary },
                        { label: "secondary", hex: brand.colors.secondary },
                        { label: "accent", hex: brand.colors.accent },
                        { label: "neutral", hex: brand.colors.neutral },
                        { label: "base100", hex: brand.colors.base100 },
                        { label: "base200", hex: brand.colors.base200 },
                        { label: "base300", hex: brand.colors.base300 },
                        { label: "baseContent", hex: brand.colors.baseContent },
                        { label: "info", hex: brand.colors.info },
                        { label: "success", hex: brand.colors.success },
                        { label: "warning", hex: brand.colors.warning },
                        { label: "error", hex: brand.colors.error },
                        { label: "disabled", hex: brand.colors.disabled },
                    ];

                    return (
                        <ThamrinCard
                            key={brandKey}
                            title={brand.name}
                            subtitle={`colorScheme: ${brand.colorScheme} · font: ${brand.fontFamily.stack[0]}`}
                            actions={
                                <ThamrinBadge variant={brand.prefersDark ? "warning" : "info"} size="sm">
                                    {brand.colorScheme}
                                </ThamrinBadge>
                            }
                        >
                            <div className="grid grid-cols-2 gap-2 medium:grid-cols-3">
                                {swatches.map((swatch) => (
                                    <div
                                        key={swatch.label}
                                        className="flex items-center gap-2 rounded-field border border-base-300 p-2"
                                    >
                                        <span
                                            className="h-6 w-6 shrink-0 rounded-selector border border-base-300"
                                            style={{ backgroundColor: swatch.hex }}
                                        />
                                        <div className="min-w-0">
                                            <div className="truncate font-medium text-xs">{swatch.label}</div>
                                            <div className="font-mono text-[11px] text-base-content/65">
                                                {swatch.hex}
                                            </div>
                                        </div>
                                    </div>
                                ))}
                            </div>
                            {brand.gradients.brand && (
                                <div className="mt-2 flex flex-col gap-1">
                                    <span className="font-medium text-xs">gradients.brand</span>
                                    <div
                                        className="h-7 w-full rounded-field border border-base-300"
                                        style={{ background: brand.gradients.brand.css }}
                                    />
                                    <span className="font-mono text-[11px] text-base-content/65">
                                        {brand.gradients.brand.css}
                                    </span>
                                </div>
                            )}
                        </ThamrinCard>
                    );
                })}
            </div>
        </div>
    );
}

function TypographySection() {
    const sizes = Object.entries(thamrinTypography.fontSize);
    const weights = Object.entries(thamrinTypography.fontWeight);
    const lineHeights = Object.entries(thamrinTypography.lineHeight);

    return (
        <ThamrinCard title="Typography" subtitle={`Primary stack: ${thamrinTypography.fontFamilyStack.join(", ")}`}>
            <div className="flex flex-col gap-5">
                <div className="flex flex-col gap-2">
                    <h3 className="m-0 font-semibold text-sm">Font Sizes</h3>
                    <div className="flex flex-col divide-y divide-base-300 rounded-field border border-base-300">
                        {sizes.map(([token, value]) => (
                            <div key={token} className="flex flex-wrap items-baseline justify-between gap-3 px-3 py-2">
                                <span style={{ fontSize: value }} className="font-medium">
                                    Thamrin Design System ({token})
                                </span>
                                <span className="font-mono text-base-content/65 text-xs">{value}</span>
                            </div>
                        ))}
                    </div>
                </div>

                <div className="grid grid-cols-1 gap-4 medium:grid-cols-2">
                    <div className="flex flex-col gap-2">
                        <h3 className="m-0 font-semibold text-sm">Font Weights</h3>
                        <div className="flex flex-col gap-2 rounded-field border border-base-300 p-3">
                            {weights.map(([token, weight]) => (
                                <div key={token} className="flex items-center justify-between text-sm">
                                    <span style={{ fontWeight: weight }}>Sample text ({token})</span>
                                    <span className="font-mono text-base-content/65 text-xs">{weight}</span>
                                </div>
                            ))}
                        </div>
                    </div>

                    <div className="flex flex-col gap-2">
                        <h3 className="m-0 font-semibold text-sm">Line Heights</h3>
                        <div className="flex flex-col gap-2 rounded-field border border-base-300 p-3">
                            {lineHeights.map(([token, ratio]) => (
                                <div key={token} className="flex items-center justify-between text-sm">
                                    <span style={{ lineHeight: ratio }}>Line height ({token})</span>
                                    <span className="font-mono text-base-content/65 text-xs">{ratio}</span>
                                </div>
                            ))}
                        </div>
                    </div>
                </div>
            </div>
        </ThamrinCard>
    );
}

function SpacingSection() {
    const semantic = Object.entries(thamrinSpacing.css);
    const scale = Object.entries(thamrinSpacing.scale);

    return (
        <ThamrinCard title="Spacing (4px Base Scale)" subtitle="Semantic aliases and numeric scale tokens">
            <div className="grid grid-cols-1 gap-6 medium:grid-cols-2">
                <div className="flex flex-col gap-2">
                    <h3 className="m-0 font-semibold text-sm">Semantic Spacing</h3>
                    {semantic.map(([token, cssValue]) => (
                        <div key={token} className="flex items-center gap-3">
                            <span className="w-12 font-mono text-xs">{token}</span>
                            <div className="h-4 rounded-selector bg-primary" style={{ width: cssValue }} />
                            <span className="font-mono text-base-content/65 text-xs">{cssValue}</span>
                        </div>
                    ))}
                </div>

                <div className="flex flex-col gap-2">
                    <h3 className="m-0 font-semibold text-sm">Numeric Scale</h3>
                    {scale.map(([token, cssValue]) => (
                        <div key={token} className="flex items-center gap-3">
                            <span className="w-12 font-mono text-xs">space-{token}</span>
                            <div className="h-4 rounded-selector bg-secondary" style={{ width: cssValue }} />
                            <span className="font-mono text-base-content/65 text-xs">{cssValue}</span>
                        </div>
                    ))}
                </div>
            </div>
        </ThamrinCard>
    );
}

function RadiusAndElevationSection() {
    const semanticRadii = Object.entries(thamrinRadius.css);
    const scaleRadii = Object.entries(thamrinRadius.scale);
    const elevations = Object.entries(thamrinElevation.css);

    return (
        <div className="grid grid-cols-1 gap-4 expanded:grid-cols-2">
            <ThamrinCard title="Border Radius" subtitle="daisyUI semantic radii and scale tokens">
                <div className="flex flex-col gap-4">
                    <div className="flex flex-wrap gap-3">
                        {semanticRadii.map(([token, cssValue]) => (
                            <div
                                key={token}
                                className="flex h-20 w-28 flex-col items-center justify-center border border-primary/40 bg-base-200 text-center"
                                style={{ borderRadius: cssValue }}
                            >
                                <span className="font-medium text-xs">{token}</span>
                                <span className="font-mono text-[11px] text-base-content/65">{cssValue}</span>
                            </div>
                        ))}
                    </div>
                    <div className="flex flex-wrap gap-3">
                        {scaleRadii.map(([token, cssValue]) => (
                            <div
                                key={token}
                                className="flex h-16 w-24 flex-col items-center justify-center border border-base-300 bg-base-200 text-center"
                                style={{ borderRadius: cssValue }}
                            >
                                <span className="font-medium text-xs">{token}</span>
                                <span className="font-mono text-[11px] text-base-content/65">{cssValue}</span>
                            </div>
                        ))}
                    </div>
                </div>
            </ThamrinCard>

            <ThamrinCard title="Elevation" subtitle="CSS box-shadow tokens and Flutter dp levels">
                <div className="grid grid-cols-2 gap-4">
                    {elevations.map(([token, shadow]) => {
                        const dp = thamrinElevation.dp[token as keyof typeof thamrinElevation.dp];
                        return (
                            <div
                                key={token}
                                className="flex h-20 flex-col items-center justify-center rounded-box border border-base-300 bg-base-100 p-3 text-center"
                                style={{ boxShadow: shadow }}
                            >
                                <span className="font-semibold text-sm">{token}</span>
                                <span className="font-mono text-[11px] text-base-content/65">{dp}dp</span>
                            </div>
                        );
                    })}
                </div>
            </ThamrinCard>
        </div>
    );
}

function BreakpointsSection() {
    const rows = [
        {
            name: "Compact",
            range: `< ${thamrinBreakpoints.mediumMin}px (0 – ${thamrinBreakpoints.compactMax}px)`,
            tailwind: "default (no prefix)",
            usage: "Phones, folded cover screens, narrow split panes",
        },
        {
            name: "Medium",
            range: `${thamrinBreakpoints.mediumMin}px – ${thamrinBreakpoints.mediumMax}px`,
            tailwind: "medium:",
            usage: "Unfolded foldables, small tablets",
        },
        {
            name: "Expanded",
            range: `>= ${thamrinBreakpoints.expandedMin}px`,
            tailwind: "expanded:",
            usage: "Large tablets, landscape split-screen, desktop",
        },
    ];

    return (
        <ThamrinCard
            title="ADR-0009 Adaptive Breakpoints"
            subtitle="Shared Material 3 window size classes across Web & Flutter"
        >
            <div className="overflow-x-auto">
                <table className="table table-sm">
                    <thead>
                        <tr>
                            <th>Window Size Class</th>
                            <th>Width Range</th>
                            <th>Tailwind Prefix</th>
                            <th>Target Form Factors</th>
                        </tr>
                    </thead>
                    <tbody>
                        {rows.map((row) => (
                            <tr key={row.name}>
                                <td className="font-semibold">{row.name}</td>
                                <td className="font-mono text-xs">{row.range}</td>
                                <td className="font-mono text-xs">{row.tailwind}</td>
                                <td className="text-base-content/75 text-xs">{row.usage}</td>
                            </tr>
                        ))}
                    </tbody>
                </table>
            </div>
        </ThamrinCard>
    );
}

const meta: Meta<typeof TokensOverviewShowcase> = {
    title: "Foundations/Design Tokens",
    component: TokensOverviewShowcase,
    tags: ["autodocs"],
};

export default meta;
type Story = StoryObj<typeof meta>;

export const Overview: Story = {};

export const Colors: Story = {
    render: () => <ColorsSection />,
};

export const Typography: Story = {
    render: () => <TypographySection />,
};

export const Spacing: Story = {
    render: () => <SpacingSection />,
};

export const RadiusAndElevation: Story = {
    render: () => <RadiusAndElevationSection />,
};

export const Breakpoints: Story = {
    render: () => <BreakpointsSection />,
};
