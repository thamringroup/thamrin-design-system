// @vitest-environment jsdom
import { cleanup, fireEvent, render, screen } from "@testing-library/react";
import { createElement } from "react";
import { renderToStaticMarkup } from "react-dom/server";
import { afterEach, describe, expect, it, vi } from "vitest";
import {
    ThamrinAppShell,
    ThamrinBadge,
    ThamrinButton,
    ThamrinCard,
    ThamrinConfirmDialog,
    ThamrinDialog,
    ThamrinEmptyState,
    ThamrinErrorState,
    ThamrinInput,
    ThamrinPageHeader,
} from "../packages/web/dist/react/index.js";

afterEach(() => {
    cleanup();
});

describe("Thamrin Web React Components", () => {
    it("renders ThamrinButton variants, sizes, loading, and disabled states", () => {
        const onClick = vi.fn();
        const { rerender } = render(
            <ThamrinButton variant="primary" size="lg" fullWidth onClick={onClick}>
                Save Inquiry
            </ThamrinButton>,
        );

        const button = screen.getByRole("button", { name: "Save Inquiry" });
        expect(button.className).toContain("btn-primary");
        expect(button.className).toContain("btn-lg");
        expect(button.className).toContain("w-full");
        expect(button.getAttribute("type")).toBe("button");

        fireEvent.click(button);
        expect(onClick).toHaveBeenCalledTimes(1);

        rerender(
            <ThamrinButton variant="destructive" size="sm" loading onClick={onClick}>
                Deleting
            </ThamrinButton>,
        );
        const loadingButton = screen.getByRole("button", { name: "Deleting" }) as HTMLButtonElement;
        expect(loadingButton.disabled).toBe(true);
        expect(loadingButton.getAttribute("aria-busy")).toBe("true");
        expect(loadingButton.className).toContain("btn-error");
        expect(loadingButton.querySelector(".loading-spinner")).not.toBeNull();
        fireEvent.click(loadingButton);
        expect(onClick).toHaveBeenCalledTimes(1);

        rerender(
            <ThamrinButton variant="outline" disabled onClick={onClick}>
                Disabled Action
            </ThamrinButton>,
        );
        const disabledButton = screen.getByRole("button", { name: "Disabled Action" }) as HTMLButtonElement;
        expect(disabledButton.disabled).toBe(true);
        expect(disabledButton.className).toContain("disabled:border-[var(--color-disabled)]");
        expect(disabledButton.className).toContain("disabled:text-[var(--color-disabled)]");
    });

    it("renders ThamrinInput with label, hint, error, adornments, disabled, and readOnly", () => {
        const onChange = vi.fn();
        render(
            <ThamrinInput
                label="Customer Name"
                hint="Enter legal name"
                prefix={<span>@</span>}
                suffix={<span>ID</span>}
                placeholder="Budi"
                required
                onChange={onChange}
            />,
        );

        const input = screen.getByLabelText(/Customer Name/) as HTMLInputElement;
        expect(input.getAttribute("aria-invalid")).toBeNull();
        expect(screen.getByText("Enter legal name")).toBeTruthy();
        expect(screen.getByText("@")).toBeTruthy();
        expect(screen.getByText("ID")).toBeTruthy();

        fireEvent.change(input, { target: { value: "Siti" } });
        expect(onChange).toHaveBeenCalledTimes(1);

        const field = input.parentElement as HTMLElement;
        expect(field.className).toContain("border-[1.5px]");
        expect(field.className).toContain("[--input-color:var(--color-field-border,var(--color-base-content))]");

        cleanup();
        render(
            <ThamrinInput label="Customer Name" error="Name is required" readOnly value="Locked" onChange={onChange} />,
        );
        const errorInput = screen.getByLabelText(/Customer Name/) as HTMLInputElement;
        expect(errorInput.getAttribute("aria-invalid")).toBe("true");
        expect(errorInput.readOnly).toBe(true);
        expect((errorInput.parentElement as HTMLElement).className).not.toContain("--color-field-border");
        expect(screen.getByRole("alert").textContent).toBe("Name is required");

        cleanup();
        render(<ThamrinInput label="Customer Name" disabled value="Disabled" onChange={onChange} />);
        const disabledInput = screen.getByLabelText(/Customer Name/) as HTMLInputElement;
        expect(disabledInput.disabled).toBe(true);
    });

    it("renders ThamrinCard slots and supports interactive click + keyboard", () => {
        const onCardClick = vi.fn();
        render(
            <ThamrinCard
                title="Prospect Summary"
                subtitle="Cabang Palembang"
                elevation="md"
                actions={<ThamrinBadge variant="info">Active</ThamrinBadge>}
                footer={<span>Updated today</span>}
                onClick={onCardClick}
            >
                <p>Body content</p>
            </ThamrinCard>,
        );

        expect(screen.getByText("Prospect Summary")).toBeTruthy();
        expect(screen.getByText("Cabang Palembang")).toBeTruthy();
        expect(screen.getByText("Body content")).toBeTruthy();
        expect(screen.getByText("Updated today")).toBeTruthy();

        const interactiveCard = screen.getByRole("button");
        expect(interactiveCard.className).toContain("shadow-md");
        fireEvent.click(interactiveCard);
        fireEvent.keyDown(interactiveCard, { key: "Enter" });
        fireEvent.keyDown(interactiveCard, { key: " " });
        expect(onCardClick).toHaveBeenCalledTimes(3);
    });

    it("renders ThamrinBadge semantic variants and sizes", () => {
        render(
            <div>
                <ThamrinBadge variant="neutral" size="sm">
                    Draft
                </ThamrinBadge>
                <ThamrinBadge variant="success">Approved</ThamrinBadge>
                <ThamrinBadge variant="warning" outline>
                    Review
                </ThamrinBadge>
                <ThamrinBadge variant="error">Rejected</ThamrinBadge>
            </div>,
        );

        expect(screen.getByText("Draft").className).toContain("badge-neutral");
        expect(screen.getByText("Draft").className).toContain("badge-sm");
        expect(screen.getByText("Approved").className).toContain("badge-success");
        expect(screen.getByText("Review").className).toContain("badge-warning");
        expect(screen.getByText("Review").className).toContain("badge-outline");
        expect(screen.getByText("Rejected").className).toContain("badge-error");
    });

    it("renders ThamrinEmptyState and ThamrinErrorState with callbacks", () => {
        const onAction = vi.fn();
        const onRetry = vi.fn();

        render(
            <div>
                <ThamrinEmptyState
                    title="No inquiries"
                    description="Create your first inquiry."
                    actionLabel="Create Inquiry"
                    onAction={onAction}
                />
                <ThamrinErrorState description="Request timed out." onRetry={onRetry} />
            </div>,
        );

        expect(screen.getByRole("status").textContent).toContain("No inquiries");
        fireEvent.click(screen.getByRole("button", { name: "Create Inquiry" }));
        expect(onAction).toHaveBeenCalledTimes(1);

        expect(screen.getByRole("alert").textContent).toContain("Request timed out.");
        fireEvent.click(screen.getByRole("button", { name: "Retry" }));
        expect(onRetry).toHaveBeenCalledTimes(1);
    });

    it("renders ThamrinDialog and ThamrinConfirmDialog with Escape, backdrop, and confirm actions", () => {
        const onClose = vi.fn();
        const { rerender } = render(
            <ThamrinDialog open={false} onClose={onClose} title="Hidden">
                Hidden body
            </ThamrinDialog>,
        );
        expect(screen.queryByRole("dialog")).toBeNull();

        rerender(
            <ThamrinDialog open onClose={onClose} title="Details" description="Review details">
                <p>Dialog body</p>
            </ThamrinDialog>,
        );
        const dialog = screen.getByRole("dialog");
        expect(dialog.getAttribute("aria-modal")).toBe("true");
        expect(screen.getByText("Dialog body")).toBeTruthy();

        fireEvent.keyDown(window, { key: "Escape" });
        expect(onClose).toHaveBeenCalledTimes(1);

        fireEvent.click(screen.getByRole("button", { name: "Close dialog" }));
        expect(onClose).toHaveBeenCalledTimes(2);

        const onConfirm = vi.fn();
        const onCancel = vi.fn();
        rerender(
            <ThamrinConfirmDialog
                open
                title="Delete Unit"
                description="This action cannot be undone."
                confirmLabel="Delete"
                destructive
                onConfirm={onConfirm}
                onCancel={onCancel}
            />,
        );
        fireEvent.click(screen.getByRole("button", { name: "Cancel" }));
        fireEvent.click(screen.getByRole("button", { name: "Delete" }));
        expect(onCancel).toHaveBeenCalledTimes(1);
        expect(onConfirm).toHaveBeenCalledTimes(1);
    });

    it("renders ThamrinPageHeader and ThamrinAppShell with navigation and SSR compatibility", () => {
        const onSelect = vi.fn();
        render(
            <ThamrinAppShell
                brand="Yamaha Portal"
                navItems={[
                    { id: "home", label: "Dashboard", href: "/", active: true },
                    { id: "units", label: "Units", onClick: onSelect },
                ]}
                headerActions={<ThamrinButton size="sm">Logout</ThamrinButton>}
            >
                <ThamrinPageHeader
                    breadcrumbs="Home / Dashboard"
                    title="Overview"
                    subtitle="Monthly unit summary"
                    actions={<ThamrinButton size="sm">Export</ThamrinButton>}
                />
                <p>Shell content</p>
            </ThamrinAppShell>,
        );

        const activeLink = screen.getByRole("link", { name: "Dashboard" });
        expect(activeLink.getAttribute("aria-current")).toBe("page");
        fireEvent.click(screen.getByRole("button", { name: "Units" }));
        expect(onSelect).toHaveBeenCalledTimes(1);

        const toggleBtn = screen.getByRole("button", { name: "Open navigation menu" });
        expect(toggleBtn.getAttribute("aria-expanded")).toBe("false");
        fireEvent.click(toggleBtn);
        expect(toggleBtn.getAttribute("aria-expanded")).toBe("true");

        const ssrHtml = renderToStaticMarkup(
            createElement(ThamrinPageHeader, { title: "SSR Title", subtitle: "SSR Subtitle" }, null),
        );
        expect(ssrHtml).toContain("SSR Title");
    });
});
