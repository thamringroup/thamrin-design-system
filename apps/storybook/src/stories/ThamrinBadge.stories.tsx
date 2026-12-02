import type { Meta, StoryObj } from "@storybook/react-vite";
import { ThamrinBadge, type ThamrinBadgeSize, type ThamrinBadgeVariant } from "@thamringroup/design-system/react";

const VARIANTS: readonly ThamrinBadgeVariant[] = ["neutral", "info", "success", "warning", "error"];
const SIZES: readonly ThamrinBadgeSize[] = ["sm", "md"];

const meta: Meta<typeof ThamrinBadge> = {
    title: "Components/ThamrinBadge",
    component: ThamrinBadge,
    tags: ["autodocs"],
    args: {
        children: "Active",
        variant: "info",
        size: "md",
        outline: false,
    },
    argTypes: {
        variant: {
            control: "select",
            options: VARIANTS,
        },
        size: {
            control: "inline-radio",
            options: SIZES,
        },
    },
};

export default meta;
type Story = StoryObj<typeof meta>;

export const Playground: Story = {};

export const VariantsAndOutline: Story = {
    render: () => (
        <div className="flex flex-col gap-3">
            <div className="flex flex-wrap items-center gap-2">
                {VARIANTS.map((variant) => (
                    <ThamrinBadge key={variant} variant={variant}>
                        {variant}
                    </ThamrinBadge>
                ))}
            </div>
            <div className="flex flex-wrap items-center gap-2">
                {VARIANTS.map((variant) => (
                    <ThamrinBadge key={`${variant}-outline`} variant={variant} outline>
                        {variant} outline
                    </ThamrinBadge>
                ))}
            </div>
            <div className="flex flex-wrap items-center gap-2">
                {SIZES.map((size) => (
                    <ThamrinBadge key={size} size={size} variant="success">
                        Size {size}
                    </ThamrinBadge>
                ))}
            </div>
        </div>
    ),
};
