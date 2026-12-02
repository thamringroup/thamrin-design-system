import type { Meta, StoryObj } from "@storybook/react-vite";
import { ThamrinButton, type ThamrinButtonSize, type ThamrinButtonVariant } from "@thamringroup/design-system/react";

const VARIANTS: readonly ThamrinButtonVariant[] = ["primary", "secondary", "outline", "ghost", "error", "destructive"];

const SIZES: readonly ThamrinButtonSize[] = ["sm", "md", "lg"];

const meta: Meta<typeof ThamrinButton> = {
    title: "Components/ThamrinButton",
    component: ThamrinButton,
    tags: ["autodocs"],
    args: {
        children: "Save Inquiry",
        variant: "primary",
        size: "md",
        loading: false,
        fullWidth: false,
        disabled: false,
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

export const AllVariants: Story = {
    render: () => (
        <div className="flex flex-wrap items-center gap-3">
            {VARIANTS.map((variant) => (
                <ThamrinButton key={variant} variant={variant}>
                    {variant}
                </ThamrinButton>
            ))}
        </div>
    ),
};

export const Sizes: Story = {
    render: () => (
        <div className="flex flex-wrap items-center gap-3">
            {SIZES.map((size) => (
                <ThamrinButton key={size} size={size}>
                    Size {size}
                </ThamrinButton>
            ))}
        </div>
    ),
};

export const StatesAndAdornments: Story = {
    render: () => (
        <div className="flex max-w-md flex-col gap-3">
            <div className="flex flex-wrap items-center gap-3">
                <ThamrinButton loading>Saving</ThamrinButton>
                <ThamrinButton disabled>Disabled Primary</ThamrinButton>
                <ThamrinButton variant="outline" disabled>
                    Disabled Outline
                </ThamrinButton>
                <ThamrinButton leftIcon={<span aria-hidden="true">+</span>}>New Lead</ThamrinButton>
                <ThamrinButton variant="secondary" rightIcon={<span aria-hidden="true">→</span>}>
                    Continue
                </ThamrinButton>
            </div>
            <ThamrinButton fullWidth>Full Width Submit</ThamrinButton>
        </div>
    ),
};
