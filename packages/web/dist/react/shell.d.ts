import { type ReactNode } from "react";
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
export declare function ThamrinPageHeader({
    title,
    subtitle,
    breadcrumbs,
    leading,
    actions,
    className,
}: ThamrinPageHeaderProps): import("react").JSX.Element;
export declare function ThamrinAppShell({
    brand,
    navItems,
    renderNavLink,
    headerActions,
    sidebarFooter,
    navAriaLabel,
    children,
    className,
}: ThamrinAppShellProps): import("react").JSX.Element;
