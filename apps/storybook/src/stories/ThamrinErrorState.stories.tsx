import type { Meta, StoryObj } from "@storybook/react-vite";
import { ThamrinButton, ThamrinErrorState } from "@thamringroup/design-system/react";

const meta: Meta<typeof ThamrinErrorState> = {
    title: "Components/ThamrinErrorState",
    component: ThamrinErrorState,
    tags: ["autodocs"],
    args: {
        title: "Failed to load inquiries",
        description: "The service did not respond in time. Check your network connection and retry.",
        retryLabel: "Retry",
    },
};

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {
    args: {
        onRetry: () => {},
    },
};

export const CustomAction: Story = {
    render: () => (
        <ThamrinErrorState
            title="Authorization required"
            description="Your session expired while viewing this report."
            action={
                <ThamrinButton size="sm" variant="primary">
                    Sign In Again
                </ThamrinButton>
            }
        />
    ),
};
