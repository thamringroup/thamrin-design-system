import type { Meta, StoryObj } from "@storybook/react-vite";
import { ThamrinButton, ThamrinConfirmDialog } from "@thamringroup/design-system/react";
import { useState } from "react";

const meta: Meta<typeof ThamrinConfirmDialog> = {
    title: "Components/ThamrinConfirmDialog",
    component: ThamrinConfirmDialog,
    tags: ["autodocs"],
    args: {
        open: false,
        title: "Archive Inquiry?",
        description: "Archived inquiries are moved out of the active branch pipeline.",
        confirmLabel: "Archive",
        cancelLabel: "Cancel",
        destructive: false,
        loading: false,
    },
};

export default meta;
type Story = StoryObj<typeof meta>;

export const StandardConfirm: Story = {
    render: (args) => {
        const [open, setOpen] = useState(false);

        return (
            <div>
                <ThamrinButton onClick={() => setOpen(true)}>Open Confirm Dialog</ThamrinButton>
                <ThamrinConfirmDialog
                    {...args}
                    open={open}
                    onCancel={() => setOpen(false)}
                    onConfirm={() => setOpen(false)}
                />
            </div>
        );
    },
};

export const DestructiveOpenPreview: Story = {
    args: {
        title: "Delete Inquiry #INQ-2048?",
        description: "This action cannot be undone and removes follow-up logs.",
        confirmLabel: "Delete",
        destructive: true,
    },
    parameters: {
        docs: {
            story: {
                inline: false,
                iframeHeight: 340,
            },
        },
    },
    render: (args) => {
        const [open, setOpen] = useState(true);

        return (
            <div>
                <ThamrinButton variant="destructive" onClick={() => setOpen(true)}>
                    Delete Inquiry
                </ThamrinButton>
                <ThamrinConfirmDialog
                    {...args}
                    open={open}
                    onCancel={() => setOpen(false)}
                    onConfirm={() => setOpen(false)}
                />
            </div>
        );
    },
};
