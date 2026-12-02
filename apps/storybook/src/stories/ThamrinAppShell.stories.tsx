import type { Meta, StoryObj } from "@storybook/react-vite";
import {
    ThamrinAppShell,
    ThamrinBadge,
    ThamrinButton,
    ThamrinCard,
    type ThamrinNavItem,
    ThamrinPageHeader,
} from "@thamringroup/design-system/react";
import { useState } from "react";

const meta: Meta<typeof ThamrinAppShell> = {
    title: "Components/ThamrinAppShell",
    component: ThamrinAppShell,
    tags: ["autodocs"],
    parameters: {
        layout: "fullscreen",
    },
};

export default meta;
type Story = StoryObj<typeof meta>;

export const ResponsiveShell: Story = {
    render: () => {
        const [activeId, setActiveId] = useState("inquiries");

        const navItems: ThamrinNavItem[] = [
            {
                id: "overview",
                label: "Overview",
                active: activeId === "overview",
                onClick: () => setActiveId("overview"),
            },
            {
                id: "inquiries",
                label: "Sales Inquiries",
                active: activeId === "inquiries",
                badge: (
                    <ThamrinBadge size="sm" variant="info">
                        12
                    </ThamrinBadge>
                ),
                onClick: () => setActiveId("inquiries"),
            },
            {
                id: "dealers",
                label: "Dealer Branches",
                active: activeId === "dealers",
                onClick: () => setActiveId("dealers"),
            },
        ];

        return (
            <ThamrinAppShell
                brand="Thamrin Portal"
                navItems={navItems}
                headerActions={
                    <ThamrinBadge variant="success" size="sm">
                        Online
                    </ThamrinBadge>
                }
                sidebarFooter={<span className="text-base-content/65 text-xs">ADR-0009 · expanded ≥ 840px</span>}
            >
                <ThamrinPageHeader
                    title="Sales Inquiries"
                    subtitle={`Active section: ${activeId}`}
                    actions={<ThamrinButton size="sm">New Inquiry</ThamrinButton>}
                />
                <div className="grid grid-cols-1 gap-4 medium:grid-cols-2">
                    <ThamrinCard title="Compact & Medium (< 840px)" elevation="sm">
                        <p className="m-0 text-sm">
                            Drawer collapses behind the top navbar menu button on compact and medium viewports.
                        </p>
                    </ThamrinCard>
                    <ThamrinCard title="Expanded (>= 840px)" elevation="sm">
                        <p className="m-0 text-sm">
                            Sidebar remains persistently open via the ADR-0009 expanded:drawer-open breakpoint.
                        </p>
                    </ThamrinCard>
                </div>
            </ThamrinAppShell>
        );
    },
};
