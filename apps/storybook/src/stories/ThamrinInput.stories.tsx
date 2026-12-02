import type { Meta, StoryObj } from "@storybook/react-vite";
import { ThamrinInput, type ThamrinInputSize } from "@thamringroup/design-system/react";

const SIZES: readonly ThamrinInputSize[] = ["sm", "md", "lg"];

const meta: Meta<typeof ThamrinInput> = {
    title: "Components/ThamrinInput",
    component: ThamrinInput,
    tags: ["autodocs"],
    args: {
        label: "Customer Name",
        placeholder: "Enter full legal name",
        hint: "Matches government ID card",
        size: "md",
        required: false,
        disabled: false,
        readOnly: false,
    },
    argTypes: {
        size: {
            control: "inline-radio",
            options: SIZES,
        },
    },
};

export default meta;
type Story = StoryObj<typeof meta>;

export const Playground: Story = {};

export const States: Story = {
    render: () => (
        <div className="grid max-w-xl grid-cols-1 gap-4">
            <ThamrinInput label="Default Input" placeholder="Budi Santoso" hint="Optional helper text" />
            <ThamrinInput
                label="Required with Adornments"
                required
                prefix={<span>IDR</span>}
                suffix={<span>/mo</span>}
                placeholder="5,500,000"
            />
            <ThamrinInput
                label="Validation Error"
                defaultValue="invalid-email"
                error="Please enter a valid corporate email address"
            />
            <ThamrinInput label="Read Only" readOnly defaultValue="PLG-01" hint="Branch code is fixed" />
            <ThamrinInput label="Disabled" disabled defaultValue="Locked value" />
        </div>
    ),
};

export const Sizes: Story = {
    render: () => (
        <div className="flex max-w-md flex-col gap-3">
            {SIZES.map((size) => (
                <ThamrinInput key={size} size={size} label={`Size ${size}`} placeholder={`Input size ${size}`} />
            ))}
        </div>
    ),
};
