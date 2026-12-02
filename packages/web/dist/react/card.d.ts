import type { MouseEventHandler, ReactNode } from "react";
export type ThamrinCardElevation = "none" | "sm" | "md" | "lg";
export interface ThamrinCardProps {
    title?: ReactNode;
    subtitle?: ReactNode;
    actions?: ReactNode;
    footer?: ReactNode;
    elevation?: ThamrinCardElevation;
    compact?: boolean;
    interactive?: boolean;
    onClick?: MouseEventHandler<HTMLElement>;
    children?: ReactNode;
    className?: string;
}
export declare function ThamrinCard({
    title,
    subtitle,
    actions,
    footer,
    elevation,
    compact,
    interactive,
    onClick,
    children,
    className,
}: ThamrinCardProps): import("react").JSX.Element;
