import { type ReactNode, useId, useState } from "react";
import { cx } from "./cx.js";

export interface ThamrinPageHeaderProps {
    title: ReactNode;
    subtitle?: ReactNode;
    breadcrumbs?: ReactNode;
    leading?: ReactNode;
    actions?: ReactNode;
    className?: string;
}

export interface ThamrinNavItem {
    id: string;
    label: string;
    href?: string;
    icon?: ReactNode;
    active?: boolean;
    badge?: ReactNode;
    onClick?: () => void;
}

export interface ThamrinAppShellProps {
    brand?: ReactNode;
    navItems: readonly ThamrinNavItem[];
    renderNavLink?: (item: ThamrinNavItem, className: string, content: ReactNode) => ReactNode;
    headerActions?: ReactNode;
    sidebarFooter?: ReactNode;
    navAriaLabel?: string;
    children: ReactNode;
    className?: string;
}

export function ThamrinPageHeader({
    title,
    subtitle,
    breadcrumbs,
    leading,
    actions,
    className,
}: ThamrinPageHeaderProps) {
    return (
        <header className={cx("flex flex-col gap-2 border-base-300 border-b pb-4", className)}>
            {breadcrumbs && <div className="text-base-content/65 text-xs">{breadcrumbs}</div>}
            <div className="flex flex-wrap items-start justify-between gap-3">
                <div className="flex min-w-0 flex-1 items-start gap-3">
                    {leading && <div className="shrink-0">{leading}</div>}
                    <div className="min-w-0">
                        <h1 className="m-0 font-semibold text-base-content text-xl leading-tight medium:text-2xl">
                            {title}
                        </h1>
                        {subtitle && <p className="mt-1 mb-0 text-base-content/70 text-sm">{subtitle}</p>}
                    </div>
                </div>
                {actions && <div className="flex flex-wrap items-center gap-2">{actions}</div>}
            </div>
        </header>
    );
}

function MenuIcon() {
    return (
        <svg viewBox="0 0 24 24" className="h-5 w-5 fill-none stroke-current" strokeWidth={1.75} aria-hidden="true">
            <path strokeLinecap="round" d="M4 6h16M4 12h16M4 18h16" />
        </svg>
    );
}

export function ThamrinAppShell({
    brand,
    navItems,
    renderNavLink,
    headerActions,
    sidebarFooter,
    navAriaLabel = "Main navigation",
    children,
    className,
}: ThamrinAppShellProps) {
    const [drawerOpen, setDrawerOpen] = useState(false);
    const drawerId = useId();

    const renderItem = (item: ThamrinNavItem) => {
        const itemClassName = cx(
            "flex w-full items-center justify-between gap-2 rounded-selector px-3 py-2 text-left text-sm transition",
            item.active
                ? "bg-primary font-medium text-primary-content"
                : "text-base-content/80 hover:bg-base-200 hover:text-base-content",
        );

        const inner = (
            <>
                <span className="flex min-w-0 items-center gap-2.5">
                    {item.icon && <span className="shrink-0">{item.icon}</span>}
                    <span className="truncate">{item.label}</span>
                </span>
                {item.badge && <span className="shrink-0">{item.badge}</span>}
            </>
        );

        if (renderNavLink) {
            return renderNavLink(item, itemClassName, inner);
        }

        if (item.href) {
            return (
                <a
                    href={item.href}
                    className={itemClassName}
                    aria-current={item.active ? "page" : undefined}
                    onClick={() => {
                        item.onClick?.();
                        setDrawerOpen(false);
                    }}
                >
                    {inner}
                </a>
            );
        }

        return (
            <button
                type="button"
                className={itemClassName}
                aria-current={item.active ? "page" : undefined}
                onClick={() => {
                    item.onClick?.();
                    setDrawerOpen(false);
                }}
            >
                {inner}
            </button>
        );
    };

    return (
        <div className={cx("drawer expanded:drawer-open min-h-screen bg-base-200 text-base-content", className)}>
            <input
                id={drawerId}
                type="checkbox"
                className="drawer-toggle"
                checked={drawerOpen}
                onChange={(event) => setDrawerOpen(event.target.checked)}
                aria-label="Toggle navigation drawer"
            />
            <div className="drawer-content flex min-w-0 flex-col">
                <header className="navbar sticky top-0 z-20 border-base-300 border-b bg-base-100 px-4 shadow-xs">
                    <div className="flex flex-1 items-center gap-2">
                        <button
                            type="button"
                            aria-label="Open navigation menu"
                            aria-expanded={drawerOpen}
                            aria-controls={drawerId}
                            onClick={() => setDrawerOpen((prev) => !prev)}
                            className="btn btn-ghost btn-sm btn-square expanded:hidden"
                        >
                            <MenuIcon />
                        </button>
                        {brand && <div className="font-semibold text-base expanded:hidden">{brand}</div>}
                    </div>
                    {headerActions && <div className="flex items-center gap-2">{headerActions}</div>}
                </header>
                <main className="mx-auto flex w-full max-w-7xl flex-1 flex-col gap-5 p-4 medium:p-6 expanded:p-8">
                    {children}
                </main>
            </div>

            <aside className="drawer-side z-30">
                <label htmlFor={drawerId} aria-label="Close navigation menu" className="drawer-overlay" />
                <div className="flex min-h-full w-64 flex-col border-base-300 border-r bg-base-100">
                    {brand && (
                        <div className="flex h-16 items-center border-base-300 border-b px-4 font-semibold text-base">
                            {brand}
                        </div>
                    )}
                    <nav aria-label={navAriaLabel} className="flex flex-1 flex-col gap-1 p-3">
                        <ul className="m-0 flex list-none flex-col gap-1 p-0">
                            {navItems.map((item) => (
                                <li key={item.id}>{renderItem(item)}</li>
                            ))}
                        </ul>
                    </nav>
                    {sidebarFooter && <div className="border-base-300 border-t p-3">{sidebarFooter}</div>}
                </div>
            </aside>
        </div>
    );
}
