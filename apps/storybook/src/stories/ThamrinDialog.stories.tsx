import type { Meta, StoryObj } from "@storybook/react-vite";
import { ThamrinButton, ThamrinDialog, type ThamrinDialogSize, ThamrinInput } from "@thamringroup/design-system/react";
import { useState } from "react";

const SIZES: readonly ThamrinDialogSize[] = ["sm", "md", "lg"];

const meta: Meta<typeof ThamrinDialog> = {
    title: "Components/ThamrinDialog",
    component: ThamrinDialog,
    tags: ["autodocs"],
    args: {
        open: false,
        title: "Assign Sales Representative",
        description: "Select a branch PIC to handle this customer inquiry.",
        size: "md",
        closeOnBackdrop: true,
        closeOnEscape: true,
        showCloseButton: true,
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

export const InteractiveTrigger: Story = {
    render: (args) => {
        const [open, setOpen] = useState(false);

        return (
            <div>
                <ThamrinButton onClick={() => setOpen(true)}>Open Dialog</ThamrinButton>
                <ThamrinDialog
                    {...args}
                    open={open}
                    onClose={() => setOpen(false)}
                    footer={
                        <>
                            <ThamrinButton variant="ghost" size="sm" onClick={() => setOpen(false)}>
                                Cancel
                            </ThamrinButton>
                            <ThamrinButton size="sm" onClick={() => setOpen(false)}>
                                Save Assignment
                            </ThamrinButton>
                        </>
                    }
                >
                    <div className="flex flex-col gap-3 py-2">
                        <ThamrinInput label="PIC Name" placeholder="Andi Wijaya" />
                        <ThamrinInput label="Branch Code" defaultValue="PLG-01" readOnly />
                    </div>
                </ThamrinDialog>
            </div>
        );
    },
};

export const OpenPreview: Story = {
    parameters: {
        docs: {
            story: {
                inline: false,
                iframeHeight: 380,
            },
        },
    },
    render: (args) => {
        const [open, setOpen] = useState(true);

        return (
            <div>
                <ThamrinButton onClick={() => setOpen(true)}>Re-open Dialog</ThamrinButton>
                <ThamrinDialog
                    {...args}
                    open={open}
                    onClose={() => setOpen(false)}
                    footer={
                        <>
                            <ThamrinButton variant="ghost" size="sm" onClick={() => setOpen(false)}>
                                Close
                            </ThamrinButton>
                            <ThamrinButton size="sm" onClick={() => setOpen(false)}>
                                Confirm
                            </ThamrinButton>
                        </>
                    }
                >
                    <p className="m-0 py-2">
                        Modal body scrolls independently when long content exceeds the 85vh viewport limit.
                    </p>
                </ThamrinDialog>
            </div>
        );
    },
};
