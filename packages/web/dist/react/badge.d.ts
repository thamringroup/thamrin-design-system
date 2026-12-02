import type { HTMLAttributes } from "react";
export type ThamrinBadgeVariant = "neutral" | "info" | "success" | "warning" | "error";
export type ThamrinBadgeSize = "sm" | "md";
export interface ThamrinBadgeProps extends HTMLAttributes<HTMLSpanElement> {
    variant?: ThamrinBadgeVariant;
    size?: ThamrinBadgeSize;
    outline?: boolean;
}
export declare function ThamrinBadge({
    variant,
    size,
    outline,
    className,
    children,
    ...rest
}: ThamrinBadgeProps): import("react").JSX.Element;
