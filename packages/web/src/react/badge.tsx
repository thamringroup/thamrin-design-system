import type { HTMLAttributes } from "react";
import { cx } from "./cx.js";

export type ThamrinBadgeVariant = "neutral" | "info" | "success" | "warning" | "error";
export type ThamrinBadgeSize = "sm" | "md";

export interface ThamrinBadgeProps extends HTMLAttributes<HTMLSpanElement> {
    variant?: ThamrinBadgeVariant;
    size?: ThamrinBadgeSize;
    outline?: boolean;
}

const VARIANT_CLASSES: Record<ThamrinBadgeVariant, string> = {
    neutral: "badge-neutral",
    info: "badge-info",
    success: "badge-success",
    warning: "badge-warning",
    error: "badge-error",
};

const SIZE_CLASSES: Record<ThamrinBadgeSize, string> = {
    sm: "badge-sm",
    md: "badge-md",
};

export function ThamrinBadge({
    variant = "neutral",
    size = "md",
    outline = false,
    className,
    children,
    ...rest
}: ThamrinBadgeProps) {
    return (
        <span
            className={cx(
                "badge rounded-selector font-medium",
                VARIANT_CLASSES[variant],
                SIZE_CLASSES[size],
                outline && "badge-outline",
                className,
            )}
            {...rest}
        >
            {children}
        </span>
    );
}
