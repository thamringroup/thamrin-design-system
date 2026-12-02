import type { Meta, StoryObj } from "@storybook/react-vite";
import { ThamrinBadge, ThamrinButton, ThamrinCard, type ThamrinCardElevation } from "@thamringroup/design-system/react";

const ELEVATIONS: readonly ThamrinCardElevation[] = ["none", "sm", "md", "lg"];

const meta: Meta<typeof ThamrinCard> = {
    title: "Components/ThamrinCard",
    component: ThamrinCard,
    tags: ["autodocs"],
    args: {
        title: "Inquiry #INQ-2048",
        subtitle: "Palembang Main Dealer",
        elevation: "sm",
        compact: false,
        interactive: false,
    },
    argTypes: {
        elevation: {
            control: "inline-radio",
            options: ELEVATIONS,
        },
    },
    render: (args) => (
        <div className="max-w-md">
            <ThamrinCard
                {...args}
                actions={<ThamrinBadge variant="success">Active</ThamrinBadge>}
                footer={
                    <>
                        <ThamrinButton variant="ghost" size="sm">
                            Dismiss
                        </ThamrinButton>
                        <ThamrinButton size="sm">Follow Up</ThamrinButton>
                    </>
                }
            >
                <p className="m-0 text-sm">
                    Prospect requested financing simulation for 24-month tenure with corporate fleet discount.
                </p>
            </ThamrinCard>
        </div>
    ),
};

export default meta;
type Story = StoryObj<typeof meta>;

export const Playground: Story = {};

export const Elevations: Story = {
    render: () => (
        <div className="grid grid-cols-1 gap-4 medium:grid-cols-2">
            {ELEVATIONS.map((elevation) => (
                <ThamrinCard key={elevation} title={`Elevation: ${elevation}`} elevation={elevation}>
                    <p className="m-0 text-base-content/75 text-sm">Card container with {elevation} shadow token.</p>
                </ThamrinCard>
            ))}
        </div>
    ),
};

export const CompactAndInteractive: Story = {
    render: () => (
        <div className="grid max-w-2xl grid-cols-1 gap-4 medium:grid-cols-2">
            <ThamrinCard title="Compact Card" subtitle="Reduced padding" compact>
                <p className="m-0 text-sm">Dense content layout for dashboard summaries.</p>
            </ThamrinCard>
            <ThamrinCard
                title="Interactive Card"
                subtitle="Click or press Enter / Space"
                interactive
                onClick={() => {}}
                actions={<ThamrinBadge variant="info">Open</ThamrinBadge>}
            >
                <p className="m-0 text-sm">Keyboard-accessible clickable card surface.</p>
            </ThamrinCard>
        </div>
    ),
};
