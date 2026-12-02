import type { Meta, StoryObj } from "@storybook/react-vite";
import { ThamrinButton, ThamrinEmptyState } from "@thamringroup/design-system/react";

const meta: Meta<typeof ThamrinEmptyState> = {
    title: "Components/ThamrinEmptyState",
    component: ThamrinEmptyState,
    tags: ["autodocs"],
    args: {
        title: "No sales inquiries found",
        description: "Create your first inquiry or adjust active filters to view matching leads.",
        actionLabel: "New Inquiry",
    },
};

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {
    args: {
        onAction: () => {},
    },
};

export const WithSecondaryAction: Story = {
    render: () => (
        <ThamrinEmptyState
            title="No archived records"
            description="Completed inquiries older than 90 days will appear here automatically."
            actionLabel="Create Inquiry"
            onAction={() => {}}
            secondaryAction={
                <ThamrinButton variant="outline" size="sm">
                    Reset Filters
                </ThamrinButton>
            }
        />
    ),
};
