import type { Preview } from "@storybook/react-vite";
import { useEffect } from "react";
import "../src/styles/storybook.css";

const BRAND_THEMES = ["thamrin", "yamaha", "honda", "mypimclub"] as const;
type BrandTheme = (typeof BRAND_THEMES)[number];

const preview: Preview = {
    globalTypes: {
        brand: {
            description: "Thamrin Group brand theme",
            toolbar: {
                title: "Brand",
                icon: "paintbrush",
                items: [
                    { value: "thamrin", title: "Thamrin (Light)" },
                    { value: "yamaha", title: "Yamaha (Light)" },
                    { value: "honda", title: "Honda (Light)" },
                    { value: "mypimclub", title: "MyPIM Club (Dark)" },
                ],
                dynamicTitle: true,
            },
        },
    },
    initialGlobals: {
        brand: "thamrin",
    },
    decorators: [
        (Story, context) => {
            const rawBrand = context.globals.brand;
            const brand: BrandTheme = BRAND_THEMES.includes(rawBrand as BrandTheme)
                ? (rawBrand as BrandTheme)
                : "thamrin";

            useEffect(() => {
                document.documentElement.setAttribute("data-theme", brand);
            }, [brand]);

            const isFullscreen = context.parameters.layout === "fullscreen";

            return (
                <div
                    data-theme={brand}
                    className={
                        isFullscreen
                            ? "min-h-screen bg-base-100 font-sans text-base-content"
                            : "bg-base-100 p-4 font-sans text-base-content"
                    }
                >
                    <Story />
                </div>
            );
        },
    ],
    parameters: {
        controls: {
            matchers: {
                color: /(background|color)$/i,
                date: /Date$/i,
            },
        },
    },
};

export default preview;
