import { jsx as _jsx } from "react/jsx-runtime";
import { cx } from "./cx.js";

const VARIANT_CLASSES = {
    neutral: "badge-neutral",
    info: "badge-info",
    success: "badge-success",
    warning: "badge-warning",
    error: "badge-error",
};
const SIZE_CLASSES = {
    sm: "badge-sm",
    md: "badge-md",
};
export function ThamrinBadge({ variant = "neutral", size = "md", outline = false, className, children, ...rest }) {
    return _jsx("span", {
        className: cx(
            "badge rounded-selector font-medium",
            VARIANT_CLASSES[variant],
            SIZE_CLASSES[size],
            outline && "badge-outline",
            className,
        ),
        ...rest,
        children: children,
    });
}
