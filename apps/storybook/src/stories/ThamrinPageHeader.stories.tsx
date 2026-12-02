import type { Meta, StoryObj } from "@storybook/react-vite";
import { ThamrinBadge, ThamrinButton, ThamrinPageHeader } from "@thamringroup/design-system/react";

const meta: Meta<typeof ThamrinPageHeader> = {
    title: "Components/ThamrinPageHeader",
    component: ThamrinPageHeader,
    tags: ["autodocs"],
    args: {
        title: "Sales Inquiries",
        subtitle: "Monitor active leads across dealer branches",
    },
};

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};

export const WithBreadcrumbsAndActions: Story = {
    render: () => (
        <ThamrinPageHeader
            breadcrumbs="Dashboard / Sales / Inquiries"
            leading={<ThamrinBadge variant="info">PLG-01</ThamrinBadge>}
            title="Sales Inquiries"
            subtitle="Active pipeline for Palembang region"
            actions={
                <>
                    <ThamrinButton variant="outline" size="sm">
                        Export CSV
                    </ThamrinButton>
                    <ThamrinButton size="sm">New Inquiry</ThamrinButton>
                </>
            }
        />
    ),
};
